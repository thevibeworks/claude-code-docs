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

# Desktop and filesystem access

> How Claude Desktop on 3P reads and writes files on the user's machine, and how to constrain it

Like [standard Claude Desktop](https://claude.com/docs/cowork/overview.md), Claude Desktop on third-party (3P) works directly with files on the user's computer. Users attach one or more **workspace folders** to a session; the agent can then read, create, and modify files inside those folders, and run code against them inside the sandbox VM.

## Workspace folder allowlist

Set [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) in the managed configuration to restrict which paths users may attach as workspace folders.

| Value | Behavior |
| - | - |
| Unset | Users can attach folders that they have OS-level access to, as in standard Claude Desktop. The Claude tab refuses protected folders, such as `~/.ssh` and the app's own data folder. |
| `["~/Documents/Claude", "/Volumes/Shared/Projects"]` | Users may attach only folders **inside** one of the listed roots. |
| `[]` | No folders may be attached, and Code sessions don't start. The agent can still create files in its own sandbox scratch space and work with the files that Claude Desktop keeps for the user, such as skills, live artifacts, and memory notes. The agent cannot read or write the rest of the user's filesystem, except through programs that run as the user, such as local MCP servers, [plugin hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md), and [mods](https://claude.com/docs/third-party/claude-desktop/code-mods.md). |

A leading `~` expands to the user's home directory, so a single profile can express per-user roots like `~/Documents/Claude` across the fleet. A path may also reference one of a fixed set of environment-variable tokens, such as `%OneDrive%` or `%USERNAME%`, listed in the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#allowedworkspacefolders). An entry that references any other `%VAR%`, or a variable that is unset on the device, adds no folder.

Each entry is either a plain path string or an object with these fields:

| Field | Description |
| - | - |
| `path` | The folder path (required). Subfolders are included. |
| `mode` | `rw` (the default) or `ro`. The agent can view and search a read-only folder but cannot modify it in a task in the Claude tab. In Code sessions other than SSH remote sessions, read-only applies to Claude's file tools only, and isn't enforced for shell commands. For SSH remote sessions, see [Read-only folders on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#read-only-folders-on-the-remote-host). |
| `isDefaultSelected` | When `true`, the folder appears already selected on the new-task page and skips the trust prompt. Users can remove it. |

For example, `[{"path": "~/Documents/Claude"}, {"path": "/Volumes/Shared/Reference", "mode": "ro"}]` lets users work in their own folder and consult the shared reference folder without changing it.

> [!WARNING]
>
> List the folders that users work in, such as `~/Documents/Claude`, rather than the home folder or a folder that contains it, such as `/Users`. The home folder holds credentials and shell startup files, and Claude can read every listed folder, whatever `mode` the entry sets. Setting `mode` to `ro` on a home folder keeps Claude from changing it in tasks in the Claude tab, but not in Code sessions.

> [!NOTE]
>
> The allowlist controls what users can **attach**. In a task in the Claude tab, Claude can also read the listed folders without the user attaching them. In [**Auto**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled) mode, Claude can also change files there, unless the entry's `mode` is `ro`. The allowlist doesn't limit [local MCP servers](https://claude.com/docs/third-party/claude-desktop/extensions.md#user-extensions), which run as the user.
>
> * **Within an attached read/write folder**: the agent can read and write the files that the user's OS account can reach. In the Claude tab, Claude Desktop blocks a set of protected locations, such as `~/.ssh`. That set doesn't include every file that holds credentials.
> * **Outside the allowed roots**: folders can't be attached in the Claude tab. In Code sessions, Claude's file tools can't open files outside the allowed roots, apart from [plugin files](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#plugin-files-under-allowedworkspacefolders) and, in a local session, Claude Code's own plan files.
>
> A Code session's shell commands are confined only by the sandbox described under [Code](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy). Where it applies, they can't change most files outside the roots. They can still read files outside the roots, except in the locations that [`blockReadsOutsideWorkingDirectories`](https://claude.com/docs/third-party/claude-desktop/configuration#blockreadsoutsideworkingdirectories) hides if you set it. Where it does not apply (Windows devices, hosts without the sandbox dependencies), the allowlist does not confine them. There, `blockReadsOutsideWorkingDirectories` hides no files from shell commands, and [only some commands need approval](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#reads-outside-the-working-directories).

## Network drives on Windows

Users can attach a mapped network drive (for example, `Z:\`) as a workspace folder through the folder picker. Raw UNC paths (`\\server\share`) are not supported; map the share to a drive letter first.

What the agent can do on the network drive depends on whether the drive was mapped and reachable when the sandbox started:

* **Mapped and reachable at sandbox start:** the sandbox mounts the attached folder alongside local folders. File tools and shell commands both work.
* **Mapped later, or unreachable at sandbox start:** file tools still work, but shell commands cannot reach the drive. Copy the relevant files to a local folder before running a script or build against them.

The sandbox can stay running between sessions. A drive the user maps while the sandbox is already up falls into the second case until the sandbox next restarts. An attached folder below a DFS link is always in the second case.

> [!WARNING]
>
> For tasks, tell users not to attach a network folder that Windows keeps available offline through Offline Files, such as a redirected Documents folder. In that kind of folder, a shell command that the agent runs to rename or save a file can instead delete the file from both the user's computer and the file server. The command can delete the file even if the user never approved deleting files.
>
> Have users work in a folder on the computer's `C:` drive and copy the results to the network folder themselves. To keep users from attaching any network folder, list only local folders in [`allowedWorkspaceFolders`](#workspace-folder-allowlist).
>
> If a file goes missing during a task, look in the same folder for a new file with an unfamiliar name. If no such file shows, turn on **Hidden items** under **View** in File Explorer. The file can hold the missing file's latest contents, and the user can copy it to the original name.

The agent cannot attach a network-drive path on its own. Only the user can attach one, in the folder picker or by clicking **Allow** if Claude Desktop asks whether the agent may access that folder. The rule that only the user can attach a network drive is a security boundary.

On macOS, network mounts under `/Volumes/` are treated as local folders.

## Removable drives on Windows

Users can attach a folder on a removable drive, such as a USB stick or an SD card, and file tools work there. The sandbox does not mount removable drives, so shell commands cannot reach them. Copy the relevant files to a local folder before running a script or build against them.

## WSL

You do not need Windows Subsystem for Linux (WSL) to run Claude Desktop, and there is no installation path inside WSL. Run the Windows app. Its sandbox for tasks uses the operating system's built-in virtualization, which the [readiness check](https://claude.com/docs/third-party/claude-desktop/installation.md#check-device-readiness) verifies.

To attach files that live inside WSL as a workspace folder, map the distribution's UNC path (`\\wsl$\<distro>` or `\\wsl.localhost\<distro>`) to a drive letter and attach the [mapped drive](#network-drives-on-windows), or copy the files to a local Windows folder.
