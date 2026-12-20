# Use Google Workspace connectors

Connect your Gmail, Google Calendar, and Google Drive to Claude so you can search and send emails, manage your calendar, work with documents, and save files, all without leaving the conversation.

Google Workspace connectors (Gmail, Google Calendar, and Google Drive) are available for all users on Claude and Claude Desktop.

Claude can edit Google Docs, Sheets, and Slides live in a pane beside the chat, on Claude on the web and Claude Desktop. You and Claude can edit the same file at the same time. See **[Current limitations](#h_cbd94d5da5)** for what isn't supported.

For Team and Enterprise plans, many new organizations start with these connectors enabled. If they aren't enabled, an Owner or Primary Owner must enable them at the organization level before individual users can authenticate. For setup instructions, read **[Use connectors to extend Claude's capabilities](https://support.claude.com/en/articles/11176164-use-connectors-to-extend-claude-s-capabilities#h_b6f69dbd72)**.

## What you can do

### Gmail

- **Search and read emails** using natural language queries

- **Draft emails** with proper formatting and context

- **Send, reply to, and forward emails** from Gmail. By default, outside Auto mode, Claude asks for your approval before each of these actions. On Team and Enterprise plans, owners decide whether members can allow these actions to run without asking each time.

- **Access email metadata**, including attachment metadata

- **Open email attachments** so Claude can read or work with the file, up to about 12 MB each. In chat, this requires code execution and file creation to be on.

- **Manage email organization** with labels and threads

- **List saved drafts** in your Gmail account

### Google Calendar

- **View events and calendars**, including shared calendars you have access to

- **Create, update, and delete events** with full customization

- **Find mutual availability** across attendees

- **Manage attendee lists** and respond to invitations (accept, decline, or tentative)

- **Set up recurring meetings**

### Google Drive

- **Search and retrieve Google Docs** from your Drive.

- **Share, move, and trash files** in Google Drive. Claude can change only files it created. Sharing, moving, or trashing any other file fails, including files of your own, so make those changes in Google Drive. By default, outside Auto mode, Claude asks for your approval before each of these actions. On Team and Enterprise plans, owners decide whether members can allow these actions to run without asking each time.

- **Look up file metadata** and preview directly without searching first.

- **Read** Sheets, Slides, PDFs, images, and MS Office files.

- **Upload any file type**, with optional auto-convert to Google formats.

- **Create folders**.

- **Add Google Docs directly to chats and projects** by pasting URLs or selecting from recent documents.

- **View file permissions** and **list recent changes** to your Drive.

- **Save Claude-generated files** directly to your Drive (requires **[code execution and file creation](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude#h_1c99382190)** to be enabled).

**Note:** When Claude reads a Google Drive file, it extracts text content only. Images embedded in documents are not processed.

### Google Docs, Sheets, and Slides

- **Edit files live in a pane beside the chat.** You and Claude can work in the same file at the same time.

- **Create new Google Docs, Sheets, and Slides files.**

- **Read and work with comments and suggestions** in Google Docs.

These are separate connectors from Google Drive. Google Drive still handles searching, uploading, and sharing files.

---

## How to use the connectors

Ask Claude a question that requires access to your Gmail, Calendar, or Drive. Claude automatically detects which tools it needs and uses them to respond. By default, outside Auto mode, each action Claude takes on your behalf requires your explicit approval. In **[Auto mode](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_c274f6c9b5)**, these actions can run without asking you, unless an automated check flags them as risky or your organization requires approval. The check can miss risky actions. To approve them yourself, use Manual or set the tool's permission to **["Always ask"](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_c274f6c9b5)** if that option is available. On Team and Enterprise plans, owners decide whether members can allow certain actions to run without asking each time.

Claude's response includes citations indicating which emails, calendar events, or documents were used as sources, with links to the originals when available. You can ask follow-up questions to dig deeper into any source.

### Add Google Drive files to chats

1. Click the plus sign in the chat interface.

2. Select "Add from Google Drive."

3. Search through your recently accessed documents or paste the document's URL.

4. When you send your message, Claude accesses and processes the document to inform its response.

You can add multiple files to a single chat to give Claude comprehensive context. The files must fit within the conversation's context window.

### Add Google Drive files to projects

The Google Drive connector is only available when adding to **Files** in private projects. This option will be disabled for shared projects.

1. Open your project and find the **Files** section.

2. Click the "+" button to add files.

3. Select "Drive."

4. Search through your recently accessed documents or paste the document's URL.

5. Your document is added to your project knowledge for Claude to access when chatting in that project.

Google Docs added to projects sync from Google Drive. In large projects, changes can take a few hours to show.

### Edit Google Docs, Sheets, and Slides live

1. Turn on the Docs, Sheets, and Slides connectors. Click the plus sign in the chat, hover over "Connectors," and toggle them on. If the connector isn't turned on when you ask Claude to edit a Google file, Claude prompts you to connect it, then continues with your request.

2. Paste a Google Docs, Sheets, or Slides link into the chat, or ask Claude to create one by name (for example, "make a Google Slides deck from these notes"). Asking for a generic "doc" or "deck" without naming Google creates a local file instead.

3. The file opens in a pane next to the conversation, and you can keep working in it while Claude edits.

  1. The pane works on Claude on the web in Chrome, and on Claude Desktop when the **[built-in browser](https://support.claude.com/en/articles/16607400)** is turned on. If the pane isn't available, select “Open in Google” on the file card to open the file in your regular browser.

4. Use the pane header to copy the file's Google link or open it directly in Google.

Claude can only open and change files your Google account has access to. Your existing Google sharing permissions apply.

Each file Claude creates or edits shows as a card in the chat. Select the card to open the file in the pane, or select “Open in Google” to open it in Google. In the pane, you can copy the file's Google link or use the share dialog.

Sign in to Google in the pane: The pane needs a Google session to show your file. On Claude on the web, it uses the Google account already signed in to your browser. On Claude Desktop, Claude asks you to sign in to Google in the pane. If the account in the pane is different from the one you connected to Claude, Claude tells you and offers to switch.

### Manage individual connectors

Live editing uses separate Google Docs, Google Sheets, and Google Slides connectors alongside Gmail, Google Calendar, and Google Drive. You can enable or disable specific connectors from below the chat interface:

1. Click the plus sign in the chat interface.

2. Hover over "Connectors."

3. Toggle individual connectors on or off.

---

## Privacy and data handling

- You must authenticate directly with your Google account before using these connectors.

- On Team and Enterprise plans, these connectors may already be enabled for your organization. To check, navigate to **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**. If they aren't enabled, an Owner or Primary Owner must enable them at the account level before individual users can authenticate.

- Claude can only access the Gmail, Calendar, and Drive data for the Google account you've connected.

- Claude accesses your data when you ask a question or request an action requiring this information, and retrieves the minimum information needed. Claude Duet also checks your connected apps every few hours and for its morning brief.

- Claude mirrors your existing permissions—you cannot access information you don't already have access to in Google Workspace.

- Data retrieved while using connectors is stored on Anthropic servers, protected by Anthropic's security infrastructure (see our **[Trust Center](https://trust.anthropic.com/controls#organizational-security)** for details). This data is retained with its associated chat, so you can delete any retrieved data by deleting the chat. In Claude Duet, information Claude already read can also stay in your tasks and memory.

- We do not train our models on your Gmail, Drive, or Calendar connector data, ensuring your private information remains private.

  - **Note**: If you are using our consumer products (e.g. Claude Free, Pro, Max, Ultra, and when using Claude Code with those accounts) and you have chosen to allow us to use your chats and coding sessions for model training, then any content you copy/paste from your Gmail, Drive, Calendar, or Claude's responses which include specific information from these connectors may be used to improve our models. For more information, refer to **[Is my data used for model training?](https://privacy.claude.com/en/articles/10023580-is-my-data-used-for-model-training)**

- Data is encrypted at rest and in transit.

- Claude Meetings (beta) also uses your Google Calendar connection, and works differently from the above. See **[Use Claude Meetings](https://support.claude.com/en/articles/18325154-use-claude-meetings)**.

### A note on Gmail permissions

During authentication, Google's OAuth screen mentions email sending permissions. Claude can send, reply to, and forward emails, but outside Auto mode only does so with your explicit approval by default. On Team and Enterprise plans, owners decide whether members can allow these actions to run without asking each time.

---

## Current limitations

- Claude can't add charts to Google Slides, and Slides edits may not appear live in the pane.

- Live editing in the pane works on Claude on the web in Chrome and on Claude Desktop with the built-in browser turned on. In other cases, use “Open in Google” on the file card.

- Claude can't open a Gmail attachment over about 12 MB. Opening attachments isn't available in every organization, or when an organization sets reading email to need approval or blocks it.

- Some advanced Gmail filters may not be supported.

- Complex queries may require multiple API calls.

- Rate limits apply per Google's API quotas.

- Performance may vary for large mailboxes.

---

## Troubleshooting

### Reconnecting your Google account

If you see the error "*Please try again. You may need to reconnect with your Google Drive account,"* follow these steps:

1. Go to **[your connectors](https://claude.ai/customize/connectors/yours)**.

2. Find your Google connector and click on it to view the details.

3. Click the "Disconnect" button.

4. Click "Disconnect" in the confirmation message.

5. The next time you use a Google Workspace feature in your chat, you'll be redirected to Google to re-authenticate.

If you're still having trouble, disconnect from your Google account settings at[**myaccount.google.com/connections**](https://myaccount.google.com/connections). Search for the Claude connection, click into the settings, and choose “Delete all connections.” Don’t remove the separate entry you use to sign in to Claude with Google.

### Google Workspace admin configuration

If your organization uses Google Workspace and the connectors aren’t working (you may see *“Claude couldn’t finish connecting Google Drive. Try again.”*, an older *“Authorization with Google Drive failed”* message, *“Access blocked: your institution’s admin needs to review Claude for Google Drive,”* or `access_not_configured`), your Google Workspace admin may need to allow Claude as a trusted application:

1. Go to **[admin.google.com](https://admin.google.com)**

2. Navigate to **Security > Access and data control > API controls > Manage third-party app access**.

3. Click "Add app," then select "OAuth App Name."

4. Search for "Claude" and set it as "Trusted."

5. Wait approximately 15 minutes for Google's policy to propagate, then try connecting again.

Live editing for Docs, Sheets, and Slides uses the same Claude for Google Drive app. Admins approve it once, and no separate approval is needed for each file type.

---

## Frequently asked questions

### What happens if I update a Google Doc after adding it to a chat?

On the web, Claude keeps a copy from when you added the Google Doc, and that copy doesn't update. To use your latest changes, add the Google Doc again. If Google Drive is connected, you can also ask Claude to read the current version.

If you paste a link to a Google Doc that can't be copied, for example because it's too large, only the link is added to the chat.

### Can I add multiple files to a single chat?

Yes. You can add multiple Google Drive files to provide Claude with comprehensive context. The documents must fit within the conversation's context window.

### What happens if I lose access to a document?

You won't be able to view its contents in conversations where it was previously added. The document preview is removed, but the conversation history is maintained.

### Does Claude have access to images, comments, or suggestions in Google Docs?

Claude can see comments and suggestions in Google Docs, but it can't see images.

### How do I get Claude to create a Google file instead of a local file?

Ask for a Google doc, Google sheet, or Google Slides deck by name, or paste a link to an existing Google file. If you ask for a document without mentioning Google, Claude creates a file you can download instead.

### Can I edit the file while Claude is editing it?

Yes. You and Claude can work in the same file at the same time. Claude re-reads the current content before each change, but in a busy file, check the result.

### Why does Claude ask me to sign in to Google in the pane?

The connector lets Claude change your file, and the pane needs its own Google session to show it. Sign in with the same Google account you connected to Claude.

### Can Claude send emails on my behalf?

Yes. Claude can send, reply to, and forward emails from Gmail, and, outside Auto mode, asks for your approval by default before each of these actions. In **[Auto mode](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_c274f6c9b5)**, these actions can run without asking you, unless an automated check flags them as risky or your organization requires approval. The check can miss risky actions. To approve them yourself, use Manual or set the tool's permission to **["Always ask"](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_c274f6c9b5)** if that option is available. On Team and Enterprise plans, owners decide whether members can allow these actions to run without asking each time.

### Can I opt out of using these connectors?

On Team and Enterprise plans, Owners and Primary Owners can disable Google Workspace connectors for their organization in **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**. Individual users can also disable specific tools from the chat interface.

Browse all available connectors in the **[Connectors Directory](https://claude.ai/directory)**.