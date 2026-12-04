# Turn on the new version of projects for your Team or Enterprise organization

This article explains how owners turn the new version of projects on or off for their organization, and what happens to existing projects.

Claude projects are in public beta on Team and Enterprise plans. Projects aren't available to some organizations, including those that have enabled HIPAA, use zero data retention (ZDR), including ZDR for Claude Code, use customer-managed encryption keys (CMEK), have some custom data retention settings, or use Claude through a third-party provider, such as Amazon Bedrock.

In a project, users say what needs to be done in one conversation, and Claude starts a thread for each piece, runs the threads in parallel, and reports back with what needs them.

Threads share the project's instructions, cloud threads also start with its memory, and Context keeps the files. Each new project is private to the user who creates it, and new projects aren't shared with other members.

On Enterprise plans, Owners, Primary Owners, and users whose custom role has Owner access can turn on the new version of projects.

On Team plans, Owners and Primary Owners can turn on the new version of projects. In eligible Team organizations, the new version starts turning on by default December 17, 2026, unless an Owner or Primary Owner keeps it off before then.

## Who can use it

Every Team seat works with Projects. On Enterprise plans, Premium seats, Standard seats, and usage-based seats other than Lite work.

For threads to run on a user’s own computer, Remote Control must be on in **Organization settings > Claude Code**. It's off by default on Team and Enterprise plans.

On Enterprise plans, users with custom roles need these capabilities: Projects (beta), Chat, Code execution and file creation, Chat and Cowork unified, Claude Code, and Claude Code cloud sessions.

## Before you start

Projects need Chat and Cowork unified in **Organization settings > Capabilities**, and Claude Code cloud sessions turned on. On Team plans, Chat and Cowork unified turns on by default on December 1, 2026 unless an admin chose “Keep disabled.”

Data exports don't include the new version of projects yet.

## Turn it on or keep it off

On Enterprise plans, Projects stays off during beta until an Owner, Primary Owner, or user whose custom role has Owner access turns it on. Admins and custom roles that can manage members can view the setting but can't change it.

When Projects is off, existing projects on the new version are read-only except for some early access users, and scheduled tasks in those projects stop.

To turn Projects on for your organization:

1. Navigate to **[Organization settings > Projects](http://claude.ai/admin-settings/projects)**.

2. Turn on **Project coordinator**.

Users then open Projects in the sidebar on the web, in Claude Desktop, or in Claude Mobile, and select “New project.”

On Team plans, Projects starts turning on by default December 17, 2026. To keep Projects off:

1. Navigate to **[Organization settings > Projects](http://claude.ai/admin-settings/projects)**.

2. Click "Keep disabled" before December 17, 2026.

## What happens to classic projects

Classic projects stay where they are, and both classic and new projects show in the same list. Users can still create classic projects by turning off Project coordinator in the New project dialog in chat or Cowork. It's on by default when Projects is on for your organization.

Upgrading is optional, one project at a time. When a user upgrades, the original is archived and can be restored, though work done in the new project doesn't move back.

Most projects can be upgraded by the user who created them, with some exceptions:

- Shared projects and some projects with scheduled tasks or local folders can't be upgraded.

- Organizations with custom data retention can't upgrade at launch.

- Upgrades can't be started in Claude Mobile.

These stay on the classic version, and Claude tells the user why they can't be upgraded. Tasks that ran in Claude Desktop stay on that computer after an upgrade.

## Usage

Spend limits and admin model settings apply to projects.

Use is billed by where the project was created (as Cowork from the Chat tab or as Claude Code from the Code tab), and prices don't change on either plan.