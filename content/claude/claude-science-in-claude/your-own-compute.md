> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Your own compute in Claude Science in Claude

> Run Claude Science code on your own computer, or on a server, lab machine, or cluster that you connect.

Claude can run code in three places:

| | Anthropic's cloud (default) | Your own computer | Server, lab machine, or cluster |
| - | - | - | - |
| **Best for** | Most work | Keeping data loaded longer | Large jobs |
| **What you need** | Nothing to set up | Apple silicon Mac, or Windows PC with an Intel or AMD processor | Linux machine or Apple silicon Mac |
| **Files Claude can use** | Files you attach to the chat | Files you attach to the chat | Files you attach to the chat, and files in folders you name |
| **GPUs** | No | Only on a Mac you connect as a lab machine | NVIDIA and Apple silicon GPUs |

## On your own computer

In the [Claude desktop app](https://claude.com/download), go to **Settings > Capabilities** and turn on **Let Claude Science run code on this computer**. If you don't see it, update the app. If it still isn't there, ask for an analysis in a Claude Science chat, then pick your computer from the menu at the top that shows **Cloud computer** or your computer's name.

To help protect your computer, code runs in a virtual machine, separate from your other files and software. It can use up to 4 processor cores and 8 GB of memory. If you need more, connect [a server, lab machine, or cluster](#on-a-server-lab-machine-or-cluster), or tell us what you need at [claude-science-feedback@anthropic.com](mailto:claude-science-feedback@anthropic.com).

To use your computer's GPU, connect it the same way as a [server or lab machine](#on-a-server-lab-machine-or-cluster). This works on Apple silicon Macs and on Linux computers with NVIDIA GPUs, but not yet on Windows. Code then runs in a sandbox instead of a virtual machine. The sandbox helps keep your computer and data safe by limiting which files and sites the code can reach.

## On a server, lab machine, or cluster

1. Send a message in a [Claude Science chat](https://claude.ai/science), then select the computer icon at the top (**Compute**), then **Add compute**. Copy the command there.
2. Run the command in a terminal on the machine you're connecting (on a cluster, the login node). Sign in with the same Claude account and organization, and answer yes to the questions.
3. Back in the **Add compute** window, pick the machine and select **Connect**. When Claude asks in the chat, select **Allow**.
4. Tell Claude where your data is, such as "Plot the counts in /data/liver-rnaseq."

On a Slurm cluster, ask Claude to submit a Slurm job for large jobs or GPUs. If you allow it in the chat, Claude can also run your own Slurm scripts as you, outside the [sandbox](#turn-off-the-sandbox).

If you connect a Mac, leave the terminal open to stay connected. R isn't available on a Mac connected this way yet.

In a new chat, Claude asks to use the machine you used last. Select **Allow**, or connect a different one from **Add compute**. If the machine doesn't connect, see [Troubleshooting](https://claude.com/docs/claude-science-in-claude/troubleshooting.md#when-your-server-lab-machine-or-cluster-doesn%E2%80%99t-connect). To see your machines, or get the steps to disconnect one from all chats, go to [**Settings > Capabilities**](https://claude.ai/settings/capabilities).

### Turn off the sandbox

On a machine you connect with the **Add compute** command, code runs in a sandbox. This helps keep your machine and data safe by limiting which files and sites the code can reach. You can turn the sandbox off if code needs more access, such as to edit your files directly. On Team and Enterprise plans, [an Owner needs to allow this](#team-and-enterprise-plans) first.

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

An Owner turns these on in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science):

* Your own computer: **Members' computers** (on by default for Team)
* Server, lab machine, or cluster: **Remote compute** (not available to every organization yet)

If your Enterprise organization uses [custom roles](https://claude.ai/admin-settings/roles), also turn on these permissions for the roles that need them:

* Your own computer: **Local code execution**
* Server, lab machine, or cluster: **Claude Code**, **Claude Code cloud sessions**, **Claude Code remote control**, and **Computer access**

To let members [turn off the sandbox](#turn-off-the-sandbox), an Owner adds `"remoteTools": { "allowWithoutSandbox": true }` in [**Organization settings > Claude Code > Managed settings**](https://claude.ai/admin-settings/claude-code). Settings saved there [replace most Claude Code settings you deploy to devices](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources), so copy those in too.
