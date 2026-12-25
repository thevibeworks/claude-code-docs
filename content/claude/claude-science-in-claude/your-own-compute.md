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

# Your own compute in Claude Science in Claude

> Run Claude Science code on your own computer, server, lab machine, or cluster.

Claude can run code in three places:

| | Anthropic's cloud (default) | Your own computer | Server, lab machine, or cluster |
| - | - | - | - |
| **Best for** | Quick analyses and small datasets | Keeping data loaded longer | Large or long-running jobs |
| **What you need** | Nothing to set up | Mac, Linux computer, or Windows PC. Intel Macs need desktop app version 19.9903 or later, and Windows on Arm PCs need 19.17116 or later. | Linux machine, Apple silicon Mac, or [Windows PC with WSL](#connect-to-wsl-on-windows) |
| **Files Claude can use** | Files you attach to the chat | Files you attach to the chat, and folders you add | Files in folders you name, and files you attach to the chat (except on a Mac connected with remote control) |
| **GPUs** | No | NVIDIA and Apple silicon GPUs, [with extra setup](#on-your-own-computer) | NVIDIA GPUs, and Apple silicon GPUs [with extra setup](#use-the-gpu-on-a-mac) |

**For cloud GPUs**: New [plugin](https://claude.ai/directory/modal) for Modal available in the Claude Directory. Usage is billed to your Modal workspace. On Team and Enterprise plans, an Owner adds the plugin first.

## On your own computer

In the [Claude desktop app](https://claude.com/download), go to **Settings > Capabilities** and turn on **Let Claude Science run code on this computer**. If you don't see it, update the app. If it still isn't there, ask for an analysis in a Claude Science chat, then pick your computer from the menu at the top that shows **Cloud computer** or your computer's name.

To help protect your Mac or Windows PC, code runs by default in a virtual machine, separate from your other software and from files you haven't added. Unless you raise its limits, it can use up to 4 processor cores and 4 GB of memory, or up to 8 GB if your computer has more than 16 GB. On Intel Macs and Windows on Arm PCs, the default is always 4 GB.

To raise these limits, open a chat that uses your computer in the desktop app. Select the computer icon (**Compute**) at the top right, then select your computer under **Remote compute**. Choose a **Memory limit** and **Processor limit**, then restart the app. On Windows, with desktop app version 19.39161 or later, you can also choose a **Disk size** of up to 100 GB. You can't shrink the disk afterward. If you need more, connect [a server, lab machine, or cluster](#on-a-server-lab-machine-or-cluster), or tell us what you need at [claude-science-feedback@anthropic.com](mailto:claude-science-feedback@anthropic.com).

> [!NOTE]
>
> Anthropic uses Claude to summarize the feedback you email to [claude-science-feedback@anthropic.com](mailto:claude-science-feedback@anthropic.com) and shares that feedback within Anthropic. Anthropic may use your feedback to improve its products and safety models. Don't send passwords, keys, patient data, or unpublished results.

Select **+** in the message box, then **Add folder**, to let code in the virtual machine use a folder. It can read, save, and overwrite files there. Once you allow deleting in that folder, it can also delete files permanently. Saving needs desktop app version 19.9903.1 or later.

You can run code directly on an Apple silicon Mac, in a sandbox. Code can use your installed software, but your files are less protected than in the virtual machine. In this mode, code can read folders you add, but can't change them. In a chat that uses your Mac, select **Compute**, select your Mac, then turn on **Run directly on this Mac**. This applies to all your Claude Science chats on that Mac, and needs desktop app version 19.9903 or later. On Team and Enterprise plans, it needs version 19.28495 or later, and [an Owner must allow it](#team-and-enterprise-plans).

If your Apple silicon Mac can't run the virtual machine, such as on macOS 13, there's no **Run directly on this Mac** switch. With desktop app version 19.39161 or later, the chat offers to run code directly instead. To undo that choice, turn off **Let Claude Science run code on this computer**. If code doesn't run on macOS 13, update to macOS 14 or later to use the virtual machine.

To use all of your computer's cores and memory, use its GPU, or read large files from your folders, connect your Apple silicon Mac or Linux computer with [remote control](#connect-with-remote-control), and on Linux, answer yes when setup asks about an NVIDIA GPU. Code then runs in a sandbox instead of a virtual machine. The sandbox helps keep your computer and data safe by limiting which files and sites the code can reach. A Mac's GPU needs [extra setup](#use-the-gpu-on-a-mac).

On Windows, [run code directly](#run-code-directly-on-windows) to use your Windows software, all your cores, or your NVIDIA GPU. You can also [connect to WSL](#connect-to-wsl-on-windows) for large files, large jobs, or your NVIDIA GPU.

### Run code directly on Windows

You need desktop app version 19.28495 or later, and Windows 11 24H2 or later with the November 2026 update. On an Arm PC, you need the app's Arm version, 19.39161 or later, and Windows 11 26H1 isn't supported yet. On Team and Enterprise plans, [an Owner must allow it](#team-and-enterprise-plans).

> [!WARNING]
>
> Code can use your GPU and installed software, but your files are less protected than in the virtual machine. Malicious code could reach them. Code can also permanently delete files in folders you add.

In a chat that [uses your PC](#on-your-own-computer), select **Compute**, select your PC, then turn on **Run directly on this PC**. This applies to all your Claude Science chats on that PC.

If your PC can't run the virtual machine, select **Turn on** when the chat offers to run code directly. This needs version 19.39161 or later.

Claude can run Python with pip packages, and programs in your Program Files folder. With version 19.39161 or later, packages come from your organization's package mirror if it has one, and installs fail if the mirror needs a login. Earlier versions use public PyPI. Claude can also run R scripts with the R you've installed. Conda packages and Claude Science's built-in R don't work yet. To use them, turn the setting off, or [connect another machine](#on-a-server-lab-machine-or-cluster) if your PC can't run the virtual machine. Git and Node.js scripts may not work. Programs that need a license server or are installed in your user folder may not work either.

### Run code on a Linux computer

On Linux, turn on [**Let Claude Science run code on this computer**](#on-your-own-computer) to run code directly on your computer, in a sandbox. Code can use your installed software, but your files are less protected than in a virtual machine. This needs desktop app version 19.28495 or later and Linux kernel 5.14 or later. On Team and Enterprise plans, [an Owner must allow it](#team-and-enterprise-plans).

## On a server, lab machine, or cluster

Choose how to connect your machine:

* **Remote control (recommended)**: [run one command on the machine](#connect-with-remote-control) to connect it over HTTPS. Code runs in a [sandbox](#turn-off-the-sandbox) that limits which files and sites it can reach.
* **SSH**: [connect from the Claude desktop app](#connect-over-ssh) if a firewall blocks remote control or you already use SSH. Claude runs shell commands as you, without a sandbox, and your computer needs to stay awake with the app open while Claude works.

You can use [your own computer](#on-your-own-computer) and a machine connected with remote control in the same chat. To run jobs on more than one server or cluster in the same chat, connect over SSH.

> [!NOTE]
>
> To use a machine connected with remote control in a chat you moved from the Claude Science app, ask Claude for the machine by name, then select **Allow**. In most moved chats, the machine replaces your own computer, and you can't switch back. To use both, or if the machine doesn't connect, start a new chat in the same project.

When you chat in a project, Claude can copy files uploaded to that project to a Linux machine connected with remote control, so code there can use them.

### Connect with remote control

1. Go to [claude.ai/science](https://claude.ai/science), select **Add compute** under **Remote compute**, and copy the command.
2. Run the command in a terminal on the machine you're connecting. Sign in with the same Claude account and organization, and answer yes to the questions. On a Mac, answer no to the GPU question unless you [need the GPU](#use-the-gpu-on-a-mac). Setup also asks where to save your results. Press Enter to use `~/claude-science-work`, or enter a new folder outside your data folders.
3. Back in the **Add compute** window, pick the machine and select **Start new chat**.
4. Name the folder with your data when you ask for an analysis: "Plot the counts in /data/liver-rnaseq." By default, Claude reads your data folders without changing them, and saves results in the folder you chose. Reports and exports stay in `~/claude-science`, and on Linux, so do copies of finished files.

On a Slurm cluster, ask Claude to submit a Slurm job for large jobs or GPUs. To keep data loaded between steps, ask Claude to run the chat's code in one Slurm job. That job uses your allocation until it has been idle for half an hour or reaches its time limit, which is 8 hours unless you ask for a different one. To use several nodes or your own Slurm scripts, allow Claude to submit the job as you, outside the [sandbox](#turn-off-the-sandbox).

To keep a Linux machine connected after you close the terminal, answer yes when setup asks to keep it running. If you connect a Mac or WSL, leave the terminal open to stay connected, and run the command again after a restart. If the machine sleeps or goes offline, it can reconnect to your chat by itself, even days later, until you disconnect it. If it restarts, you need to allow it again.

To save results in a different folder later, run this command on the machine. If it's connected in an open terminal, press Ctrl+C there first. Use a new or empty folder outside your data folders. This works only with the sandbox on.

```bash theme={null}
~/.local/bin/claude update && ~/.local/bin/claude remote-control --only-plugins claude-science --config claude-science.work_folder=/path/to/folder
```

In a new chat, Claude asks to use the machine you used last. Select **Allow**, or connect a different one from **Add compute**. If the machine doesn't connect, see [Troubleshooting](https://claude.com/docs/claude-science-in-claude/troubleshooting.md#when-your-server-lab-machine-or-cluster-doesn%E2%80%99t-connect). To see your machines, or get the steps to disconnect one from all chats, go to [**Settings > Capabilities**](https://claude.ai/settings/capabilities).

### Connect over SSH

You can connect to Linux machines and Apple silicon Macs over SSH.

> [!WARNING]
>
> Over SSH, Claude can run shell commands as you, with no sandbox. It can do anything you can on that machine, including changing and deleting files. In **Auto** mode, Claude doesn't ask before each command, but an automated safety check reviews it first.

1. In the [Claude desktop app](https://claude.com/download), go to [**Science**](https://claude.ai/desktop/science) in the sidebar, select **Add compute** under **Remote compute**, then select **Connect over SSH instead** if you see it. This needs version 18.57950 or later.
2. Pick your machine, or select **Add SSH connection** to add it. On Windows, the app doesn't use SSH keys or config inside WSL, so copy your key to the `.ssh` folder in your Windows user folder.
3. Select **Connect** (or **Start new chat**, then send the message). When Claude asks, select **Allow**. Claude can then use the machine in your other chats in the app too.
4. If Claude can't run Claude Science code on the machine, update the app. If it still can't, also turn on [**Let Claude Science run code on this computer**](#on-your-own-computer). The code still runs on the machine you connected.

Keep your computer awake and the app open while Claude works. Claude runs your own programs and Slurm jobs as shell commands, with no sandbox. If Claude Science's sandbox can't start on the machine, Claude can run analysis code without it. With desktop app version 19.28495 or later, select **Allow** when the app asks to run code there without a sandbox. The app asks only in chats that you write in the desktop app. It doesn't ask in the new version of projects, or in most chats on Team and Enterprise plans.

With desktop app version 19.9903 or later, Claude Science code can use a Linux machine's NVIDIA GPUs. On a cluster, or if the code can't reach the GPU, ask Claude to use plain SSH commands for GPU work.

Claude can export an analysis, and copy files between the machine and the chat. It can also copy large files from the machine to a folder you've added from your computer. These need version 19.9903 or later.

With version 19.28495 or later, new chats that run sandboxed code on the same machine share package environments, unless the machine uses Slurm or a network home folder.

> [!NOTE]
>
> When SSH chats don't share environments, starting a chat can delete inactive chats' Python and R packages to free disk space. Your work files stay. If you return to one of those chats, Claude reinstalls the packages, except any added with shell commands.
>
> The cleanup can break a program you left running with those packages, such as in `tmux`. Before you start a long-running program, ask Claude to create a separate environment for it.

### Connect to WSL on Windows

To use Ubuntu in Windows Subsystem for Linux (WSL 2) on your own PC, [connect with remote control](#connect-with-remote-control) and run the command in the Ubuntu terminal. Code runs in a sandbox. Leave that terminal open to stay connected, and run the command again after a restart.

You can also connect over SSH with these steps. Over SSH, shell commands run with no sandbox, and can change your Windows files too.

1. In the Ubuntu terminal, run `sudo apt install openssh-server bubblewrap`, then `sudo service ssh start`.
2. Run `hostname -I` there to get Ubuntu's address.
3. Follow the steps to [connect over SSH](#connect-over-ssh). For the SSH host, enter your Ubuntu username and that address as `username@address`. Select **Trust and connect**, then enter your Ubuntu password.

Keep the Ubuntu window open or minimized while Claude works. After a restart, open Ubuntu again. If Claude can't connect over SSH, run `hostname -I` there to check the address.

### Let code change your files

On a Linux machine you [connect with remote control](#connect-with-remote-control), ask Claude to change or save files in a folder, then choose how much to allow:

* **Every chat on that machine**: accept when Claude offers to change **File access** from **Read-only** to **Read and write**. Claude can then change files in most of your folders without asking again. To turn this off, ask Claude to set it to **Read-only**. Code that's already running can change files until it stops.
* **One folder in one chat**: tell Claude to ask for only that folder, then allow it. This lasts for the rest of that chat.

Slurm batch jobs in the sandbox can still only read these folders.

> [!WARNING]
>
> Code can change and delete your files with no undo, or leave a file that later runs as you, outside the sandbox. For riskier folders, such as one that holds programs, Claude explains the risk and asks again.

If you connected the machine on or before December 17, 2026, first run the **Add compute** command on it again and answer yes to the questions.

### Let code reach more websites

If code in the [sandbox](#turn-off-the-sandbox) on a machine you connected can't reach a site, ask Claude to allow that site. To open HTTPS sites for the chat without naming each one, ask Claude to "allow any website". If the machine's admin limits sites, or Claude Science uses your organization's proxy, ask for permitted sites one at a time.

> [!WARNING]
>
> With any website allowed, code can send any file it can read to any site, and can reach some of your organization's internal sites. In **Auto** mode, or if you chose **Always allow** for an earlier site, Claude can allow sites without asking you to confirm.

### Check on a job from your phone

Start a long job on a machine you connected. Later, open the same chat in the Claude mobile app and ask Claude how the job is going. If the app asks, confirm it's you or sign in again.

* **Remote control**: keep the machine connected. On Linux, answer yes when setup asks to keep it running.
* **SSH**: keep your computer awake with the Claude desktop app open.

### Use the GPU on a Mac

To help protect your Apple silicon Mac, code in the [sandbox](#turn-off-the-sandbox) can't use the Mac's GPU by default. Without the GPU, PyTorch uses the CPU, and MLX doesn't work. If your admin requires a sandbox for Claude Code, you can't turn the GPU on.

> [!WARNING]
>
> With the GPU on, code can get out of the sandbox and do anything you can on that Mac.

To turn the GPU on in the desktop app, select **Also let code use your GPU** when you turn on **Run directly on this Mac**. If that setting is already on, turn it off and on again.

If you don't see that option, use remote control:

1. [Connect with remote control](#connect-with-remote-control).
2. Answer yes when setup asks to let code use your Mac's GPU, and again if it asks to restart Claude Science. Restarting stops any running code. If you've answered the GPU question before, change your answer with the next set of steps.
3. In the new chat, ask Claude to check that its code can use the GPU.

Setup asks only once. To change your answer and turn the GPU on or off:

1. Press Ctrl+C in the terminal where you connected the Mac.
2. Open a new terminal window and run `rm ~/.claude/state/only-plugins/state/claude-science-mac-gpu.json`.
3. Connect again from that window and answer the GPU question. If setup asks to restart Claude Science, answer yes.
4. In a new chat, ask Claude to check whether its code can use the GPU.

For a Mac you [connect over SSH](#connect-over-ssh), ask Claude how to turn the GPU on.

### Turn off the sandbox

On a machine you connect with the **Add compute** command, code runs in a sandbox. This helps keep your machine and data safe by limiting which files and sites the code can reach. When code needs to reach more than the sandbox allows, you can turn the sandbox off. These steps don't apply [over SSH](#connect-over-ssh). On Team and Enterprise plans, [an Owner can block this](#team-and-enterprise-plans). If the command says your admin doesn't allow it, keep the sandbox on or ask an Owner.

> [!WARNING]
>
> Without the sandbox, code can do anything you can on that machine, including deleting files and sending your passwords and data to anyone. In **Auto** mode, Claude can run code without asking you first.

1. If the machine is connected, disconnect it by pressing **Ctrl+C** in its terminal. If it's connected in the background, run `~/.local/bin/claude remote-control --only-plugins claude-science --stop` there instead.

2. In a terminal on the machine, run `~/.local/bin/claude update`, then this command. Accept the warning, sign in with the same Claude account, and answer the questions.

   ```bash theme={null}
   ~/.local/bin/claude remote-control --only-plugins claude-science --dangerously-skip-sandbox
   ```

3. Start a new chat, and connect the machine from **Add compute**.

To turn the sandbox back on, repeat these steps without `--dangerously-skip-sandbox`. Code that already started may keep running.

## Team and Enterprise plans

> [!NOTE]
>
> If your organization has HIPAA compliance enabled, follow [the steps for HIPAA organizations](#hipaa-organizations).

If you're an Owner, choose where members can run code in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science). These settings appear after you set up Claude Science, and aren't available to every organization yet:

| Setting | What members can do | Default |
| - | - | - |
| **Cloud** | Run code in Anthropic's cloud | On |
| **Members' computers** | Run code in a [virtual machine on their own computer](#on-your-own-computer) | On for Team. On Enterprise, you choose during set-up. |
| **Remote Control** | Connect a server or cluster with [remote control](#connect-with-remote-control). With **Members' computers** on, they can also run code directly on their own computer ([where supported](#on-your-own-computer)), with less protection for their files. | Off |
| **SSH** | Connect a server or cluster [over SSH](#connect-over-ssh), where shell commands run with no sandbox | On |

With **Cloud** off, Claude Science's tools run code only in the other places you allow. Claude can still run commands in the cloud, which **Cloud code execution and file creation** controls in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). Keep that setting on, because Claude Science can't run analyses or skills in chats without it. **Cloud** also needs **Chat and Cowork unified** on.

Under **Remote compute**, you can allow **SSH** and leave **Remote Control** off. To keep Claude Science off servers and clusters, turn off both. Blocking SSH needs desktop app version 18.57950.2 or later. Changing **Remote Control** also changes it in Claude Code, and **SSH** also applies to the standalone app.

To let members run code directly on a Mac, Windows PC, or Linux computer, also leave **Desktop** on in [**Organization settings > Claude Code**](https://claude.ai/admin-settings/claude-code). Running code directly isn't available to some organizations, including HIPAA organizations.

When **Remote Control** is off, members may see **Request access** at [claude.ai/science](https://claude.ai/science). Owners can review these requests on the [**Requests** tab](https://claude.ai/admin-settings/notifications?tab=requests) in **Organization settings**.

[Over SSH](#connect-over-ssh), Claude Science code needs **Members' computers** on, but shell commands don't. SSH also needs **Computer access** and Claude Code's **Desktop** setting left on. To allow only some hosts, [restrict which hosts members can connect to](https://code.claude.com/docs/en/desktop-ssh-admin#restrict-hosts-or-turn-ssh-sessions-off).

If your Enterprise organization uses [custom roles](https://claude.ai/admin-settings/roles), also turn on these permissions for the roles that need them:

* Your own computer: **Local code execution**
* Directly on a Mac, Windows PC, or Linux computer: **Local code execution**, **Claude Code**, **Claude Code cloud sessions**, and **Claude Code remote control**
* Server, lab machine, or cluster: **Claude Code**, **Claude Code cloud sessions**, **Claude Code remote control**, and **Computer access**

By default, members who connect with remote control (Claude Code 2.1.347 or later) can [turn off the sandbox](#turn-off-the-sandbox) or allow Slurm jobs outside it. To block both, an Owner adds `"remoteTools": { "allowWithoutSandbox": false }` in [**Organization settings > Claude Code > Managed settings**](https://claude.ai/admin-settings/claude-code). Settings saved there [replace most Claude Code settings you deploy to devices](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources), so copy those in too. With the block in place, the command to turn off the sandbox stops with a message that begins "Your admin doesn't allow".

To have members' computers install packages from your organization's mirror, see [Use a package mirror](https://claude.com/docs/claude-science-in-claude/tools-and-environments.md#use-a-package-mirror).

### HIPAA organizations

In a HIPAA organization, an Owner can let members run code in a [virtual machine on their Mac or Windows PC](#on-your-own-computer), and on a server or cluster [over SSH](#connect-over-ssh). Claude Science can't use remote control in these organizations.

> [!WARNING]
>
> Claude Science is not HIPAA eligible and isn't covered under your Business Associate Agreement (BAA), including the code Claude runs on members' computers and on machines they connect to over SSH. You must keep protected health information (PHI) out of Claude Science.

After you [set up Claude Science](https://claude.com/docs/claude-science-in-claude/overview.md#hipaa-organizations):

1. In [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science), turn on **Members' computers** and accept the notice. SSH needs this too, even for shell commands.
2. On the same page, choose whether to allow **SSH**, where shell commands run with no sandbox. It starts off, unless it's already on for the standalone app.
3. SSH needs access to Claude Code. Before you give it to members who don't have it yet, ask them to copy any work they need out of their Cowork task folders. Afterwards, their computers can [permanently delete Cowork tasks](https://claude.com/docs/cowork/hipaa-setup.md#when-claude-desktop-deletes-cowork-tasks) that have been inactive for more than 30 days, by default.
4. For SSH, also turn on **Desktop** in [**Organization settings > Claude Code**](https://claude.ai/admin-settings/claude-code) and **Computer access** in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). These two settings also apply outside Claude Science.
5. If you use [custom roles](https://claude.ai/admin-settings/roles), turn on **Local code execution** for the roles that need it. For SSH, also turn on **Claude Code** and **Computer access**.
6. Ask members to update the desktop app to version 19.39161 or later and turn on [**Let Claude Science run code on this computer**](#on-your-own-computer).

In HIPAA organizations, Claude can't add files from these machines to the chat, and code in the virtual machine can't read files attached to the chat. To use their own data in the virtual machine, members select **+** in the message box, then **Add folder**.
