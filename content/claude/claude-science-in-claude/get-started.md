> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Get started with Claude Science in Claude

> Add Claude Science in Claude to your account, attach a file, and run your first analysis in a chat.

Claude Science in Claude is a set of plugins that you use in a chat. On a Pro, Max, or Ultra plan, you choose whether to add them to your account. For who can use it, see [the overview](https://claude.com/docs/claude-science-in-claude/overview.md#who-can-use-claude-science-in-claude).

> [!NOTE]
>
> For the standalone Claude Science desktop app, see its [overview](https://claude.com/docs/claude-science/overview.md).

## Add Claude Science in Claude

On a Pro, Max, or Ultra plan, add the plugins at [claude.ai/science](https://claude.ai/science) on a computer. You can't add them on a phone or tablet.

On Team and Enterprise plans, an Owner turns on Claude Science in Claude first, in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science), once it's available for your organization. Then you add the plugins at [claude.ai/science](https://claude.ai/science), unless an Owner installed them for you.

**1. Open setup**

Open setup from claude.ai/science or a chat:

* **From claude.ai/science**: go to [claude.ai/science](https://claude.ai/science) and turn on Claude Science.
* **From a chat**: Claude may offer to set it up when your question suits it, or when you ask for it. If you selected **Not now** earlier, go to [claude.ai/science](https://claude.ai/science).

**2. Choose what to add**

Choose which sets of plugins to add:

* **Claude Science: Research and analysis**: the **Claude Science** plugin, which runs analyses. The other set needs it.
* **Claude Science: Life sciences**: plugins for fields such as genetics, proteins, and drug research. It also connects Claude to research databases and literature, such as Clinical Trials, PubMed, ChEMBL, and bioRxiv.

To see a set's plugins, go to [Connectors and skills](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md).

**3. Check the settings**

Setup usually turns on the settings that the plugins use, unless you turn them off. They apply to your whole account and can include these:

* **Create and edit files** (in some accounts, **Code execution and file creation**): lets Claude run code. Claude Science can't run analyses or skills in chats without it.
* **Allow plugin-listed web requests**: lets Claude look things up on the websites that the plugins list. Without it, the plugins are limited.
* **Use the internet while making files**: lets Claude install packages. Lookups on those websites need this one too.

**4. Start using the plugins**

Send a message in an open chat, or start a new chat. If lookups don't work yet, wait a few minutes and start a new chat.

After you add the plugins, you can also use Claude Science in chats on your phone. To add or manage plugins later, go to [claude.ai/science](https://claude.ai/science) on a computer.

## Run your first analysis

To run an analysis, you need the **Claude Science** plugin, which is in the **Claude Science: Research and analysis** set.

**1. Attach a file**

Start a new chat that isn't Incognito, and attach a data file, such as a CSV file. [Upload files to Claude](https://support.claude.com/en/articles/8241126) lists the file types.

**2. Ask your question**

Ask about your file, and name Claude Science in your message. This example asks Claude to compare two groups:

```text theme={null}
Use Claude Science. This file has measurements from two groups. Compare them,
make a figure, and tell me which test you used and why.
```

**3. Approve the code, if asked**

If Claude asks before it runs code, check the code and approve it.

**4. Get your files**

Claude runs the analysis and sends you its files in the chat, such as figures and tables. Open a figure or table, then click the part you want to ask Claude about or change.

Ask a follow-up in the same chat to change the figure or test something else. When a chat is idle, data loaded in memory may be cleared, and Claude can load it again.

## Next steps

* [Core concepts in Claude Science in Claude](https://claude.com/docs/claude-science-in-claude/core-concepts.md)
* [Connectors and skills](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md), which lists what each plugin covers
* [How Claude Science in Claude compares](https://claude.com/docs/claude-science-in-claude/whats-different-in-claude.md), if you used the Claude Science desktop app
