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

# SSH remote sessions on Amazon Bedrock

> Sign in to Amazon Bedrock with an AWS profile on the SSH host, and let users resume Claude Code sessions that are saved on the host

On Amazon Bedrock, the [Claude Code engine](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#how-a-remote-session-works) in an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) can sign in with an AWS profile on the host. Users can also [resume a Claude Code session that is saved on the host](#resume-a-session-that-is-saved-on-the-host).

## Amazon Bedrock with a named profile

With a [named profile](https://claude.com/docs/third-party/claude-desktop/bedrock.md#named-profile), the device's AWS credentials stay on the device. Claude Desktop sends the host the profile's name and the folder that holds the AWS files, and nothing else from the profile. The engine signs in to AWS with the profile of that name on the host, in the AWS Region that your Claude Desktop configuration sets.

Your `inferenceCustomHeaders` and your telemetry collector's endpoint and headers still go to the host. Session titles, tasks, and the connection test still use the profile on the device.

> [!NOTE]
>
> Signing in with the host's profile requires Claude Desktop 7.37095.0 or later, and a Linux or macOS host.

In Claude Desktop 20.12914.0 or later, the steps below also apply to an AWS profile on [Claude Platform on AWS](https://claude.com/docs/third-party/claude-desktop/claude-platform-on-aws.md#use-an-aws-profile), with that provider's permissions in place of those for Amazon Bedrock. With in-app AWS sign-in (IAM Identity Center) on either provider, users [sign in on the host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sign-in-on-the-host-with-aws-or-google) instead.

### Set up the profile on each host

First set [`inferenceBedrockProfile`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencebedrockprofile) to the profile's name. With no name, and `~/.aws` as the folder, SSH sessions are refused unless a [launcher](#named-profiles-and-corporate-launchers) starts Claude Code. Then take these steps on each host, for each user who connects to it.

**1. Add the profile**

Create a profile with that name in a `config` file, a `credentials` file, or both, in `~/.aws` or [the folder that `inferenceBedrockAwsDir` names](#use-another-folder-for-the-aws-files). The engine signs in only through this profile, so the profile must name its own source of credentials. An instance role on the host isn't enough by itself.

Claude Code runs as the user and must be able to read the files. If security software keeps it out of `~/.aws`, agree on an exception or another folder with your security team.

**2. Limit the profile's permissions**

Give the profile access to Amazon Bedrock only. The `aws` commands that Claude runs on the host use the same profile. Then [protect the AWS files](#protect-the-aws-files-on-the-host).

**3. Check network access**

Make sure that the host can reach the [AWS hosts that the profile signs in through](https://claude.com/docs/third-party/claude-desktop/firewall.md#inference-provider). On a host that reaches AWS only through a proxy, a profile that assumes a role doesn't sign in, even if it works in a terminal on that host.

**4. Sign in, if the profile needs it**

Have the user sign in to AWS from a terminal on the host. Single sign-on needs version 2 of the AWS CLI on the host. Claude Desktop can't sign in on the host or renew that sign-in, so when it expires, turns fail until the user signs in there again.

### Protect the AWS files on the host

The files on the host decide which AWS account receives the engine's requests and which `credential_process` program runs, outside the sandbox.

* Use regular files, not links, in a folder of their own directly under the home directory, such as `~/.aws`. Keep project files out of that folder.
* Let only the user who signs in read or write the files and their folder.
* Keep sessions from starting in the home directory itself with [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/ssh-policy#managed-configuration-on-the-remote-host).
* Prefer credentials that expire.

If the profile names a `credential_process` program, the safest place for the program is one that the user can't write to, because Claude Code runs the program outside the sandbox. At the least, keep the program where no other user can change it, and outside the folder the session was opened in, every folder in `allowedWorkspaceFolders`, and the [other places](https://code.claude.com/docs/en/sandbox-reference#filesystem-isolation) where the sandbox lets commands write.

Claude Code blocks some writes to the AWS files. The block is Claude Code's own check, not a file permission. Claude can read the files, and other programs that run as the user can change them.

* **File tools**: Claude's file-editing tools are blocked for everything under the files' folder, but not for the folders above it.
* **Shell commands**: where [Claude Code's sandbox](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-status-on-the-remote-host) runs, it keeps sandboxed shell commands from writing to the `config` and `credentials` files. Don't rely on that in a session that can write to their folder, such as one opened in the home directory.

### Use another folder for the AWS files

Set [`inferenceBedrockAwsDir`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencebedrockawsdir) to a folder under the user's home directory, such as `~/corp-aws`, and not to the home directory itself. The key applies to both the host and the device, so the device's files must be in that folder too. With another folder and no `inferenceBedrockProfile`, the engine uses the profile `default`.

Keep a single sign-on profile in `~/.aws`, on the host and on the device, because `aws sso login` saves its token in `~/.aws/sso/cache` whichever folder holds the profile. With that profile in another folder, the engine doesn't sign in on a host that reaches AWS only through a proxy.

Whichever folder you use, each folder name in its path on the host, including the home directory's, can hold only letters, digits, and `. _ @ + = : ~ -`. Otherwise, the session is refused with `Couldn't start Claude Code on <host>`.

### Keep sessions from using the profile on a host

Check existing hosts before you update Claude Desktop, because a profile with the configured name that is already on a host is used as it is. Signing in with the host's profile has no configuration key of its own, and applies to every Linux or macOS host that `sshHostAllowlist` allows.

To keep new sessions from using the host's profile, use one of these options:

* **On one host**: keep the host's name off [`sshHostAllowlist`](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions#enable-ssh-remote-sessions) and outside its wildcards. New SSH sessions and connections under that name are then refused.
* **On a host that names a launcher**: turn on `claudeCodeProcessWrapperEnabled`, so that the launcher starts Claude Code.
* **For the whole deployment**: set `inferenceBedrockAwsDir` to a folder outside the user's home directory, and move the device's AWS files there. SSH sessions are then refused unless a launcher on the host starts Claude Code. This option doesn't suit a single sign-on profile, which must stay in `~/.aws`.

Deliver these keys where users can't change them. Don't count on these options to end an engine that is already running. Stop its processes on the host, and revoke its credentials in AWS.

### Named profiles and corporate launchers

With `claudeCodeProcessWrapperEnabled` on, a [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) that the host names starts Claude Code. If the key is off or unset, or Claude Desktop finds no launcher on the host, a new session signs in with the host's profile. To keep sessions on a launcher:

1. Name the launcher on every host that `sshHostAllowlist` allows.
2. Turn on `claudeCodeProcessWrapperEnabled` in the device's [managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#devices-with-a-managed-profile), so that users can't turn it off.
3. To refuse sessions where no launcher is found, also [set `inferenceBedrockAwsDir` to a folder outside the user's home directory](#keep-sessions-from-using-the-profile-on-a-host).

Use your own controls on the host to keep Claude Code from running without your launcher. Claude Desktop learns about the launcher from the host itself, as the account that signed in, so it can't make sure that a host that reports no launcher has none, or that the launcher is your organization's.

## Resume a session that is saved on the host

On Amazon Bedrock, users can pick up a Claude Code session that is saved on a Linux or macOS host and continue it in Claude Desktop. Requires Claude Desktop 6.28899.6 or later. Have the user take these steps:

1. In **Code**, start a new session on the SSH host, in the folder that the earlier session ran in.
2. Before sending anything, type `/resume` in the message box. Select **Trust workspace** if Claude Desktop asks.
3. Select a session and send a message.

The session resumes with the model and effort level that were selected when the user typed `/resume`. For errors, see [Resume is missing or fails on an SSH host](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#resume-is-missing-or-fails-on-an-ssh-host).

### Where resuming a saved session is available

The device, the host, and the saved session must all use Amazon Bedrock. Check these conditions:

* **The device sends requests straight to Amazon Bedrock.** [`inferenceProvider`](https://claude.com/docs/third-party/claude-desktop/configuration#inferenceprovider) is `bedrock` or `mantle`, and [`inferenceBedrockBaseUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencebedrockbaseurl) is unset or names Amazon's own Bedrock endpoint.
  * A VPC endpoint for `bedrock-runtime` counts. With Claude Desktop 7.37095.0 or later, so does one for `bedrock-runtime-fips` or `bedrock-mantle`.
  * A proxy or gateway address doesn't count, and hides `/resume`. Identity provider sign-in needs a proxy address, so it doesn't qualify.
* **The device doesn't use preinstalled programs.** [`sshHostProgramsPreinstalled`](https://claude.com/docs/third-party/claude-desktop/ssh-hosts#preinstall-the-remote-server-and-claude-code-on-ssh-hosts) is unset or `false`.
* **The engine has a credential on the host.** The credential kind [works on a remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host), or a [launcher that the host's managed settings name](#resume-through-a-corporate-launcher) starts Claude Code and supplies the credential.
* **The host's Claude Code managed settings, if it has any, hold the session to Amazon Bedrock.** They must contain an [`allowedProviders`](https://code.claude.com/docs/en/settings-reference#allowedproviders) list with only `bedrock` and `mantle`, or contain no such list and set `"parentSettingsBehavior": "merge"`.
* **The whole session ran on Amazon Bedrock.** Claude Desktop leaves out a session that holds a reply from another provider, or that was ever opened under a Claude sign-in.

Users can't list or select sessions on a host that [`sshHostAllowlist`](https://claude.com/docs/third-party/claude-desktop/configuration#sshhostallowlist) doesn't allow. If you set [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders), the same goes for a folder whose real location on the host is outside that list, and for every folder if the list is empty.

### Resume through a corporate launcher

To use `/resume` with a [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md), name the launcher in the host's Claude Code managed settings, and set [`claudeCodeProcessWrapperEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#claudecodeprocesswrapperenabled) to `true` on the device. On Amazon Bedrock, `/resume` isn't available with a launcher that isn't named in those settings and locates Claude Code itself.

The launcher must do the following:

* **Answer `auth status --json` within 33 seconds** (15 seconds before Claude Desktop 7.37095.0), by passing those arguments on and printing no `{` or `}` of its own to standard output. Claude Desktop checks the provider this way before it lists sessions, when the user selects one, and at the first message.
* **Pass on every option and environment variable that it receives**, apart from the credential that it sets. Some of them hold the session to Amazon Bedrock, and keep the engine from using a system prompt or tool definitions that the session file records. Claude Desktop can't always tell if a launcher drops them.
* **Send requests straight to Amazon Bedrock.** A resumed session doesn't start if the launcher points them at a proxy or gateway, for example in `ANTHROPIC_BEDROCK_BASE_URL`.

### What Claude Desktop copies from the host

Resuming a session brings its conversation from the host to the user's device:

* **When the user lists sessions**: Claude Desktop fetches the first and the last 64 KiB of each session file that passes its Amazon Bedrock check. For the folder's other session files, only the name, the project folder's name, the size, and the time reach the device.
* **When the user selects a session**: before the user sends anything, Claude Desktop copies the whole conversation, with the conversation's subagent files and every `agent-*.jsonl` file in the same project folder, which it doesn't check. The copy goes to [Claude Code's store on the device](https://claude.com/docs/third-party/claude-desktop/data-storage.md#removing-data), as for every SSH session.
* **Afterward**: the copy follows the host's file. What someone later adds to that conversation in a terminal reaches the device too, unchecked.
* **From the first message**: the engine sends the earlier conversation to Amazon Bedrock, including tool results.

Other Claude Code sessions on the device, in Claude Desktop or in a terminal, can read the copy under whatever provider or sign-in they use. The conversation can leave Amazon Bedrock that way.

`allowedWorkspaceFolders` applies to the folder that the user picks. A terminal session isn't bound by that list, so file contents from elsewhere on the host can be in a conversation that reaches the device.

To stop the copying, have the user delete the session in Claude Desktop. That removes the copy from the device and leaves the host's file, with the turns that Claude Desktop added. [Automatic deletion](https://claude.com/docs/third-party/claude-desktop/data-storage.md#delete-idle-ssh-and-wsl-sessions) with `codeSessionRetentionDays` leaves the session and the copy in place, unless you also set `codeSessionRetentionIncludeSshAndWsl` to `true`.

> [accordion] How many session files Claude Desktop reads for a list
>
> Claude Desktop first runs `claude auth status` on the host, which opens no session. Claude Desktop 7.37095.0 or later then skips the sessions that it already has for this host, and checks up to 60 of the folder's other session files, from the newest.
>
> Names, sizes, and times reach the device for up to the folder's 200 newest session files (more if the folder's path on the host is over 200 characters long), and up to 20 for each of the folder's worktrees.

### Security limits of a resumed session

`/resume` has no configuration key of its own. Users get it when Claude Desktop updates, [wherever its conditions hold](#where-resuming-a-saved-session-is-available). Review these limits:

* **The Amazon Bedrock check can be trusted only as far as the session file that it reads.** The check can't tell one AWS account or region from another, so a session from an account with its own retention rules can continue in another account.
* **The engine treats a resumed conversation as its own earlier turns.** Like `claude --resume`, it also acts on what the file records without asking the user. For example, it sets up the session's scheduled prompts again, so they run when they are due.
* **Claude Desktop doesn't vouch for what a session file holds.** A user can select, by its title alone, a conversation that they have never seen.
* **The first message can run in Auto mode on a conversation that the user hasn't read**, and Auto mode is no guard against what the file holds. A resumed session starts in the mode that the new session would have started in, except that Bypass permissions becomes Accept edits. The user can change the mode afterward.

Take these precautions:

* **Give each person their own SSH user.** People who share one see each other's sessions. If a user selects a colleague's session, Claude Desktop copies it to that user's device and then writes in the colleague's file.

* **Keep `~/.claude` on the host writable by the SSH user alone.** Claude Desktop checks a session file's owner and mode, nothing finer, and only where the host can tell who owns a file. On such a host, it refuses a file that another user owns, or that the file's group or everyone can write, at the selection and again at the first message.

* **Have users end a session where it ran before they resume it**, with `/exit` in a terminal. The session continues in the same file, so messages can drop out of a conversation that is open in two places. Claude Desktop warns `This session may be open somewhere else` when it sees another process on the host, but it doesn't always see one.

* **Keep the host's conditions in place after a session is resumed.** Keep [what holds the session to Amazon Bedrock](#where-resuming-a-saved-session-is-available) in any managed settings that the host has or gets, and keep the launcher passing on every option and variable. Otherwise, a resumed conversation is no longer held to Amazon Bedrock, and no message says so.

  Claude Desktop checks which provider the host uses up to the first message, and again only if the host's address is edited.

* **Don't move a device back to an earlier release once its user has resumed a session this way.** An earlier release starts a resumed session without these checks.
