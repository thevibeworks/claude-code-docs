# Share and unshare chats

Learn how to create shareable links to your chats with Claude. While chats are always private by default, you can easily create snapshots of your conversations to share via direct link. This guide walks you through the process of sharing and unsharing chats.

**Note:** Sharing a Claude Code cloud session works differently: people with the link also see messages added later and tool output, until you stop sharing. See **[Share a cloud or Remote Control session](https://code.claude.com/docs/en/share-sessions)**.

## Share chats

To share a chat:

1. Click "Share" in the upper right corner of your chat. If you don't see it, click the three-dot menu "···" next to the chat's title and select "Share session" or "Share chat."

2. Click the "Copy link" button in the pop out to copy a shareable link.

If you share a chat with a public link, anyone with the link can view the chat snapshot. To invite only certain people by email, see **[Share a chat with specific people](https://support.claude.com/en/articles/16762496-share-a-chat-with-specific-people)**. The chat snapshot includes all messages that were sent before you shared the chat, including any artifacts. Messages you send afterward stay private unless you open the share dialog and click "Update shared chat."

For some newer chats, "Share" first makes a copy of the chat in your chat list, and you share the copy. The copy leaves out files, images, artifact content, most tool results, and sometimes long pasted text. It keeps most steps Claude took, with details such as commands, file names, file captions, and image prompts. Some chats can't be shared yet, even as a copy, or can only be shared on the web.

- **To include new messages on the web or Claude Desktop:** Click "Share" in the original chat again, click "Copy and open," then click "Update" in the copy's share dialog. If you changed the copy, this may make a new one, and the earlier link stays on.

- **To stop sharing:** Unshare each copy from the copy itself or from **[Settings > Privacy](https://claude.ai/settings/data-privacy-controls)**. Deleting the original chat turns off its copies' links. It also deletes the copies, unless you changed them (for example, by pinning, archiving, or rating them).

**Note:** Users on Team and Enterprise plans can't share chats publicly. By default, they can share only with other members of the same organization. An admin can also allow them to invite specific people outside it. Learn more in **[Share a chat with specific people](https://support.claude.com/en/articles/16762496-share-a-chat-with-specific-people#h_c3551baed0)** and **[Project visibility and sharing](https://support.claude.com/en/articles/9519189-project-visibility-and-sharing)**.

### Share chats with files or MCP integrations

When sharing chats that include uploaded files or MCP (Model Context Protocol) integrations, it's important to understand what information is included in the shared snapshot.

**Attached files:** If you share a chat that contains an attached file, the file itself isn't included in the shared snapshot and remains private, with one exception: on Team and Enterprise plans, members of your organization may be able to open the chat's files and continue the chat on their own. If they continue it, they keep a copy of its files.

**MCP tool calls:** When sharing chats that use MCP integrations, the raw data retrieved from MCP tool calls remains hidden in the shared snapshot. The underlying tool call data stays private. Copies of some newer chats can show details like connector names.

This keeps raw tool data out of the snapshot.

If Claude used your linked accounts in Personal Finance, the snapshot shows your messages and Claude’s responses, including any figures from your accounts. It can also show a chart or artifact that Claude made, figures included. Learn more in **[Use Personal Finance in Claude](https://support.claude.com/en/articles/18185620-use-personal-finance-with-claude)**.

## Unshare chats

To unshare a chat:

1. Click "Share" in the upper right corner of your chat. If you don't see it, click the three-dot menu "···" next to the chat's title and select "Share session" or "Share chat."

2. Click the visibility dropdown.

3. Change the chat from "Public" to "Private" to disable the direct link.

## Manage shared chats

You can review a log of shared chats by navigating to **[Settings > Privacy](https://claude.ai/settings/data-privacy-controls)**. Find the **Your data** section and click “Manage” next to **Shared chats**.

This will open a **Shared chats** modal listing the title, date shared, and link to each chat, allowing you to easily review and access all your previously-shared content. From here, you also have the option to click "Unshare" next to each listed chat to revoke access to the last snapshot you shared.

If you don’t have any shared chat snapshots, the **Shared chats** modal will show "No shared content found."