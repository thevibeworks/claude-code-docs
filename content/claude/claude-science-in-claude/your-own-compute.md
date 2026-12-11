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
| **What you need** | Nothing to set up | Apple silicon Mac, or Windows PC with an Intel or AMD processor | Linux machine or Apple silicon Mac |
| **Files Claude can use** | Files you attach to the chat | Files you attach to the chat, and folders you add | Files you attach to the chat, and files in folders you name |
| **GPUs** | No | Only on a Mac you connect as a lab machine | NVIDIA and Apple silicon GPUs |

## On your own computer

In the [Claude desktop app](https://claude.com/download), go to **Settings > Capabilities** and turn on **Let Claude Science run code on this computer**. If you don't see it, update the app. If it still isn't there, ask for an analysis in a Claude Science chat, then pick your computer from the menu at the top that shows **Cloud computer** or your computer's name.

To help protect your computer, code runs in a virtual machine, separate from your other software and from files you haven't added. By default, it can use up to 4 processor cores and 4 GB of memory, or up to 8 GB if your computer has more than 16 GB.

To raise these limits, open a chat that uses your computer in the desktop app. Select the computer icon (**Compute**) at the top, then select your computer. Choose a **Memory limit** and **Processor limit**, then restart the app. If you need more, connect [a server, lab machine, or cluster](#on-a-server-lab-machine-or-cluster), or tell us what you need at [claude-science-feedback@anthropic.com](mailto:claude-science-feedback@anthropic.com).

Select **+** in the message box, then **Add folder**, to let code in the virtual machine read a folder. This needs desktop app version 18.57950 or later.

To use all of your computer's cores and memory, use its GPU, or read large files from your folders, connect your Apple silicon Mac or Linux computer with [remote control](#connect-with-remote-control), and on Linux, answer yes when setup asks about an NVIDIA GPU. Code then runs in a sandbox instead of a virtual machine. The sandbox helps keep your computer and data safe by limiting which files and sites the code can reach.

On Windows, [connect to WSL over SSH](#connect-to-wsl-on-windows) for large files and jobs. For GPUs, connect a separate Linux machine.

## On a server, lab machine, or cluster

Choose how to connect your machine:

* **Remote control (recommended)**: [run one command on the machine](#connect-with-remote-control) to connect it over HTTPS. Code runs in a [sandbox](#turn-off-the-sandbox) that limits which files and sites it can reach.
* **SSH**: [connect from the Claude desktop app](#connect-over-ssh) if a firewall blocks remote control or you already use SSH. Claude runs shell commands as you, without a sandbox, and your computer needs to stay awake with the app open while Claude works.

### Connect with remote control

1. Go to [claude.ai/science](https://claude.ai/science), select **Add compute** under **Remote compute**, and copy the command.
2. Run the command in a terminal on the machine you're connecting. Sign in with the same Claude account and organization, and answer yes to the questions.
3. Back in the **Add compute** window, pick the machine and select **Start new chat**.
4. Name the folder with your data when you ask for an analysis: "Plot the counts in /data/liver-rnaseq." Claude reads your data folders without changing them, and saves results in `~/claude-science-work` on that machine.

On a Slurm cluster, ask Claude to submit a Slurm job for large jobs or GPUs. To use several nodes or your own Slurm scripts, allow Claude to submit the job as you, outside the [sandbox](#turn-off-the-sandbox).

To keep a Linux machine connected after you close the terminal, answer yes when setup asks to keep it running. If you connect a Mac, leave the terminal open to stay connected.

In a new chat, Claude asks to use the machine you used last. Select **Allow**, or connect a different one from **Add compute**. If the machine doesn't connect, see [Troubleshooting](https://claude.com/docs/claude-science-in-claude/troubleshooting.md#when-your-server-lab-machine-or-cluster-doesn%E2%80%99t-connect). To see your machines, or get the steps to disconnect one from all chats, go to [**Settings > Capabilities**](https://claude.ai/settings/capabilities).

### Connect over SSH

You can connect to Linux machines and Apple silicon Macs over SSH.

> [!WARNING]
>
> Over SSH, Claude can run shell commands as you, with no sandbox. It can do anything you can on that machine, including changing and deleting files. In **Auto** mode, Claude doesn't ask before each command, but an automated safety check reviews it first.

1. In the [Claude desktop app](https://claude.com/download), go to **Science** in the sidebar, select **Add compute** under **Remote compute**, then select **Connect over SSH instead**. This needs version 18.57950 or later.
2. Pick your machine, or select **Add SSH connection** to add it.
3. Select **Connect** (or **Start new chat**, then send the message). When Claude asks, select **Allow**. Claude can then use the machine in your other chats in the app too.
4. To run Claude Science code on the machine, also turn on [**Let Claude Science run code on this computer**](#on-your-own-computer). The code still runs on the machine you connected.

Keep your computer awake and the app open while Claude works. For GPU work, ask Claude to run it as a plain SSH command. Exporting an analysis isn't available for work done over SSH.

### Connect to WSL on Windows

To use Ubuntu in Windows Subsystem for Linux (WSL 2) on your own PC, connect to it over SSH. Shell commands run with no sandbox, and can change your Windows files too.

1. In the Ubuntu terminal, run `sudo apt install openssh-server bubblewrap`, then `sudo service ssh start`.
2. Run `hostname -I` there to get Ubuntu's address.
3. Follow the steps to [connect over SSH](#connect-over-ssh). For the SSH host, enter your Ubuntu username and that address as `username@address`. Select **Trust and connect**, then enter your Ubuntu password.

Keep the Ubuntu window open or minimized while Claude works. After a restart, open Ubuntu again. If Claude can't connect, run `hostname -I` there to check the address.

### Turn off the sandbox

On a machine you connect with the **Add compute** command, code runs in a sandbox. This helps keep your machine and data safe by limiting which files and sites the code can reach. When code needs to edit your files directly or reach more than the sandbox allows, you can turn the sandbox off. On Team and Enterprise plans, [an Owner needs to allow this](#team-and-enterprise-plans) first.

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

If you're an Owner, turn these on in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science):

* Your own computer: **Members' computers** (on by default for Team)
* Server, lab machine, or cluster: **Remote compute** (not available to every organization yet)

[Over SSH](#connect-over-ssh), Claude Science code needs **Members' computers** on. Members can run shell commands over SSH even with both settings above off. To block SSH, turn off **SSH** on the same page. This needs desktop app version 18.57950.2 or later. To allow only some hosts, [restrict which hosts members can connect to](https://code.claude.com/docs/en/desktop#restrict-which-ssh-hosts-users-can-connect-to).

If your Enterprise organization uses [custom roles](https://claude.ai/admin-settings/roles), also turn on these permissions for the roles that need them:

* Your own computer: **Local code execution**
* Server, lab machine, or cluster: **Claude Code**, **Claude Code cloud sessions**, **Claude Code remote control**, and **Computer access**

To let members [turn off the sandbox](#turn-off-the-sandbox), an Owner adds `"remoteTools": { "allowWithoutSandbox": true }` in [**Organization settings > Claude Code > Managed settings**](https://claude.ai/admin-settings/claude-code). Settings saved there [replace most Claude Code settings you deploy to devices](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources), so copy those in too.
