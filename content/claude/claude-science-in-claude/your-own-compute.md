> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Your own compute in Claude Science in Claude

> Run Claude Science code on your own computer, or on a server, lab machine, or cluster that you connect.

Claude can run code in three places:

| | Anthropic's cloud (default) | Your own computer | Server, lab machine, or cluster |
| - | - | - | - |
| **Best for** | Most work | Keeping data loaded longer | Large jobs |
| **What you need** | Nothing to set up | Apple silicon Mac, or Windows PC with an Intel or AMD processor | Linux machine |
| **Files Claude can use** | Files you attach to the chat | Files you attach to the chat | Files you attach to the chat, and files in folders you name |
| **GPUs** | No | No | NVIDIA GPUs |

## On your own computer

In the [Claude desktop app](https://claude.com/download), go to **Settings > Capabilities** and turn on **Let Claude Science run code on this computer**. If you don't see it, update the app.

To help protect your computer, code runs in a virtual machine, separate from your other files and software. It can use up to 4 processor cores and 8 GB of memory. If you need more, connect [a server, lab machine, or cluster](#on-a-server-lab-machine-or-cluster), or tell us what you need at [claude-science-feedback@anthropic.com](mailto:claude-science-feedback@anthropic.com).

## On a server, lab machine, or cluster

1. Send a message in a [Claude Science chat](https://claude.ai/science), then select the computer icon at the top (**Compute**), then **Add compute**. Copy the command there.
2. Run the command in a terminal on the machine you're connecting (on a cluster, the login node). Sign in with the same Claude account, and answer yes to the questions.
3. Back in the **Add compute** window, pick the machine and select **Connect**. When Claude asks in the chat, select **Allow**.
4. Tell Claude where your data is, such as "Plot the counts in /data/liver-rnaseq."

On a Slurm cluster, ask Claude to submit a Slurm job for large jobs or GPUs.

In a new chat, Claude asks to use the machine you used last. Select **Allow**, or connect a different one from **Add compute**. If the machine doesn't connect, see [Troubleshooting](https://claude.com/docs/claude-science-in-claude/troubleshooting.md#when-your-server-lab-machine-or-cluster-doesn%E2%80%99t-connect).

## Team and Enterprise plans

An Owner turns these on in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science):

* Your own computer: **Local code execution for Claude Science sessions** (on by default for Team)
* Server, lab machine, or cluster: **Code execution on remote machines** (not available to every Enterprise organization yet)

If your Enterprise organization uses [custom roles](https://claude.ai/admin-settings/roles), also turn on these permissions for the roles that need them:

* Your own computer: **Local code execution**
* Server, lab machine, or cluster: **Claude Code**, **Claude Code cloud sessions**, **Claude Code remote control**, and **Computer access**
