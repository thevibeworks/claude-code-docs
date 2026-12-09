---
title: Risk detection troubleshooting
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/troubleshooting
description: Fix risk detection checks that don't run or finish, and emails that don't arrive.
---

This page lists what the console on your server, the emails, and the server log show when [risk detection](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection) doesn’t work.

## Before you change anything

Search the server log before you restart the server. On Docker Compose, run `docker compose logs migrate cma-server`. On Kubernetes, run `kubectl -n cma-server logs -l anthropic.com/role=server --tail=-1 --prefix`.

Run `docker compose up` only in a terminal with no `ANTHROPIC_`, `CMA_`, `SSL_CERT_`, or proxy variables set. Use the same `COMPOSE_FILE` value or `-f` options that started the stack.

## Checks

### Risk detection isn’t in the console

Check these causes:

* **Authorization service:** Risk detection is off if you use your own authorization service.
* **Tenants:** Risk detection is off on a server that’s set up for several tenants or to reject calls with no workspace. The startup log has `risk_detection.serve stays off`.
* **Release:** [Upgrade your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade) to a release that includes risk detection.
* **Setting:** If `risk_detection.serve` is `false`, remove it from the settings file, and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file). On Docker Compose, if `.env` sets `CMA_RISK_DETECTION__SERVE`, delete that line, and follow the [Docker Compose restart step](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#set-up-email).
* **Database tables:** If the startup log has `the database has not applied`, run the migration again. On Kubernetes, [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file), which runs it. On Docker Compose, run `docker compose up -d` and then `docker compose restart cma-server`. Otherwise, run `cma-server migrate`, and restart the servers.
* **Database privileges:** If the startup log has `lacks privileges` or `could not be checked`, the servers’ database role needs privileges on the new tables. On Kubernetes, set `migrate.grantTo` in your values file to the role’s name, and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file). If you run `cma-server migrate` yourself, set `CMA_STORE__MIGRATE_GRANT_TO` to the servers’ role, and run the command as the role that owns the tables. Then, restart the servers.
* **Proxy:** Have every proxy pass `/cma-server/console/features` with the caller’s `Authorization` header.

### The page says “Last check couldn’t start”

Look in the server log for the reason. The server’s setup stopped the check, for example because `inference.provider` is `gateway`. See the [availability details](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#availability-details). If an earlier check completed, the page shows **Failed** instead.

### The page says “Failed” or “Last check didn’t finish”

Click **Run check**, or wait for the next check. If it fails again, search the server log for `call failed`, where `status` is your inference provider’s answer. Check that the server’s inference credential can call `claude-haiku-5-5`, and that you’ve met the [provider’s requirements](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#availability-details).

A check also fails if the server shuts down while it runs. If the **Failed** label’s tooltip says that the server’s setup stopped the check, look in the server log for the reason.

### The page says “Risk detection limit reached”

Wait until 12:00 AM UTC, when the [daily spend limit](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/pricing#controlling-spend) resets. Then, click **Run check**, or wait for the daily check. The page can also show **Couldn’t check any sessions**. To stay under the limit, an administrator can select fewer agents.

### A check never finishes

Wait for it to clear. If the server crashes during a check, that check blocks new checks and clears 20 hours after it started. Turning risk detection off and on doesn’t clear it. Until then, the server log can show `waits for an open run`.

### Some sessions weren’t reviewed

Search the server log for `call failed`, `no usable reply`, `session not reviewed`, and `session left out`. These lines name the sessions. The page shows only a count, such as **Last checked 6 of 9 sessions**. If the gap grows, the server might have lost access to the model. Sessions are also left out if they’re too large or the check reached a limit.

## Email

### No email arrives for a flagged session

Risk detection emails about flagged sessions only when a daily check finds new high-risk ones. A check that fails or reaches the spend limit sends no email. Risk detection never emails about sessions that a daily check found while the server had no `mail` settings. It emails about a session that you dismissed only if a later review flags it again. After a restart fails a daily check, the email waits for the next daily check. If an email was due, [send a test email](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#check-the-result), and search the server log for `risk detection email` and `refused some addresses`.

### Emails have no link to the console

Set `console.url`, and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file). See [Email settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#email-settings).

## Paused agents

### An agent is paused again after you resume it

The agent still meets the rule in [Pause agents automatically](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection#pause-agents-automatically), so the next check can pause it again.

### You can’t resume an agent

Ask an administrator. Only an administrator can resume an agent that risk detection or an administrator paused. If the agent’s page has no **Resume**, risk detection might be off on the server. See [Risk detection isn’t in the console](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/troubleshooting#risk-detection-isnt-in-the-console).

## Settings errors

The server log shows messages that contain this text. The `check-mail` command also shows the mail ones. After a fix, restart the server as in [Set up email](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#set-up-email).

| Message | Fix |
| ----- | ----- |
| `mail.port: 465 is a port for TLS from the first byte` | Use port `587`. |
| `mail.username is set and the mail password is not` | Set `CMA_MAIL__PASSWORD`, or remove `mail.username`. |
| `the CMA_MAIL__PASSWORD environment variable is set and mail.username is not` | Set `mail.username`, or remove the variable. |
| `must be one plain email address` | Write `local@domain` with no display name. |
| `the server does not offer the upgrade` | Use a mail server or port that offers STARTTLS. |
| `the certificate is signed by an authority this host does not trust` | Use a certificate from an authority that your server trusts. To trust your own, see [Trust your own certificate authority](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#trust-your-own-certificate-authority). |
| `the certificate is not valid for the configured host` | Set `mail.host` to a name on the certificate. |
| `the server offers no sign-in form this sender can use` | Turn on `PLAIN` or `LOGIN` sign-in on the mail server. |
| `the server answered 535` | Fix `mail.username` or the password. |
| `i/o timeout`, `connection refused`, or `lookup` | Check `mail.host` and `mail.port`, and that your server can reach them directly. |
| `a key is written twice` | Merge the two sections with the same name in the settings file. |
| `console.url is not an https URL` | Use an `https` address. |
| `console.url carries a path` | Give only the scheme, host, and port. |
