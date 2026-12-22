#!/usr/bin/env bash
# ci-alert.sh -- make a failing docs-fetch run impossible to miss.
#
# Usage:
#   .github/scripts/ci-alert.sh open <run-id> [quota|defect] [note]   # on failure
#   .github/scripts/ci-alert.sh close [bark-ok]                       # on success
#
# Until this script, the only failure alert here was a Bark push. The Bark
# key in this repo's secrets went dead (every call from at least 2026-10-12
# answered 400 "failed to get device token"), so the alert for every red run
# went to no one. Then the org's CLAUDE_CODE_OAUTH_TOKEN expired on
# 2026-12-11 and the mirror stopped updating for 8 days with nobody told.
# A notification channel that can die quietly cannot be the only one.
#
# The tripwire is a tracking issue in this repo: opened on the first
# failure, commented on for each later one, closed by the next green run.
# It needs nothing but the built-in GITHUB_TOKEN (passed as GH_TOKEN), and
# an open issue is visible on the repo page to anyone, not just one phone.
#
# Two issues, not one. Running out of Claude quota is a capacity problem
# no commit here fixes; an expired token, a dead Bark key or a broken
# script is a defect a human must act on. One title for both would let the
# twentieth quota notice bury the first real bug.
#
# Ported from thevibeworks/claude-reads-hn, where it has run since
# 2026-09-02. Its notes on dedup and close ordering apply unchanged:
# never dedup through the search API (its index lags writes by minutes),
# match on title OR label over the plain open-issues list, and poll up to
# 15 s before creating, because that list lags a write by a few seconds.
set -euo pipefail

REPO="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY not set}"

DEFECT_LABEL="ci-failure"
DEFECT_TITLE="docs fetch is failing"
QUOTA_LABEL="quota"
QUOTA_TITLE="docs fetch is running out of Claude quota"

action="${1:-}"

# Open issue number for one channel, matched on title OR label so a
# hand-retitled or hand-relabelled issue is still found.
existing() {
  local title="$1" label="$2"
  gh api "repos/$REPO/issues?state=open&per_page=100" \
    -q "[.[] | select(.pull_request == null) | select(.title == \"$title\" or any(.labels[]?; .name == \"$label\"))] | .[0].number // empty"
}

case "$action" in
  open)
    run_id="${2:?usage: $0 open <run-id> [quota|defect] [note]}"
    reason="${3:-defect}"
    note="${4:-}"
    run_url="https://github.com/$REPO/actions/runs/$run_id"
    line="$run_url"
    [[ -n "$note" ]] && line="$run_url -- $note"

    if [[ "$reason" == "quota" ]]; then
      title="$QUOTA_TITLE"; label="$QUOTA_LABEL"; colour="fbca04"
      label_desc="A run died because the Claude account hit its cap"
      body="A scheduled docs-fetch run stopped because the Claude OAuth token
hit its spending/session cap, so the changes were not published.

Failing run: $line

This is capacity, not a defect: nothing in this repo can fix it. Each
recurrence is one comment below; if they pile up, the automation needs
its own seat or API billing.

Closes automatically on the next green run."
    else
      title="$DEFECT_TITLE"; label="$DEFECT_LABEL"; colour="b60205"
      label_desc="A scheduled run is red"
      body="A scheduled docs-fetch run failed for a reason that was not the
Claude account's quota.

Failing run: $line

This issue closes automatically on the next green run. The usual causes:

- Expired Claude token (the run page says 401). \`claude setup-token\`
  tokens last one year. This repo reads the org secret:
  \`gh secret set CLAUDE_CODE_OAUTH_TOKEN --org thevibeworks --visibility all\`
- Bark reached no device. The PR was created, but no human was pinged.
  Fix this repo's \`BARK_SERVER\` / \`BARK_DEVICES\` secrets.
- A fetcher or publish script error, or a GitHub Actions outage."
    fi

    num="$(existing "$title" "$label")"
    for _ in 1 2 3 4 5; do
      [[ -n "$num" ]] && break
      sleep 3
      num="$(existing "$title" "$label")"
    done

    if [[ -n "$num" ]]; then
      # Comment count is the running tally; the (N) makes the rate legible
      # without opening the thread.
      n=$(gh api "repos/$REPO/issues/$num/comments?per_page=100" -q 'length')
      gh api "repos/$REPO/issues/$num/comments" \
        -f body="Again ($((n + 2)) so far): $line" >/dev/null
      echo "ci-alert: commented on existing #$num ($reason)" >&2
    else
      gh api "repos/$REPO/labels" -f name="$label" -f color="$colour" \
        -f description="$label_desc" >/dev/null 2>&1 || true
      num="$(gh api "repos/$REPO/issues" -f title="$title" -f "labels[]=$label" \
        -f body="$body" -q .number)"
      echo "ci-alert: opened #$num ($reason)" >&2
    fi
    ;;
  close)
    # A green run means neither condition holds, so clear both channels.
    # This runs under `if: success()`, so it must never exit nonzero: a red
    # close step would fire the failure path and reopen what it just closed.
    # And the open-issues list lags a close, so read the issue's real state
    # before claiming to close it.
    #
    # Minor changes merge without a Bark ping, so their green run says nothing
    # about a dead Bark key: #1564 was closed that way on 2026-12-20 and the
    # same fault came back as #1577. If the last failure was Bark's, only a run
    # whose ping arrived (`bark-ok`) closes the issue.
    bark="${2:-}"
    closed=0
    for pair in "$DEFECT_TITLE|$DEFECT_LABEL" "$QUOTA_TITLE|$QUOTA_LABEL"; do
      title="${pair%%|*}"; label="${pair##*|}"
      num="$(existing "$title" "$label")"
      [[ -n "$num" ]] || continue
      state="$(gh api "repos/$REPO/issues/$num" -q .state)"
      if [[ "$state" != "open" ]]; then
        echo "ci-alert: #$num already closed (stale list)" >&2
        continue
      fi
      if [[ "$label" == "$DEFECT_LABEL" && "$bark" != "bark-ok" ]]; then
        last="$(gh api "repos/$REPO/issues/$num/comments?per_page=100" \
          -q '[.[].body | select(startswith("Again ("))] | last // empty')"
        [[ -n "$last" ]] || last="$(gh api "repos/$REPO/issues/$num" -q .body | grep '^Failing run:' || true)"
        if [[ "$last" == *"Bark reached no device"* ]]; then
          echo "ci-alert: #$num stays open: its last failure was Bark, and this run sent no ping" >&2
          continue
        fi
      fi
      gh api -X PATCH "repos/$REPO/issues/$num" -f state=closed \
        -f state_reason=completed >/dev/null
      echo "ci-alert: closed #$num (run is green again)" >&2
      closed=1
    done
    if [[ "$closed" == 0 ]]; then
      echo "ci-alert: nothing to close" >&2
    fi
    ;;
  *)
    echo "usage: $0 open <run-id> [quota|defect] [note] | close" >&2
    exit 2
    ;;
esac

exit 0
