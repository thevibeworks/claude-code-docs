# Import and export your memory from Claude

Memory imports are available for Free, Pro, Max, Ultra, Team, and Enterprise plans on the web and Claude Desktop. They aren't currently available for Enterprise organizations that use the legacy memory experience.

You can transfer your memory between Claude and other AI providers. This lets you import memories from other AI providers into Claude, or export your Claude memory for backup or migration.

**Important:** We've introduced an improved experience for memory from chats. The new experience is available on all plans (Free, Pro, Max, Ultra, Team, and Enterprise). A small number of users on these plans still use the legacy experience.

- If you see **Settings > Memory**, or a **Generate memory from chats** setting in **Settings > Your Claude** in the updated Settings layout, you're using the new memory experience, and the main sections that follow apply to you.

- If you see **Memory** in **Settings > Capabilities**, or a **Generate memory from chat history** setting in the updated Settings layout, you're using the legacy memory experience and can skip to **Information for legacy memory users**.

## Import memory into Claude

You can bring your memory over from other AI providers using Claude's built-in import flow.

## Step 1: Export your memory from your current AI service

We recommend using the following prompt. It’s written specifically to help you get all of your context in one chat.

*I'm moving to another service and need to export my data. List every memory you have stored about me, as well as any context you've learned about me from past conversations. Output everything in a single code block so I can easily copy it. Format each entry as: [date saved, if available] - memory content. Make sure to cover all of the following — preserve my words verbatim where possible: Instructions I've given you about how to respond (tone, format, style, 'always do X', 'never do Y'). Personal details: name, location, job, family, interests. Projects, goals, and recurring topics. Tools, languages, and frameworks I use. Preferences and corrections I've made to your behavior. Any other stored context not covered above. Do not summarize, group, or omit any entries. After the code block, confirm whether that is the complete set or if any remain.*

You can customize this prompt to exclude any sensitive information before importing into Claude. If your current service supports generating files, you can also ask it to export your memory as a Markdown file so you can save a copy for your records.

## Step 2: Open the import flow in Claude

To start the import:

- Go to **Settings > Your Claude** (or **Settings > Memory** in the older Settings layout) and select "Import."

The import flow will display the prompt shown above, along with a text box where you can paste the results.

## Step 3: Paste your exported memory and import

Paste the exported text from your previous AI provider into the text box and click the "Add to memory" button to submit it. Claude will extract key information and store it as individual memory entries. You can review the entries in the memory panel.

Once the import is complete, you'll see your updated memory shortly after. Click the "See what Claude learned about you" button to start a new conversation using this prompt: "I updated my memory. What did you learn about me?"

Claude's memory is designed to focus on work-related topics to enhance its effectiveness as a collaborator. As a result, Claude may not retain imported personal details unrelated to work. If you want to add specific information into Claude's memory, go to **Settings > Your Claude** and select "Open" next to Claude's memory (or go to **Settings > Memory** in the older Settings layout), and add that information using the "Tell Claude what to change" box, or by asking Claude in chat.

**Important:** Memory imports are **experimental and still in active development,** and at this stage,  Claude may not always successfully incorporate imported memories.

## Export memory from Claude

To view your saved memory, go to **Settings > Your Claude** and select "Open" next to Claude's memory (or go to **Settings > Memory** in the older Settings layout). This doesn't include Claude Duet's working notes. To remove those, **[delete your Claude Duet data](https://support.claude.com/en/articles/17631495#h_74900eacac)**.

Alternatively, you can access memory directly in a chat with Claude by asking it, "Write out your memories of me verbatim, exactly as they appear in your memory." You can save this exported memory as a backup or bring it to another AI service by copying and pasting it into a local file on your computer.

To download your memory as a .zip of Markdown files, go to **Settings > Your Claude** on the web or Claude Desktop and select "Export" next to **Export memory**. This option doesn't appear if memory is off or data export is blocked. On Team and Enterprise plans, users see it only if **Allow members to export their own data** is on for their organization, and owners don't see it.

---

## Information for legacy memory users

**Important:** We've introduced an improved experience for memory from chats. If you see **Settings > Memory**, or a **Generate memory from chats** setting in **Settings > Your Claude** in the updated Settings layout, you're using the new memory experience and the sections above apply to you. The sections below only apply to people who have the legacy memory experience and see **Memory** in **Settings > Capabilities**, or a **Generate memory from chat history** setting in the updated Settings layout.

### Import memory into Claude

Memory imports aren't currently available for Enterprise plans on the legacy memory experience.

You can bring your memory over from other AI providers using Claude's built-in import flow.

**Step 1: Export your memory from your current AI service**

We recommend using the following prompt. It’s written specifically to help you get all of your context in one chat.

*I'm moving to another service and need to export my data. List every memory you have stored about me, as well as any context you've learned about me from past conversations. Output everything in a single code block so I can easily copy it. Format each entry as: [date saved, if available] - memory content. Make sure to cover all of the following — preserve my words verbatim where possible: Instructions I've given you about how to respond (tone, format, style, 'always do X', 'never do Y'). Personal details: name, location, job, family, interests. Projects, goals, and recurring topics. Tools, languages, and frameworks I use. Preferences and corrections I've made to your behavior. Any other stored context not covered above. Do not summarize, group, or omit any entries. After the code block, confirm whether that is the complete set or if any remain.*

You can customize this prompt to exclude any sensitive information before importing into Claude. If your current service supports generating files, you can also ask it to export your memory as a Markdown file so you can save a copy for your records.

**Step 2: Open the import flow in Claude**

There are two ways to start the import:

- Go to **Settings > Your Claude** (or **Settings > Capabilities** in the older Settings layout), find the **Memory** section, and select "Import."

- From the home screen, click “Get started” on the "Import memory to Claude" card.

The import flow will display the prompt shown above, along with a text box where you can paste the results.

**Step 3: Paste your exported memory and import**

Paste the exported text from your previous AI provider into the text box and click the “Add to memory” button to submit it. Claude will extract key information and store it as individual memory edits. You can review these edits by clicking “Manage edits.”

Once the import is complete, you'll see your updated memory within 24 hours. Click the “See what Claude learned about you” button to start a new conversation using this prompt: "I updated my memory. What did you learn about me?"

Claude's memory is designed to focus on work-related topics to enhance its effectiveness as a collaborator. As a result, Claude may not retain imported personal details unrelated to work. If you want to add specific information into Claude's memory, go to **Settings > Your Claude** and select "Open" or "Manage" next to Claude's memory (or, in the older Settings layout, go to **Settings > Capabilities** and click "View and manage memory"), and add that information as an edit.

**Important:** Memory imports are **experimental and still in active development,** and at this stage,  Claude may not always successfully incorporate imported memories.

### Export memory from Claude

To view your saved memory, go to **Settings > Your Claude** and select "Open" or "Manage" next to Claude's memory (or, in the older Settings layout, go to **Settings > Capabilities** and click "View and manage memory"). This doesn't include Claude Duet's working notes. To remove those, delete your Claude Duet data.

Alternatively, you can access memory directly in a chat with Claude by asking it, "Write out your memories of me verbatim, exactly as they appear in your memory." You can save this exported memory as a backup or bring it to another AI service by copying and pasting it into a local file on your computer.