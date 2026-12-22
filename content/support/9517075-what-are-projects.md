# What are projects?

**Note:** A new version of projects is now available in beta, rolling out in stages. We've started moving existing projects for some Pro, Max, and Ultra users to the new version. See **[The new version of projects (beta)](#h_e9fb2a161e)** below.

Projects allow you to create self-contained workspaces with their own chat histories and knowledge bases. Within each project, you can upload documents, provide context, and have focused chats with Claude. Claude Duet can also work with your projects, and you can choose which ones it sees. It can't message classic projects. Learn more about **[using Claude Duet with your projects](https://support.claude.com/en/articles/17631495#h_b19d961867)**.

Projects are available to all users, including those with free Claude accounts. Free users can create a maximum of five projects.

## The new version of projects (beta)

We're rolling out a new version of projects in stages. In the new version, a project is one conversation: you say what you need as it comes to you, and Claude breaks the work into parallel threads that run in the cloud. Claude tells you what's done and what's waiting on you, and if you close your laptop, the threads keep going. Every thread starts with the project's instructions, cloud threads also start with its files, repositories, and memory, and Context collects the files you add and the files Claude produces.

### Who has it

The new version of projects is rolling out in beta on Pro, Max, and Ultra plans in chat, Cowork, and Claude Code. If you don't have access yet, you can **[join the waitlist](https://claude.com/form/projects)**.

The new version is also in beta on Team and Enterprise plans, where owners control whether it's on. If you have it, you'll see a **Project coordinator** switch if you click "New project" in chat or Cowork. Learn more about **[turning on the new version of projects for your organization](https://support.claude.com/en/articles/18672918)**.

### Your existing projects

We’ve started moving existing projects for some Pro, Max, and Ultra users to the new version. Nothing is lost or deleted in the move. Everything in your project comes with it: your instructions, files, full chat history, and scheduled tasks. You’ll pick up right where you left off. If you've used an existing project within the last 30 days, we’ll email you before we move your projects. Other existing projects in chat and Cowork stay on the current version for now, and we’ll move them as the rollout expands.

On Team and Enterprise plans, existing projects stay on the current version unless their creator upgrades them.

**Warning:** Keep the original project, even if you only plan to use the new one. If you delete the original, its chats are permanently deleted and disappear from the new project too.

### Usage

Projects draw from your plan's usage like any other use of Claude, and running several threads at once uses it faster.
​

For more on the new version, see **[Projects](https://code.claude.com/docs/en/claude-projects)** in the Claude Code docs. The rest of this article describes the classic version of projects.

---

## Project knowledge

A key benefit of projects is the ability to provide context for your chats with Claude. You can upload relevant documents, text, code, or other files to a project's knowledge base, which Claude will use to better understand the context and background for your individual chats within that project.

In addition, you can define project instructions for each project to further tailor Claude's responses. For example, instructing Claude to use a more formal tone or answer questions from the perspective of a specific role or industry.

## Enhanced project knowledge with RAG

Enhanced project knowledge with RAG is only available to users with paid Claude plans (Pro, Max, Ultra, Team, or Enterprise).

When using a paid plan, your projects automatically scale to handle large amounts of content through Retrieval Augmented Generation (RAG). When your project knowledge approaches context limits, Claude seamlessly enables RAG mode to expand capacity by up to 10x while maintaining response quality.

For more information on leveraging expanded project knowledge capacity, see **[Retrieval augmented generation (RAG) for projects](https://support.claude.com/en/articles/11473015-retrieval-augmented-generation-rag-for-projects)**.

## Collaboration and sharing (Team and Enterprise plans only)

For users on Team and Enterprise plans, classic projects can be shared with other members of your organization, enabling powerful collaboration and knowledge sharing capabilities. Projects on the new version (beta) can't be shared with other members. The sharing system in classic projects includes:

**Permission levels:**

- **Can view:** Members can see project contents, knowledge, and instructions, and chat within the project, but cannot edit it.

- **Can edit:** Members can modify project instructions and knowledge, add/remove members, update member settings, and actively contribute to the project.

- **Project creators can:**

  - Share to specific members instead of making a project fully private or public to the entire organization.

  - Make a previously-created private project visible to the whole organization.

**Sharing options:**

- **Individual sharing:** Share projects with specific team members by email.

- **Bulk sharing:** Add multiple users at once using email lists.

- **Organization-wide sharing:** Make projects available to everyone in your organization either when creating the project or afterward.

  - **Note:** If an Owner or Primary Owner disables public projects, organization-wide sharing will be disabled both when creating the project and afterward.

- **Admin controls:** Owners can turn off project sharing for your organization, or on Enterprise plans for specific roles. Turning off **Share projects** also turns off **Public projects**. When sharing is off, users can't share projects with new users or groups, and people and groups already added keep their access. Turning off **Public projects** for the organization makes existing public projects private, so people who had access only because a project was public lose it. Those projects stay private if sharing is turned back on.

**Collaboration features:**

- **Shared with me tab:** Easily find projects that others have shared with you.

- **Email notifications:** Get notified when someone shares a project with you.

- **Access management:** Project creators can modify permissions or remove access as needed.

Multiple members can contribute documents, create chats, and work together within the same project environment, making projects ideal for team collaboration.

For more information on getting started with projects, see **[How can I create and manage projects?](https://support.claude.com/en/articles/9519177-how-can-i-create-and-manage-projects)**

For more information on private projects and visibility settings on Team and Enterprise plans, see **[Project visibility and sharing](https://support.claude.com/en/articles/9519189-project-visibility-and-sharing)**.