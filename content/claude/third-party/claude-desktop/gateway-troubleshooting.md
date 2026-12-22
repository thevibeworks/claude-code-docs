---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Troubleshoot an LLM gateway

> Fix sign-in, certificate, model picker, context window, and Auto mode errors in Claude Desktop on 3P with an LLM gateway

If Claude Desktop on third-party (3P) doesn't work with your [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md), start with the message that the app shows.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Problems that aren't specific to a gateway**: see [Troubleshoot installation and setup](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md)
> * **Cards about billing or limits**: see [Spend limits on an LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway-spend-limits.md)

## Sign-in errors

For the setup steps, see [Set up single sign-on for an LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md).

### `This server isn’t set up for sign-in`

The sign-in page shows this message, and `main.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) has `gateway SSO: server does not advertise device_authorization_endpoint`. The app couldn't read your `inferenceGatewayOidc` value, so it fell back to treating the gateway itself as the sign-in server.

Almost always this means the value is missing or not valid JSON, for example because it was written as separate dotted keys instead of one `inferenceGatewayOidc` value. Re-export from the in-app configuration window, or copy the `.mobileconfig` example under [Single sign-on configuration keys](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#single-sign-on-configuration-keys).

### `OIDC discovery failed (HTTP 404)` or `(HTTP 405)`

The `issuer` value is not the issuer base URL. Most often the metadata URI (ending in `/.well-known/openid-configuration`) was pasted instead, which doubles the path. Remove that suffix so `issuer` is `https://YOUR_ORG.okta.com`, or the equivalent for your provider.

### `no credential configured for provider "gateway"`

The full message is `no credential configured for provider "gateway": set inferenceCredentialKind or one of the credential fields`. `inferenceCredentialKind: "interactive"` isn't present in the configuration Claude Desktop is using. Add it where Claude Desktop gets its configuration:

* **A managed profile that doesn't set `bootstrapUrl`**: add the key to the profile you push to devices.
* **A [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)**: return the key in the response, then quit and reopen Claude Desktop. A copy of the key in the managed profile has no effect. A message that also includes `bootstrap response failed validation` comes from this case.

