# How can I create and manage projects?

Projects are available to all users, including those with free Claude accounts. Free users can create a maximum of five projects.

This article describes classic projects. On Team and Enterprise plans where an owner turned on the new version of projects (beta), you can create either kind. Learn more about **[the new version of projects](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e)**.

## How to create a project

1. Hover over the left side of your account and click “Projects,” or navigate directly to this section: **[claude.ai/projects](https://claude.ai/projects)**.

2. Click "+ New Project" in the upper right corner.

3. Give your project a name and description (note that Claude will not have access to these details). If you see **Project coordinator**, turn it off to create a classic project.

4. If you are on a Team or Enterprise plan, choose the visibility settings:

  - **Keep it private:** Only you and members you invite can view or use this project.

  - **Share with your broader organization:** Everyone in your organization can view and use this project (where enabled by administrators).

5. If you're on an Enterprise plan and your organization requires project tags, set a value for each required tag. See **[Track spend by cost code with project tags](https://support.claude.com/en/articles/18251257-track-spend-by-project-with-tags)**. Tag names and values are visible to all users in your organization, so keep sensitive information out of them.

Once your project is set up, you can initiate chats with Claude within the project. Claude Duet can also work with your projects, and you can choose which ones it sees. It can't message classic projects. Learn more about **[using Claude Duet with your projects](https://support.claude.com/en/articles/17631495#h_b19d961867)**.

## Add content to project knowledge

You'll find the project knowledge base on the right side of your project's main page. Anything you upload to this space will be used across all of your chats within that project.

### Add content to your project knowledge base

1. Click on the "+" button to add content to the project.

2. Upload relevant documents, text files, or code snippets.

3. Claude will process this information and use it as context in your chats within the project.

4. If you are using a paid Claude plan, when your project knowledge approaches the context window limit, **[Claude will automatically enable RAG mode to expand your project's capacity](https://support.anthropic.com/en/articles/11473015-retrieval-augmented-generation-rag-for-projects)**.

### Add project instructions to your project knowledge base

1. Click on "Set project instructions."

2. Add instructions for how you'd like Claude to behave and respond and click "Save instructions."

3. Claude will use these instructions for all the chats within the project.

**Note:** Context is not shared across chats within a project unless the information is added into the project knowledge base.

---

## Share projects

If you're on a Team or Enterprise plan, you can share projects with other users in your organization, unless your admin has turned off project sharing. See **[If you can't share projects](https://support.claude.com/en/articles/9519189-manage-project-visibility-and-sharing#h_d5a68ef397)** for what to expect. The new version of projects (beta) can't be shared.

### To share a project

1. Open the project you want to share.

2. Click the "Share project" button to the right of the project name.

3. Add individual members using their name or email address, or copy and paste a list of email addresses for bulk sharing.

4. Select the appropriate permission level for each member:

  - **Can view:** Members can see project contents, knowledge, and instructions, and chat within the project, but cannot edit it.

  - **Can edit:** Members can modify project instructions and knowledge, update member settings, add project tags on Enterprise plans, and actively contribute to the project.

5. Click "Share" to send invitations.

### Manage shared project access

- **To change permissions:** Open the sharing menu and select a new role for the member.

- **To view who has access:** The sharing menu shows all current members and their permission levels.

- **To remove access:** The project creator can click on the member's current role and select "Remove access."

### Find shared projects

Your **[Projects page](https://claude.ai/projects)** has three tabs: "Your projects," "Organization," and "Shared with you." "Your projects" lists the projects you created, and "Organization" lists projects that other members have shared with your organization. If you can't find a project, check all three tabs.

---

## Pin projects for quick access

Pinning a project allows for quick access from your projects and chats list, visible when hovering over the left side of your account. You can pin a project from two different areas:

### From the “Projects” page

1. Locate the project on the “Projects” page.

2. Click on the three dots ("..." button) on the upper right corner of the project.

3. Select "Pin" from the menu that appears.

### From the project

1. Open the relevant project.

2. Click on the pin icon in the upper right corner.

3. The project will now appear in your pinned items in the left side panel of your account.

---

## How to move chats into projects

You can move a standalone chat into a project by clicking on the three-dot menu "···" next to the chat name, then "Add to project."

Browse or search for the correct project in the **Move chat** modal that appears, then click on it to move the chat.

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/1784190951/34dc256ccd4c0cf74976f31062e6/55365cf2-059d-41b2-ac95-4b00c4389a76)

You can also remove chats from projects, or move them between projects, using the same dropdown menu within the chat:

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/1784185682/8625eac15b9fa452f148a6c47250/c53a1bc4-a991-4684-a789-5447ed789d35)

---

## Manage Claude’s memory in projects

Memory is on by default for Free, Pro, Max, and Ultra plans on the web, Claude Desktop, and Claude Mobile. On Team and Enterprise plans, owners control whether memory is available.

Each project has its own memory. While working in a project, Claude uses the project's memory alongside your memory from chats outside of projects, but not memory from other projects. New memory is saved to the project, and if you have memory turned on, Claude can reference it in chats outside of projects too. To keep a project's memory separate, turn off "Use account memory" under **Memory** on the project's page.

You can turn memory off for a single chat, inside or outside a project, by turning off "Memory" in the "+" menu before you send your first message. A project chat started this way doesn't use or add to the project's memory.

Refer to our article on chat search and memory for more information: **[What is Claude’s memory?](https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context#h_82126ebcc9)**

---

## How to archive projects

Archiving is a way to organize your projects and declutter your project list. It's particularly useful for completed projects or those you're not actively working on but may need to reference in the future.

**Important:** Archiving a project doesn't reset its sharing permissions or remove members. All members, permission levels, and project knowledge are preserved, and everything is restored exactly as it was when you unarchive the project. To revoke someone's access, remove them in the project's sharing settings.

Here's what you need to know about archiving:

- Archived projects will appear at the bottom of your main projects list.

- You can still access conversations from archived projects.

- There is no way to delete archived projects at this time (you must unarchive it first).

### To archive a project, follow these steps

1. Navigate to the project you want to archive.

2. Click on the three dots ("..." button) in the upper right corner.

3. Confirm that you want to archive the project.

### How to access archived projects

You can access an archived project in the archived projects tab on the **[Projects page](https://claude.ai/projects)**.

## How to unarchive a project

There are two ways to make archived project active again:

### From the archived projects tab

1. Locate the archived project.

2. Click on the three dots ("..." button) in the upper right corner.

3. Select "Unarchive" from the menu that appears.

### From the project

1. Navigate to the archived project.

2. Click on the three dots ("..." button) in the upper right corner.

3. Confirm that you want to unarchive the project.

---

## Delete projects

**Important:** Deleting a project is permanent. You can't restore a deleted project or its chats, files, and instructions. If you might need the project again, **[archive it instead](#h_b7ab8bdcf4)**. It's not possible to delete archived projects. To see the option to delete an archived project, you must unarchive it first. If you upgraded a project, keep the original. If you delete it, its chats are permanently deleted and disappear from the new project too.

### From the “Projects” page

1. Locate the project on the **[Projects page](https://claude.ai/projects)**.

2. Click on the three dots ("..." button) on the upper right corner of the project.

3. Select "Delete" from the menu that appears.

4. Confirm deletion in the pop-up by clicking "Yes, delete."

### From the project

1. Navigate to the project

2. Click on the three dots ("..." button) next to the pin.

3. Select "Delete."

4. Confirm deletion in the pop-up by clicking "Yes, delete."