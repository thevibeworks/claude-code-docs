> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Your own compute in Claude Science in Claude

> Run Claude Science code on your own computer, or on a server, lab machine, or cluster that you connect.

Claude runs code in Anthropic's cloud by default. You can also use your own computer (Pro, Max, and Ultra), or a Linux server, lab machine, or cluster (Pro, Max, Ultra, and Team).

## On your own computer

In the [Claude desktop app](https://claude.com/download), go to **Settings > Capabilities** and turn on **Let Claude Science run code on this computer**. It needs an Apple silicon Mac or a 64-bit, non-Arm Windows PC. There, Claude can use only the files you attach to the chat, and can't use your computer's GPU.

## On a server, lab machine, or cluster

1. Send a message in a chat, then select the computer icon at the top (**Compute**), then **Add compute**. The first time, select **Copy set-up** there, and paste what it copies into a terminal on the computer you're connecting (on a cluster, the login node).
2. Run `claude remote-control --only-plugins claude-science` there and keep it running. Sign in with the same Claude account.
3. Back in the Add compute window, pick the computer in the list and select **Connect**. When Claude asks in the chat, select **Allow**.
4. Tell Claude which computer to use, such as "Run this on lab-01."

**Good to know**

* One chat at a time can use a computer. Select **Disconnect** to switch.
* Files don't automatically move between Anthropic's cloud and computers you connect (servers, lab machines, and clusters). To use a file on a connected computer, copy the file into that computer's `claude-science` folder.

## Team plans

An Owner turns on **Code execution on remote machines** in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science).