A [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) is a bootstrap server that sets the connection keys in its response itself, so you can't add this key in the gateway's configuration. Earlier gateway versions send `inferenceGatewayAuthScheme: "sso"` in place of this key. [Upgrade the gateway](https://code.claude.com/docs/en/claude-apps-gateway-deploy#upgrades) to the current Claude Code version, then quit and reopen Claude Desktop. Or update Claude Desktop to a version that [reads `inferenceGatewayAuthScheme: "sso"`](https://claude.com/docs/third-party/claude-desktop/configuration-changelog#v2-26454-0).

### `Token exchange failed (HTTP 401)`

You see this message, or the browser shows "Connected" but the app reports that the sign-in failed. This usually means the identity provider's application is registered as a confidential (Web) client, which expects a client secret. Claude Desktop is a public PKCE client and doesn't send one.

Register a public/native client instead: **Native Application** in Okta, or the **Mobile and desktop applications** platform in Entra ID. Application type generally can't be changed after creation, so you may need to create a new one. If your identity provider is Google Workspace, see [Prerequisites for single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#prerequisites-for-single-sign-on).

### The sign-in succeeds, and the gateway refuses requests

Check the audience, issuer, and keys that your gateway validates against [the token that it receives](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#map-users-at-the-gateway). LiteLLM also rejects a user who has no LiteLLM user record. See **Create user records in LiteLLM** under [Set up single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#set-up-single-sign-on).

## Certificate errors

These errors come from the chain of TLS certificates behind your gateway's address, or from a missing client certificate.

### `SSL certificate verification failed (UNABLE_TO_VERIFY_LEAF_SIGNATURE)`

Sessions in the Claude tab fail with this message. Claude Code couldn't find the certificate authority (CA) that issued your gateway's certificate. A gateway that doesn't send its intermediate certificate and a private CA that the device doesn't trust can both produce this message. A passing connection test in the app doesn't rule out a missing intermediate certificate, because the app can fetch one itself and Claude Code can't.

To see which certificates your gateway sends, run this command in a terminal on a machine that connects to the gateway directly. Use your gateway's host name in place of `llm-gateway.example.corp`:

```bash theme={null}
openssl s_client -connect llm-gateway.example.corp:443 -servername llm-gateway.example.corp -showcerts </dev/null
```

If the output doesn't include the intermediate certificate that issued the gateway's certificate, configure the gateway, or the load balancer in front of it, to send its full certificate chain. For a private CA, see [TLS-intercepting proxies](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#tls-intercepting-proxies).

### `Unable to connect to API (INVALID_PURPOSE)`

A certificate in your gateway's chain isn't valid for its purpose. Either a root or intermediate certificate isn't marked as a certificate authority, or a certificate's extended key usage leaves out server authentication. See [Check private root and intermediate certificates](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#check-private-root-and-intermediate-certificates).

### `Unable to connect to API (EPROTO)` or `No required SSL certificate was sent`

Sessions can fail with either message when your gateway requires a client certificate and Claude Code has none, even if **Test connection** passes. [Set up a client certificate](https://claude.com/docs/third-party/claude-desktop/gateway.md#set-up-a-client-certificate) on the device.

If the Code tab works and the Claude tab fails, check whether `CLAUDE_CODE_CLIENT_CERT` and `CLAUDE_CODE_CLIENT_KEY` are set in `~/.claude/settings.json`. Sessions in the Claude tab don't read that file, so [move each `CLAUDE_CODE_CLIENT_*` variable to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/gateway#set-up-a-client-certificate).

## Model picker problems

For where the picker's entries come from, see [Models](https://claude.com/docs/third-party/claude-desktop/gateway.md#models).

### The model picker is empty or missing models

Check your gateway's `GET /v1/models` response and your `inferenceModels` list. When `/v1/models` is unreachable or returns an error, the picker falls back to the `inferenceModels` list. If that list is empty, so is the picker.

### The 1M context window entry is missing from the picker

`supports1m` takes effect only when the entry's `name` matches the model ID the picker uses. Setting it on a bare alias (for example `sonnet`) while discovery returns full model IDs produces no match. Set `supports1m` on an entry whose `name` is the exact ID your gateway's `/v1/models` endpoint returns. With `prefer1m` or `modelPrefer1mContext` set, a model whose `name` matches has one entry and no **1M context window** label.

## Conversation errors

Have your gateway's logs at hand.

### `Your context window is full`

The app shows this card when Claude Code reports `Prompt is too long · automatic compaction failed: …`. A session tried to shorten the conversation by summarizing it ([compacting](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md)), and the summary request failed. In the Claude tab, the card also reads `Couldn’t compact this conversation to free up space. Try again, or start a new session.` On Claude Desktop versions earlier than 2.37337, a task shows `This conversation is too long to continue. Start a new session, or remove some tools to free up space.` for the same failure.

#### Find why the summary request failed

Look in the gateway's logs for the response to the session's last `POST /v1/messages` request before the failure. Match its error to a cause:

* **A timeout, `504`, or `524`**: a proxy or load balancer on the route closed the summary response before it finished. See [Streaming and timeouts](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#streaming-and-timeouts).
* **`401`, `402`, or `403`**: the gateway credential expired, or the gateway's quota for the user is spent. For an expired credential, have the user sign in again, or issue a new key. For a spent quota, raise the quota.
* **`API returned an empty or malformed response`**: after certain streaming failures, such as a stream that stops partway, Claude Code sends the summary request again with the `stream` field set to `false`. This message means that the non-streaming request got a success status but a body that wasn't a Messages API response, for example an empty body, an HTML page, a stream of server-sent events, or JSON in another format. Find that request in the gateway's logs and check what the gateway returned for it. If the request isn't in the logs, something in front of the gateway, such as a proxy, firewall, or sign-in page, answered it.
* **`400` with your gateway's own error text**: the gateway rejected the summary request itself, for example on a request-size or token limit of its own. Raise or remove that limit for these requests.

#### Continue the conversation

The conversation isn't lost. After you fix the cause, the user's next message in the same session retries compaction. Each tab also does the following:

* **Code**: before the card appears, the session runs `/compact` itself, up to two times. If one run succeeds, Claude continues with no action from the user.
* **The Claude tab**: after you fix the cause, **Try again** compacts the conversation and finishes the stopped turn. While summary requests still fail, **Go back** removes the user's last message and puts its text back in the message box, so the user can go on with a smaller request.

#### Sessions that compact near 200K tokens

On a routing alias or another model ID that sessions don't recognize, [declare a larger window](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md#context-window-for-unrecognized-model-ids) if the model accepts more. Then have the user relaunch Claude Desktop and start a new session. If you already set `supports1m` or marked the model, check that your gateway [accepts the header value](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md#use-the-1m-context-window).

### `Prompt is too long` without a compaction error

For `Prompt is too long` without `automatic compaction failed`, or your gateway's own request-too-large error shown in the session, check the requirements for [usage fields](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#usage-fields) and [error forwarding](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#error-forwarding) first. [Prompt is too long](https://code.claude.com/docs/en/errors#prompt-is-too-long) in the Claude Code error reference covers the other causes.

### Every message in one conversation fails, and new conversations work

In Claude Desktop 18.19841.1 or later, the error can end with `If other sessions work and this one keeps failing, start a new session.` In Code, the user selects **View details** on the error card to see the error's text.

1. In the gateway's logs, find the provider's response to a failed request that carries earlier thinking blocks.
2. If its message says that a thinking block is `bound to a different conversation`, or that a thinking block's signature is invalid, compare it with the response that your gateway returned for that request.
3. If the status code or the error body differs, see [Gateway requirements for preserved thinking](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#gateway-requirements-for-preserved-thinking).

Once your gateway forwards the error unchanged, the user's next message in the same conversation goes through.

## Auto mode errors

To see what happened to the provider's review, [test Auto mode checks on one device](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#test-auto-mode-checks-on-one-device).

### `Auto mode’s safety check was unavailable` or `Auto mode is unavailable`

These messages follow actions that show as `Blocked`. The session can't read the verdicts of the provider's [Auto mode review](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md). Follow the `server_unrecognized_result` row under [Auto mode check results in the diagnostic report](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#auto-mode-check-results-in-the-diagnostic-report). If Code shows `Connection problem` cards instead, or a task shows `API Error: Connection lost mid-response` first, the responses end before the verdicts arrive. See [Streaming and timeouts](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#streaming-and-timeouts).

### Every Auto mode turn fails

If new Code sessions in **Manual** mode work, your gateway, or the provider behind it, rejects the requests that ask for the provider's [Auto mode review](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md). The built-in safety check [doesn't take over after such errors](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#what-users-see-when-no-auto-mode-verdict-arrives).

When a turn fails, users see messages such as these, which don't name Auto mode or **Server-side Auto mode checks**:

* **`401` with a static API key**: Code shows `Credentials rejected` right away.
* **`401` where users sign in through an identity provider**: the session can first retry for a few minutes, and Code then shows `Authentication failed`.
* **`404`**: Code shows `Model isn’t available`, and a task shows `This model isn’t available`.
* **`500` with a `request-id` header**: the session retries for about three minutes. Code then shows `Server error`, and a task shows `Claude is temporarily unavailable. Try again in a moment.`

Until the gateway meets [the requirements](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#gateway-requirements-for-auto-mode-checks), use one of these to stop the failures:

* Set `inferenceGatewayAutoModeServerChecks` to `false`, as described in [Turn off server-side Auto mode checks](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#turn-off-server-side-auto-mode-checks). This works only until the built-in safety check ends.
* Have users start new sessions in **Manual** mode. This doesn't stop the failures in every case:
  * **The Claude tab**: in Claude Desktop 19.28495.1 or later, this may not help, because **Manual** mode [asks for the review too](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#review-of-shell-commands-in-manual-mode).
  * **After the built-in safety check ends**: new sessions in **Manual** mode also ask for the review when Claude can act in a browser or the preview pane.
  * **A Code session where turns already failed**: switching to **Manual** mode may not stop the failures, because the session keeps sending [the review's `anthropic-beta` value](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode#gateway-requirements-for-auto-mode-checks).
  * **Plan mode**: this mode doesn't stop the failures. While Auto mode is available, Code sessions in **Plan** mode ask for the review too, and Claude can enter **Plan** mode on its own.
* Turn off both **Allow Auto mode** ([`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled)), which removes Auto mode from both tabs, and [**Server-side Auto mode checks**](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#turn-off-server-side-auto-mode-checks). Then have users quit and reopen Claude Desktop. These steps stop the failures even after the built-in safety check ends.

### `Auto mode needs a newer version of Claude Code`

The [built-in safety check has ended](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#keep-auto-mode-working-after-the-built-in-safety-check-ends), but an earlier version of Claude Desktop still tries to use it. Update Claude Desktop to 19.9903.1 or later. Until you update, have users work in **Manual** mode and avoid asking Claude to use a browser or the preview pane.

### `Auto isn’t available for this task. Switched to Manual.` or `Couldn’t switch to Auto.`

Claude Code can't run Auto mode for the task, for example because the task's model [doesn't support it](https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode). Have the user pick a model that does, and then pick **Auto**. A scheduled task keeps its stored mode, so each run on a model that doesn't support Auto mode switches to **Manual** again. Some installs still show `Automatically approve` and `Manually approve` in these messages.
