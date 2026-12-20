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

# Disconnects and time limits in SSH remote sessions

> See what keeps running on an SSH host when Claude Desktop disconnects, let long turns finish, alert users, and set a time limit

In an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md), the [Claude Code engine](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#how-a-remote-session-works) runs on the host, so Claude can keep working while the device sleeps, the SSH link is down, or Claude Desktop is closed.

## What happens when Claude Desktop disconnects

The engine finishes the current turn (Claude's work until it finishes responding), or stops at a permission prompt, then idles. An idle engine can still start a turn by itself, for example when a `/loop` task comes due or a background command ends.

An engine that starts while [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled) is `false` has none of Claude Code's scheduling tools, so `/loop` can't schedule work. An engine that is already running keeps those tools until Claude Desktop replaces it. Other events, such as the end of a background command, can still start a turn.

### Hosts that end a turn early

A running turn can be lost on these hosts:

* **Linux hosts with a [time limit](#limit-how-long-engines-run-with-no-connection)**: the engine ends at the limit.
* **Hosts that end a user's processes at logout**: the remote server and the engine end with the SSH connection that started them. Linux hosts do this when systemd-logind's `KillUserProcesses` is `yes` for the SSH user. To keep sessions running, ask the host's administrator to exempt the user, for example with `KillExcludeUsers`.

### Tool calls that wait for Claude Desktop

Some tool calls need an answer from Claude Desktop. If a task depends on calls that wait or fail during a disconnect, have the user keep the device awake and connected.

| Tool call | While Claude Desktop is disconnected |
| - | - |
| A file read, search, or edit, if you set [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) | The call waits up to 10 minutes and then fails, unless [the engine checks the path itself](#allowed-folders-during-a-disconnect) |
| A tool that [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy) sets to `ask` by its bare name, such as `Bash` | The call waits up to a week (10 minutes before Claude Desktop 6.6395.0) and then fails |
| A tool from an [MCP server that runs on the device](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#where-mcp-servers-run-in-a-remote-session), including your managed MCP servers | The call fails after about 30 seconds |

For a tool set to `ask` on a Linux or macOS host, the user gets the approval prompt when Claude Desktop reconnects after device sleep or a dropped SSH link. If the user quits and reopens the app during the wait, the call is refused.

For other limits, see [Limits while Desktop is disconnected](https://code.claude.com/docs/en/desktop-ssh-troubleshooting#limits-while-desktop-is-disconnected).

### Allowed folders during a disconnect

If you set `allowedWorkspaceFolders`, Claude Desktop checks each file read, search, and edit before it happens. On a Linux or macOS host, an engine that gets no answer within about 10 seconds can check the path itself, against the list that was in force when the engine started. Requires an engine started by Claude Desktop 6.6395.0 or later.

A call inside your allowed folders then goes on, subject to your [read-only entries](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#read-only-folders-on-the-remote-host) and the session's permission mode, and a call outside them fails. In a session that runs in its own git worktree, an edit outside that worktree fails too.

If you change the list or its read-only entries:

* **Running sessions keep the old list**, even while Claude Desktop is connected, until Claude Desktop starts a new engine for them. You can [end the old engine yourself](https://code.claude.com/docs/en/desktop-ssh-admin#files-and-processes-on-the-remote-machine).
* **Engines that Claude Desktop can reach** are told to stop checking paths themselves, once Claude Desktop has read the change.
* **Engines that haven't been told**, for example while Claude Desktop is disconnected, keep checking paths against the old list.

### Reconnect to a running session

While Claude Desktop is disconnected, the remote server keeps the most recent output of each running engine in a 16 MiB buffer. On a Linux or macOS host, if Claude Desktop stayed open, it rejoins the running engine when it reconnects. If it can't load the whole conversation, the session shows "Some output produced while you were disconnected may be missing here."

When the user reopens the session after a quit, Claude Desktop does one of the following, unless it refuses to start the session:

* **Rejoins the engine**: a running turn goes on.
* **Replaces the engine**: if Claude Desktop can't rejoin, for example after some app updates or a change to your managed configuration, it ends the engine and starts a fresh one from the transcript on the host. A finished turn is shown in full, and a running turn is cut short.

### Turns that Claude Desktop continues by itself

When an engine ends in the middle of a turn, Claude Desktop can start a fresh engine and tell Claude to continue, even if nobody is at the device.

> [!WARNING]
>
> A continued turn keeps the session's permission mode, as far as your managed configuration still allows it, so in auto mode or bypass permissions mode Claude can run commands and call tools without asking. The `disableBypassPermissionsMode` and `autoModeEnabled` keys limit what Claude can run without asking.
>
> A command that was cut off, such as a migration or a delete, may be half done, or may still run where Claude Desktop can't see it. Claude can start it again.

Claude Desktop can continue a turn in these cases:

* **The app stays open**, for example while the host restarts. Claude Desktop doesn't look first for commands that the old engine left running, and it stops after three continues or 24 hours. Requires Claude Desktop 2.42304.0 or later.

  Claude Desktop 19.28495.1 or later can also start a fresh engine and tell Claude to continue where no turn was open but one of Claude's background agents was running when the engine ended. The same limits apply, and Claude Desktop does so at most once between two of the user's messages.
* **Your managed configuration changes**: Claude Desktop can replace an engine that it can't rejoin, even in the middle of a turn. Claude Desktop 5.11492.0 or later can then continue the turn, even if the user quit the app earlier and doesn't reopen the session.
* **The app launches after anything but an ordinary quit by the user**, such as a crash or an update. On a Linux host, Claude Desktop 6.6395.0 or later can then continue the turn, even if nobody opens the session. These conditions, among others, must all hold:
  * Claude Desktop confirms that the old engine has ended, and finds nothing that the engine started still running on the host.
  * The host's [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) didn't start the session.
  * The turn first stopped less than 24 hours ago, and Claude Desktop has continued it fewer than three times.

### When an idle engine ends

An idle engine stays on the host, and keeps any credential that Claude Desktop passed, until one of these happens:

* The user archives or deletes the session, or [automatic deletion](https://claude.com/docs/third-party/claude-desktop/data-storage.md#delete-idle-ssh-and-wsl-sessions) that you turned on for SSH sessions deletes it. In each case, Claude Desktop must be connected to the host.
* Claude Desktop ends the engine to start a fresh one.
* Claude Desktop replaces the host's remote server, at a connection after an update that includes a new one. In Claude Desktop 19.28495.1 or later, the app puts that off for up to 30 days while a session on the host has a `/loop`, a background task, or a scheduled job, so a fix in the remote server reaches that host later.
* The host restarts.
* On a Linux or macOS host, 30 days pass without a connection from Claude Desktop to the remote server. Requires Claude Desktop 1.52386.0 or later. On a Linux host, you can [set a shorter time](#limit-how-long-engines-run-with-no-connection).
* Someone ends the engine's process on the host.

To list or end these processes yourself on a Linux or macOS host, see [Files and processes on the remote machine](https://code.claude.com/docs/en/desktop-ssh-admin#files-and-processes-on-the-remote-machine). That page calls the engine "Claude Code" and the remote server "the helper".

## Keep a long turn running while Claude Desktop is disconnected

During a disconnect, a turn keeps making model requests for as long as your provider or gateway accepts the credential that the engine already holds. Once the credential is refused, the turn fails with an authentication error.

For a turn that may outlast the credential, have the user keep the device awake and connected. Claude Desktop then renews an expired credential when the provider or gateway answers with HTTP 401 (on Amazon Bedrock, with its expired-token 403). Renewal has these requirements:

* **Credential helper**: the helper must issue a new token when it runs again, and [`inferenceCredentialHelperSilentRefreshEnabled`](https://claude.com/docs/third-party/claude-desktop/credential-helper#turn-off-mid-session-re-runs) must stay `true`.
* **Identity provider sign-in**: the identity provider must issue a refresh token.
* **LLM gateway**: the gateway must answer an expired token with HTTP 401 or 403. Renewal after a 403 requires Claude Desktop 5.11492.5 or later.

If the host's [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts Claude Code, or the engine signs in with [the host's own AWS profile](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#amazon-bedrock-with-a-named-profile), Claude Desktop passes no inference credential, so it renews none.

### Use a credential that outlives the turn

To let a turn finish with the device asleep or Claude Desktop closed, give the engine a credential that outlives the turn. The [other effects of a disconnect](#what-happens-when-claude-desktop-disconnects), such as stopping at a permission prompt, still apply.

> [!WARNING]
>
> These options go against the [advice to prefer short-lived tokens](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host). The engine keeps the credential on each host that your [`sshHostAllowlist`](https://claude.com/docs/third-party/claude-desktop/configuration#sshhostallowlist) admits and where a user has started a session. If someone copies the credential from the host, the copy keeps working after the engine ends, until the credential expires or you revoke it at your provider or gateway.

* **A longer-lived token from a credential helper**: prefer this option to a static key, because the token still expires. If your provider or gateway allows it, issue a token that lasts for your longest turn plus at least [`inferenceCredentialHelperTtlSec`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencecredentialhelperttlsec). That key sets how long Claude Desktop caches the helper's output on the device, not how long the token stays valid.
* **A static API key or bearer token**, if [your provider supports one on a remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host): the key works until your provider or gateway stops accepting it. Everyone who receives the same configuration uses the same key, so revoking it cuts off model requests for all of them.
* **A longer token lifetime for single sign-on or another in-app sign-in**: only the identity provider or cloud provider that issues the token can lengthen its lifetime. For [Workforce Identity sign-in](https://claude.com/docs/third-party/claude-desktop/vertex.md#in-app-workforce-identity-sign-in), the token lasts for the workforce pool's session duration in Google Cloud (1 hour by default).

> [accordion] When a turn can still start on a nearly expired token
>
> With an in-app sign-in, Claude Desktop gets a new token when the old one is about to expire or has been refused. A longer lifetime makes it less likely that a turn starts on a nearly expired token, but doesn't rule it out.
>
> With a credential helper, Claude Desktop [checks the token](https://claude.com/docs/third-party/claude-desktop/credential-helper.md#timeouts-and-caching) before each turn that the user starts. In cases such as these, the check doesn't apply, and the engine keeps its token until your provider or gateway refuses it:
>
> * **`inferenceCredentialHelperTtlSec` is 120 seconds or less**: keep the value above 120.
> * **Claude Desktop has restarted since the engine started**, after a quit or for an update: have the user start the long turn in a new session.
> * **Claude starts the turn by itself**: allow for the time from the user's last message to the end of the last such turn.

## Alert the user with hooks on the host

Use [hooks](https://code.claude.com/docs/en/hooks), commands that the engine runs on the host, to tell the user that a turn is waiting at a permission prompt, has finished, or has failed with an API error. The hooks also run while Claude Desktop is disconnected.

**1. Put your alert script on the host**

The engine runs your script as the SSH user and passes it the event as JSON on standard input, with fields such as `hook_event_name`, `session_id`, and `cwd`. The `Stop` event also carries Claude's last message, so forward only the fields that the alert needs.

Have the script print nothing and exit with code 0, because a `Stop` hook's output and exit code [can keep the turn going](https://code.claude.com/docs/en/hooks#stop-decision-control).

**2. Add the hooks**

Before the user starts the session, add this `hooks` key to the SSH user's `~/.claude/settings.json` on the host. Replace `/path/to/alert-user.sh` with your script's path.

```json ~/.claude/settings.json theme={null}
{
  "hooks": {
    "Notification": [
      {
        "matcher": "permission_prompt",
        "hooks": [{ "type": "command", "command": "/path/to/alert-user.sh" }]
      }
    ],
    "Stop": [
      { "hooks": [{ "type": "command", "command": "/path/to/alert-user.sh" }] }
    ],
    "StopFailure": [
      { "hooks": [{ "type": "command", "command": "/path/to/alert-user.sh" }] }
    ]
  }
}
```

**3. Test the alert**

Have the user start a remote session on the host and send a message. The script runs when Claude finishes responding.

The `Notification` hook doesn't run for a [tool call that is waiting for Claude Desktop's own check](#tool-calls-that-wait-for-claude-desktop). Each such wait also delays the `Stop` hook, by up to a week for a tool set to `ask`.

### Alert every user of a host

To cover every user, put the alert hooks in the host's [Claude Code managed settings](https://code.claude.com/docs/en/settings#settings-files) (`/etc/claude-code/managed-settings.json` on Linux).

* **If the host already has managed settings**: add the hooks to them. Leave [`parentSettingsBehavior`](https://code.claude.com/docs/en/settings-reference#parentsettingsbehavior) as it is (set or unset).
* **If the host has none yet**: also set `parentSettingsBehavior` to `"merge"` in the managed settings that you create.

> [!WARNING]
>
> By default, Claude Code managed settings on the host replace [the policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host), even if they hold only hooks. With `"merge"`, Claude Desktop's policy still applies, layered under the host's own policy.

## Limit how long engines run with no connection

On a Linux or macOS host, a remote server and its engines stop after 30 days with no connection from Claude Desktop. On a Linux host, you can set a shorter limit that applies to every SSH user. The shorter limit requires Claude Desktop 6.6395.0 or later on each device that connects.

At the limit, the remote server stops and ends its engines and nearly all of what they started, such as a `tmux` server or a `nohup` job. The limit doesn't end Claude Desktop's terminal tabs or what the user started from a login outside Claude Desktop.

The limit isn't a security boundary, because a program that runs under the SSH user's account can outlast it. To bound how long the credential on the host is useful, choose [a credential that expires](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host).

> [accordion] If the remote server is killed
>
> A remote server that is killed outright, for example when the host runs out of memory, applies no limit from then on. An idle engine under it exits within seconds, and an engine in the middle of a turn runs until that turn ends.

### Set the time limit on the host

> [!WARNING]
>
> Tell your users first, and try the limit on a host where no one else has work running. When you set or lower the limit, each remote server that has already had no connection for longer than the new limit stops within two minutes and ends its engines. Their running turns are lost.

If another account owns `/etc/claude-desktop-ssh` or has been able to write to it, [replace the whole folder](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#claude-code-fails-to-start-because-of-the-settings-file-on-the-host) instead of running these commands.

To set a limit of 60 minutes, run these commands as root in a terminal on the host. If you adapt them, keep the `rm -f` line and the `-T` option.

```bash theme={null}
install -d -m 0755 -o root -g root /etc/claude-desktop-ssh &&
rm -f /etc/claude-desktop-ssh/settings.json.new &&
printf '%s\n' '{"unattendedLimitMinutes": 60}' > /etc/claude-desktop-ssh/settings.json.new &&
chown root:root /etc/claude-desktop-ssh/settings.json.new &&
chmod 0644 /etc/claude-desktop-ssh/settings.json.new &&
mv -fT /etc/claude-desktop-ssh/settings.json.new /etc/claude-desktop-ssh/settings.json
```

The file `/etc/claude-desktop-ssh/settings.json` must meet these conditions:

* **Value**: use a whole number of minutes, with no quotes. 1 to 14 count as 15, and more than 43200 (30 days) counts as 43200. `0`, a negative number, a fraction, and an empty file are errors.
* **Owner and mode**: root owns the file and every folder above it, and other accounts can read them but can't write to them, as with mode `0644` on the file and `0755` on the folders.
* **File system**: the file and the folders above it are on the machine's own disk or in the container's image, not on a network share.

Otherwise, remote servers on the host start no new engines until root [fixes the file](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#claude-code-fails-to-start-because-of-the-settings-file-on-the-host). Until then, each remote server keeps applying the limit that it already read, or only the 30 days if it read none.

If SSH logins start in a container, write the file in that container's own `/etc`.

To turn the limit off, run `rm -f /etc/claude-desktop-ssh/settings.json` as root on the host.

### Confirm the time limit

Connect once from Claude Desktop and wait a minute. Then run this command as the SSH user in a terminal on the host:

```bash theme={null}
for log in ~/.claude/remote/run/*/remote-server.log; do echo "$log"; grep '\[Server\].*claude-desktop-ssh/settings.json' "$log" | tail -n 1; done
```

For each device that has connected, the command prints the last line that the device's remote server logged about the file. Ignore a line from before you wrote the file.

* **`sets an unattended limit of 60 minutes`**: the limit is in force for that device.
* **`nobody has used this helper`**: the limit ended that remote server. After a reconnection, look for this line in `remote-server.log.old`.
* **`can't be used`**: [fix the settings file](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#claude-code-fails-to-start-because-of-the-settings-file-on-the-host).
* **`No unattended limit is set`**: check that the file exists and has an `unattendedLimitMinutes` key, spelled exactly.
* **No line**: that remote server comes from a Claude Desktop version earlier than 6.6395.0 and ignores the file. After the device updates, the old server keeps running until Claude Desktop replaces it at a later connection, or until you [end it](https://code.claude.com/docs/en/desktop-ssh-admin#files-and-processes-on-the-remote-machine).

### When the count toward the time limit starts

The count starts when the host notices that no Claude Desktop is connected to the remote server. After a closed lid or a lost network, that takes about 5 to 16 minutes with the SSH server's default settings.

The count doesn't run while Claude Desktop is connected, even with no one at the device. Each reconnection, such as when the device wakes, starts the count over. A turn that the engine starts by itself, such as a `/loop` task, doesn't pause or restart the count, and ends with the engine if it still runs at the limit.

### What users see on a host with a time limit

A session starts with a line such as "This host stops Claude Code after 1 hour when no one is connected."

If the limit ends a running turn, the user sees `Claude Code on <host> stopped before finishing`. The turn is lost, with its shell commands and background tasks, and the conversation is kept. To continue, the user selects **Try again** or sends a message.

### Work that starts on the host with no one at the device

While Claude Desktop is connected, it can start new work on the host with no one at the device, for example:

* **Automatic messages**: a message that no person sent, such as one from another session, can start an engine again.
* **Waiting messages**: a message that was still waiting to be sent goes out at the next launch or reconnection.
* **Interrupted turns**: Claude Desktop can [continue a turn by itself](#turns-that-claude-desktop-continues-by-itself), in the session's permission mode. If Claude Desktop knows that the time limit ended the turn, it waits for the user instead.

The time limit ends this work too, once no one has been connected for that long again.
