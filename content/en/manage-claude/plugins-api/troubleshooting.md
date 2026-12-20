---
title: Troubleshoot the Plugins API
url: https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting
description: What to do when a content scan blocks a plugin version, when a scan ends errored, or when an upload through the Plugins API fails and you need to know whether it was stored.
---

Use this page when a content scan blocks a plugin version or an upload through the [Plugins API](https://platform.claude.com/docs/en/manage-claude/plugins-api) fails. Start with the section that fits what you see:

* **Members lost a plugin, or you cannot serve a version, because of its scan:** [If the scan blocks a version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#if-the-scan-blocks-a-version)
* **`content_scan.status` is `errored`:** [If the scan ends in an error](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#errored-scans)
* **An upload failed, or its response was lost:** [If an upload fails](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#retrying-uploads)
* **An upload returned `registration_pending`, or members cannot use a plugin’s skills:** [If an upload returns `registration_pending`](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#run-the-registration-again)

For what each HTTP status and `error_code` means, see [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses) in the Plugins API guide.

## If the scan blocks a version

Use this section when a version’s [content scan](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning) has a result other than `pass` or `warn`, or is still `processing` at a time limit of your own, such as 15 minutes.

No field of this API shows whether content scanning is on, so follow this section unless you know that it is off. While it is off, a scan normally blocks nothing and you can go on with the version. If someone turns it on later, the stored result counts from then on.

If the withheld plugin is [organization-owned](https://platform.claude.com/docs/en/manage-claude/plugins-api#organization-owned-and-member-owned-plugins) and in a `manual` marketplace, you can give it back to members first. To do so, make an earlier version the [served version](https://platform.claude.com/docs/en/manage-claude/plugins-api#versions-and-the-served-version). This [pins](https://platform.claude.com/docs/en/manage-claude/plugins-api#pins) the plugin permanently, so your fix is served only when someone chooses it. [Set `served_version_id`](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version) to an earlier version whose scan does not withhold the plugin. After your fixed version’s scan reads `pass` or `warn`, set `served_version_id` to that version.

| Result | What to do |
| ----- | ----- |
| Still `processing` | Do not upload the same files again. Check the scan again later. If it is still `processing` after you have reached your time limit several times, contact support. |
| `errored` | Follow [If the scan ends in an error](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#errored-scans), which says whether to upload the same files, changed files, or nothing. |
| `completed` with `fail` | Read `reason` for the main concern (see the [`content_scan` object](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scan-object)). Change the files and [store a new version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#store-a-new-version). To accept the concern instead, see [Failed scans allowed in claude.ai](https://platform.claude.com/docs/en/manage-claude/plugins-api#failed-scans-allowed-in-claude-ai). |
| `completed` with `unknown` | [Store a new version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#store-a-new-version). If it also reads `unknown` and you have nothing to change in the files, contact support. |

If a later read shows a different result, act on that result instead.

In a [release pipeline](https://platform.claude.com/docs/en/manage-claude/plugins-api#publish-each-build-from-a-release-pipeline), how you check again and how you upload depend on where you are: [during the setup](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#during-the-setup) or at [a new build](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#for-a-new-build).

### During the setup

To check again, repeat the pipeline’s step **Check the scan of the version you want served**. While the scan is `processing`, you can also move to another version, but not by uploading the same files.

If the plugin is not pinned yet, members can lose it after an upload (see [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning)). To move to another version, take the first of these cases that fits. The version you move to becomes the version you want served.

1. **Another stored version has the content that you want served:** Repeat the step for that version.
2. **The plugin is not pinned, and the scan does not withhold its served version:** Complete the setup with the served version. Then, upload the new version through the pipeline’s steps for each new build.
3. **Any other case:** [Upload a new version](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-version) and repeat the step for it. If it gets the same result and you have nothing more to change in the files, do not upload again. Contact support.

### For a new build

The plugin is pinned, so members keep the served version in the meantime. Make any upload as the next build.

To check again, skip the upload in a later run and start at the pipeline’s step **Check the new version’s scan** with the ID you kept. You can still upload later builds. Stop checking this build after you promote a later one.

## If the scan ends in an error

When `status` is `errored`, the [`content_scan` object](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scan-object) has no `assessment`, and `reason` says why. That `reason` is not a concern that the scan found, so read `status` before you act on it.

| `reason` | Meaning | What to do |
| ----- | ----- | ----- |
| `scan_invalid_archive` | The scan refused or could not process the version’s archive, so it never checked what the files say. Running the scan again does not help. | [Fix the archive](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#fix-an-archive-that-the-scan-refused). |
| `scan_did_not_finish` | The scan did not finish, or its result is no longer available. | [Get a new scan](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#get-a-new-scan). |
| `scan_unavailable` | The scan could not run, or its result is unavailable at the moment. | [Check the unavailable result](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#check-an-unavailable-result) before you do anything else. |
| `null` | A compliance configuration, such as customer-managed encryption keys or zero data retention, prevented the scan. | While the configuration is in place, no new scan can run: [store a new version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#store-a-new-version), which is not scanned and reads `content_scan: null`. After it is gone, [get a new scan](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#get-a-new-scan). |

A request that sends the `ce-plugins-2026-09-01` beta gets these values with hyphens in place of underscores (see [Plugins API prerequisites](https://platform.claude.com/docs/en/manage-claude/plugins-api#prerequisites)).

If a new scan of the same files ends `errored` with the same `reason`, do not upload those files again. Contact support.

### Fix an archive that the scan refused

Change the files and then [store a new version](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#store-a-new-version). Causes of `scan_invalid_archive` include the following:

* **Very repetitive content:** See [Repetitive files](https://platform.claude.com/docs/en/manage-claude/plugins-api#repetitive-files) for the limit and the fix.
* **Two file paths that differ only in letter case, Unicode normalization, or trailing dots and spaces:** Rename one of the files. This can happen in a plugin synchronized from Git, for example with `Read.md` and `read.md`.

### Store a new version

Where you store the new version depends on the plugin’s owner and [marketplace](https://platform.claude.com/docs/en/manage-claude/plugins-api#marketplaces):

* **An organization-owned plugin in a `manual` marketplace:** [Upload a version](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-version). If the plugin is not pinned, members can lose it (see [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning)).
* **A member-owned plugin in a `manual` marketplace:** Its owner stores new versions in claude.ai. This API cannot upload to it.
* **A plugin in a marketplace synchronized from Git:** Change the files in the repository. The next synchronization stores the new version. Someone who manages the marketplace can start one in claude.ai, but this API cannot.

### Get a new scan

This API has no request for a new scan, and reading a version through it never starts one. There are two ways to get a new scan of the same files:

* **Upload the same files again:** For an organization-owned plugin in a `manual` marketplace, [upload them as a new version](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-version). The new version gets its own scan.
* **Retry the scan in claude.ai:** If claude.ai offers a retry, it scans the [waiting version](https://platform.claude.com/docs/en/manage-claude/plugins-api#versions-and-the-served-version) or, if there is none, the served version. It cannot scan any other version, such as a pipeline’s new build.

If neither way is open to you, contact support.

### Check an unavailable result

When scan results are unavailable, every scanned version in the response reads `scan_unavailable`, even one whose scan is `completed`. To find out whether that is the case or this version’s scan could not run, follow these steps:

1. Read the version again after a few minutes. If the result has changed, act on the new result.
2. Otherwise, [list the plugin’s versions](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-a-plugins-versions). If this version shows a different result there, act on that result.
3. If another scanned version in that response does not read `scan_unavailable`, this version’s scan could not run. [Get a new scan](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#get-a-new-scan).
4. Otherwise, results might still be unavailable, so do not upload. Go back to step 1.

Stop at a limit of your own, such as 1 hour. If no version of the plugin has ever had a `pass` or `warn` scan, get a new scan then. Otherwise, try again later.

## If an upload fails

This section applies to [Create a plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-plugin) and [Create a version](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-version). No endpoint accepts an `Idempotency-Key`. A repeated upload can therefore store the same files twice, and a single version cannot be deleted. Before you send a failed upload again, use the response to tell whether it was stored:

| Response to the upload | Was it stored? | What to do |
| ----- | ----- | ----- |
| `400`, `401`, `403`, or `413` | No | Fix the cause (see the endpoint’s section and [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses)). |
| `409` | Almost never | For `plugin_name_taken`, first [check whether your own earlier attempt made the plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#find-out-whether-an-upload-was-stored). Otherwise, follow the failure table in [Create a plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-plugin) or [Create a version](https://platform.claude.com/docs/en/manage-claude/plugins-api#create-a-version). |
| `429` | No | Wait for the time in `retry-after` and then send the upload again (see [Rate limiting](https://platform.claude.com/docs/en/manage-claude/plugins-api#rate-limiting)). |
| `503` with `error_code: "registration_pending"` | Yes | [Run the registration again](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#run-the-registration-again). |
| `404` | Almost never | Check the IDs that you sent and the other causes of a `404` in [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses). If none fits, treat the response as a `5xx`. |
| Any other `5xx` or no response | It might have been | [Find out whether an upload was stored](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#find-out-whether-an-upload-was-stored). |

The table covers one request, and the SDK can send several (see [Retries by the SDK](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#retries-by-the-sdk)). The checks in this section are reads, so the key needs a read scope and `write:plugins` (see [Scopes](https://platform.claude.com/docs/en/manage-claude/plugins-api#scopes)).

### Retries by the SDK

By default, the SDK and the [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart) send a failed request again by themselves (see [Retries](https://platform.claude.com/docs/en/api/errors#retries) in Claude API errors). One call can send the upload up to three times, and your code sees only the last response. An earlier attempt might have stored the upload, even when the last response means that nothing was stored. If the last response is a `429` or a `409` with no `error_code`, [find out whether an upload was stored](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#find-out-whether-an-upload-was-stored) before you send it again.

To send one request for each call, set `max_retries` (typescript, php: `maxRetries`; java: `.maxRetries()`; csharp: `MaxRetries`; go: `option.WithMaxRetries()`) to `0` on the client that uploads. The CLI has no option that turns retries off.

### If an upload returns `registration_pending`

`registration_pending` means that the files were stored, but the server did not finish registering the new version’s skills with claude.ai. That step makes them usable by members. Only an upload to a plugin that is not [pinned](https://platform.claude.com/docs/en/manage-claude/plugins-api#pins) can return this error.

Uploading the same files once more runs the registration again. It also stores one more identical version, which is normally served at once. Members can then lose the plugin (see [Content scanning](https://platform.claude.com/docs/en/manage-claude/plugins-api#content-scanning)).

1. Upload the same files again. Do this even if the response has `x-should-retry: false`, and even if the first version’s scan is still `processing`. How you upload depends on the endpoint that returned the error:

   * **Create a plugin:** The plugin was created, so do not send the create again. A resend returns `409 plugin_name_taken`. Instead, upload the files as a version of `details.plugin_id`.
   * **Create a version:** The version was stored as `details.plugin_version_id`. Send the same request again. If the response has a `retry-after` header, wait that long first.

2. If the new upload succeeds, go on with the version in its response.

3. If the new upload also returns `registration_pending`, read that response’s `x-should-retry` header:

   * **`true`:** The server treats the failure as temporary. Wait for the time in `retry-after` and then repeat step 1. Each upload stores one more version, so stop at a limit of your own.
   * **`false`:** Stop and contact support with the `request_id`.

If you stop and an earlier version worked, you can serve that version again. This pins the plugin, which cannot be undone. [Set `served_version_id`](https://platform.claude.com/docs/en/manage-claude/plugins-api#change-the-served-version) to that version, and the server registers its skills again.

No field shows whether a stored upload completed its registration. An upload that failed in another way can also leave it incomplete. If members cannot use the plugin’s skills, first rule out the version’s scan and the plugin’s [installation settings](https://platform.claude.com/docs/en/manage-claude/plugins-api#installation-settings). What to do next depends on the pin:

* **The plugin is not pinned:** Follow the steps in this section.
* **The plugin is pinned:** Upload the files as a new version and then set `served_version_id` to that version. While the plugin is pinned, neither an upload nor setting the version already served registers anything.

### Find out whether an upload was stored

After a `5xx`, a lost response, or an error that might follow your own retry, check what the first attempt stored.

A plugin or a version is yours if its `created_by` is an `api_actor` with your key’s `api_key_id`. You can read that ID on an earlier upload with the same key. If you do not know the ID, or several runs share the key, also compare the version’s `release_notes` with what you uploaded. Give each build its own value there. For a plugin, read the version that its `latest_version_id` names. If `release_notes` is `null` or you cannot tell for another reason, treat the plugin or version as not yours.

**After Create a plugin**, send the create again. A marketplace normally holds only one plugin with a given name, so the response is the check:

* **Success:** The first attempt almost certainly stored nothing. Go on with this response.
* **`409 plugin_name_taken`:** If the response has a `details.plugin_id`, [get that plugin](https://platform.claude.com/docs/en/manage-claude/plugins-api#get-a-plugin). If it is yours and its `created_at` is not earlier than your first attempt, go on with it. Allow for a difference between your clock and the server’s. In any other case, see `plugin_name_taken` in [Error responses](https://platform.claude.com/docs/en/manage-claude/plugins-api#error-responses).
* **Any other response:** Go back to the table in [If an upload fails](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#retrying-uploads).

**After Create a version**, compare the plugin’s versions with the `latest_version_id` that you recorded before the upload:

1. [List the plugin’s versions](https://platform.claude.com/docs/en/manage-claude/plugins-api#list-a-plugins-versions) and look at those that are newer than the one you recorded. If you recorded none, look at those created since your first attempt.
2. If one of them is yours, go on with it.
3. Otherwise, send the upload again. If the first attempt is stored after all, the plugin ends up with two identical versions.

If your upload was stored but members cannot use the plugin’s skills, see [If an upload returns `registration_pending`](https://platform.claude.com/docs/en/manage-claude/plugins-api/troubleshooting#run-the-registration-again).

Both checks apply even if the response has `x-should-retry: false`, which only warns against repeating the request without a check. Wait with backoff between uploads. At a limit of your own, stop and contact support with the `request_id`.
