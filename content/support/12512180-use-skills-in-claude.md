# Use skills in Claude

Skills extend Claude's capabilities by giving it access to specialized knowledge and workflows. This guide shows you how to enable, discover, and use skills in Claude.

Skills are available for users on Free, Pro, Max, Ultra, Team, and Enterprise plans. This feature requires **[code execution to be enabled](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude#h_1c99382190)**. Skills are also available in Claude Code, and in beta for all API users using the code execution tool.

## Prerequisites

**For Enterprise plans:** Owners must check that both **Code execution and file creation** and **Skills** are enabled in **[Organization settings > Plugins & skills](https://claude.ai/admin-settings/skills)** in the “Policy” tab. Owners can also upload skills to provision them organization-wide—these skills automatically appear for all users. Once skills are enabled at the organization level, individual members can toggle on example skills, access provisioned skills, and upload their own personal skills from **[their skills list](https://claude.ai/customize/skills/yours)**.

**For Team plans:** This feature is enabled by default at the organization level. Once enabled, individual members can toggle on example skills and upload their own from **[their skills list](https://claude.ai/customize/skills/yours)**.

**For Free, Pro, Max, and Ultra plans:** You can enable example skills and upload your own from **[your skills list](https://claude.ai/customize/skills/yours)**.

---

## How to enable skills

1. For Team / Enterprise plans: Navigate to **[Organization settings > Plugins & skills](https://claude.ai/admin-settings/skills)**, click the “Policy” tab, and ensure that both **Cloud code execution and file creation** and **Skills** are enabled.

2. For individual Free, Pro, Max, and Ultra plans: Navigate to **Settings > Capabilities** and ensure that **Code execution and file creation** (called **Create and edit files** in the updated Settings layout) is enabled.

3. Go to **[your skills](https://claude.ai/customize/skills/yours)**.

4. Toggle individual skills on or off as needed.

## Provision skills organization-wide

Owners of Team and Enterprise organizations can provision skills for all users. These skills appear in your individual Skills list with a team indicator—you can toggle them on or off based on your preferences. For information on provisioning skills for your organization, see **[Provision and manage skills for your organization](https://support.claude.com/en/articles/13119606-provisioning-and-managing-skills-for-your-organization#h_4dea113421)**.

## Use Anthropic skills

Anthropic provides several built-in skills that are available to all users, including:

- Enhanced Excel spreadsheet creation and manipulation

- Professional Word document creation

- PowerPoint presentation generation

- PDF creation and processing

With **Code execution and file creation** on, Claude will automatically use these tools when relevant. You don't need to explicitly invoke them—Claude determines when each skill is needed based on your request.

For example, if you ask Claude to "Create a PowerPoint presentation about Q3 results," Claude will automatically use the PowerPoint skill if the capability is enabled.

## Add and use custom skills

You can also create and upload your own skills to teach Claude your specific workflows:

1. Create a skill following the skill structure (see **[How to create custom skills](https://support.claude.com/en/articles/12512198-creating-custom-skills)** for detailed instructions).

2. Package your skill folder as a ZIP file.

3. Click "Plugins" in the sidebar, or go to **[claude.ai/plugins](https://claude.ai/plugins)**.

4. Click "Add," then select "Upload plugin."

5. Upload the ZIP file containing your skill folder.

Your skill appears under **Your plugins**.

If you still see **Customize** in your sidebar, go to **[Customize > Skills](https://claude.ai/customize/skills)**, click the "+" button, click "+ Create skill," then select "Upload a skill."

**Note:** Custom skills you upload aren't visible to colleagues until you share them. Admins can see the skills' names and sharing status. On Enterprise plans, your organization can also download the skills' files with an **[Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys)**. On Team and Enterprise plans, you can share skills (see **Share a skill** below), or provision skills for your organization. Learn more about **[provisioning skills for your organization](https://support.claude.com/en/articles/13119606-managing-skills-as-an-admin#h_4dea113421)**.

---

## Share a skill

On Team and Enterprise plans, you can share skills you've created with specific colleagues, groups. To make a skill available to your entire organization, publish it instead. Skill sharing works in both chat and Cowork.

**Note:** The **Skill sharing** toggle is on by default for Team plans and for Enterprise plans that haven't set a skills preference. For organizations with HIPAA readiness or other regulated configurations, skills and skill sharing are off by default and an admin can enable them. The toggle for sharing with groups (Enterprise plans only) is also off by default. An owner must navigate to **[Organization settings > Plugins & skills](https://claude.ai/admin-settings/skills)**, click the “Policy” tab, and enable at least one of the toggles before the "Share" button appears. If your organization uses custom roles, your role must also have the **Share skills with groups** capability enabled. If you don't see the option to share, check with your organization owner.

To share a skill:

1. Go to **[your skills](https://claude.ai/customize/skills/yours)**.

2. Find the skill you created.

3. Click the three-dot menu (...) next to it, then select "Share."

4. Choose who to share with:

  - **Specific people:** Enter names or emails to share directly. Sharing creates a link that opens the item for anyone it's shared with. The skill appears in each recipient's skills list and shows your name as the owner. It's grayed out until they enable it, unless it arrives already turned on (Enterprise plans only).

  - **A group (Enterprise plans only):** Share with a group your organization has already set up. The skill appears in every group member's skills list, grayed out until they enable it. Requires the **Share with groups** toggle.

5. Click "Share."

Shared skills are view-only. Recipients can enable and use the skill, but they can't edit the contents. If you update the skill later, recipients automatically get the updated version at next use. You can remove someone's access at any time, and access is removed automatically if they leave the organization.

---

## Publish a skill to your organization

On Team and Enterprise plans, you can submit a skill you've created to your organization's library, so anyone in your organization can install it. Sharing gives a skill to specific people or groups, and you keep control of it. Publishing hands it to your organization.

To publish a skill:

1. Go to **[your skills](https://claude.ai/customize/skills/yours)**.

2. Open the skill you want to publish.

3. Click "Publish to org."

4. If your organization requires review, choose how you'd like the skill offered: Available to install, Installed by default, or Required. Add release notes for the reviewer if you'd like, then submit.

If your organization requires review, an owner (or someone with permission to review requests) checks the skill before it's published. Your choice of how it's offered is a proposal. The reviewer sees it preselected and can change it, and they also choose who gets the skill: everyone or specific groups. You can keep using and editing your copy while you wait, and you can withdraw the submission. The skill shows its status: pending, changes requested (with the reviewer's note), or published. You'll get an email when it's approved. If your organization doesn't require review, the skill is published to the library and available to everyone in your organization to install. If your organization has security scanning turned on, the skill isn't listed for others until it passes the scan, which usually takes a few minutes.

Once published, the skill is managed by your organization. To update it, publish again. The new version goes through the same review, and everyone who uses the skill stays on the approved version until the update is approved.

---

## Use skills shared with you

On Team and Enterprise plans, **[your skills list](https://claude.ai/customize/skills/yours)** is organized into three sections:

- **Personal skills:** Skills you've created or uploaded yourself.

- **Shared with you:** Skills colleagues have shared with you. These stay off until you turn them on, but on Enterprise plans, some arrive already turned on.

- **Organization skills:** Skills published to your organization and skills your owner has provisioned. You install these from the directory rather than enabling them from the list.

### Enable a skill shared with you directly

1. Find the skill in the **Shared with you** section of your skills list.

2. Toggle it on.

You can toggle the skill off again at any time, or delete it from your list entirely if you don't want it.

On Enterprise plans, a skill that a colleague shares directly with you can arrive already turned on if it passes our automated checks. You'll see a notice, where you can click "Turn off" or "View." If the skill changes later, it may turn off until you review it and turn it back on.

### Install a skill from your organization's directory

1. In Cowork, click "Customize" (or "Explore" if you have the new look) in the left sidebar, then click the "+" button to open the directory.

2. Click the **Skills** tab.

3. Find the skill you want and click "Install."

Skills you install from the directory can be toggled off, which removes them from your sidebar. They remain in the directory so you can re-enable them later. For more on browsing the directory, see **[Browse skills, connectors, and plugins in one directory](https://support.claude.com/en/articles/14328846-browse-skills-connectors-and-plugins-in-one-directory)**.

---

## Use skills in Microsoft 365 add-ins

Skills you've enabled in your Claude settings are also available in the Claude for Excel, PowerPoint, Word, and Outlook add-ins. Claude applies relevant skills automatically while you work—you don't need to invoke them separately.

**How triggering works in the add-ins:**

- Type `/` in the sidebar to see available skills and select one (for example, `/debug` or `/deck-check`).

- Or describe your task naturally—Claude recognizes when a skill applies and uses it.

Claude adapts skills to the surface it’s in. A research skill may produce a Word document in Cowork, but detailed data breakdowns in Excel. Some skills may work better on one surface than others. If you let Claude work across apps, Claude can orchestrate another app to apply the skill. If you build a skill with a specific Excel or PowerPoint template, Claude for Excel and Powerpoint can load that template exactly into the current open file.

---

## Use skills in Claude Code

Skills you've enabled in your Claude settings also load in Claude Code in your terminal when you sign in with the same Claude account. This includes skills you created or turned on and skills an owner provisioned for your organization. It needs Claude Code v2.1.273 or later.

Run `/skills` in Claude Code to see them listed under **claude.ai sync**.

- Skills sync when a Claude Code session starts, then check for changes about every 10 minutes.

- The sync is one-way. It reads from your Claude account and never changes anything in it.

- Skills don't sync when Claude Code is signed in with an API key or runs on a cloud provider such as Amazon Bedrock.

To stop skills from syncing, set `syncClaudeAiSkills` to `false` in your Claude Code settings. Learn more about **[how synced skills behave](https://code.claude.com/docs/en/skills#how-synced-skills-behave)** in the Claude Code docs.

---

## Manage your skills

### View your skills

All your skills are in **[your skills list](https://claude.ai/customize/skills/yours)**. You can see:

- Anthropic skills (created, tested, and maintained by Anthropic)

- Custom skills you've uploaded

- When each skill was enabled or uploaded

- A brief description of what each skill does

### Enable/disable your skills

Toggle any skill on or off using the switch next to it. Disabled skills won't be available to Claude.

### Download custom skills

To save a copy of a custom skill you've created or uploaded:

1. Go to **[your skills](https://claude.ai/customize/skills/yours)**.

2. Find the skill in your skills list and click on it to view the details.

3. Click the "..." button next to the toggle, then select "Download."

Custom skills don't move when you migrate a personal account to a Team or Enterprise organization, so download any you want to keep before you migrate. For more information, see **[What moves when you migrate](https://support.claude.com/en/articles/9267400-move-your-personal-claude-account-to-a-team-or-enterprise-organization#h_4e63ef6e87)**.

### Delete custom skills

To remove a custom skill you've uploaded:

1. Go to **[your skills](https://claude.ai/customize/skills/yours)**.

2. Find the skill in your skills list and click on it to view the details.

3. Use the toggle in the upper right corner to disable the skill.

4. To delete the custom skill entirely, click the "..." button next to the toggle, then select "Delete":

  ![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2105391273/8359cbf8be20dce0f1cd3fd40e6f/CleanShot-2B2026-02-25-2Bat-2B15_50_16.png)

5. Click "Delete" in the confirmation prompt.

If you change your mind, you can add the skill again by re-uploading the file.

---

## Privacy and security details

For Team and Enterprise plans, organization owners can provision skills for all users through organization settings. Individuals can share skills with colleagues if an owner has enabled sharing, or publish them to the organization if an owner has turned on publishing. On all other plans, each person uploads skills to their own account.

Note that skills may include, or instruct Claude to install, third-party packages and software for Claude to use when completing a task. See **[our guidance on Claude's container environment](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude#h_0ee9d698a1)** for details on Claude's container environment and **[the API documentation](https://docs.claude.com/en/docs/agents-and-tools/tool-use/code-execution-tool#containers)** for API's container environment.

**Note:** If you're on the Enterprise plan and your organization has skill scanning turned on, each third-party skill you upload or edit is checked for malicious content before it can run. Most scans finish in about one to two minutes. If a skill is blocked, you can't use it until you fix what was flagged and upload it again. Learn more about **[skill and plugin scanning](https://support.claude.com/en/articles/15927065)**.

### What are the primary risks of using skills?

The most significant risks are prompt injection, which allows Claude to be manipulated to execute unintended actions, and data exfiltration, caused by malicious package code or prompt-injected data leaks. We’ve implemented several mitigations to these risks. Refer to **[our security considerations for code execution](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude#h_0ee9d698a1)** for more information.

**Important:** Only install skills only from trusted sources.

When installing a skill from a less-trusted source—including one shared by a colleague—review it before enabling. Start by reading the contents of the files bundled in the skill to understand what it does, paying particular attention to code dependencies and bundled resources like images or scripts. Similarly, pay attention to instructions or code within the skill that instruct Claude to connect to potentially untrusted external network sources.

---

## Troubleshooting

### Skills section not visible

Ensure code execution is enabled in **[Settings > Capabilities](https://claude.ai/settings/capabilities)** (Free, Pro, Max, Ultra) or **[Organization settings > Plugins & skills](https://claude.ai/admin-settings/skills)** in the “Policy” tab (Team, Enterprise). Then go to **[your skills](https://claude.ai/customize/skills/yours)**. Skills require the code execution environment to function.

### Claude isn’t using a skill

- Verify the skill is toggled on in **[your skills list](https://claude.ai/customize/skills/yours)**.

- Check that the skill's description field clearly explains when it should be used.

- Ensure the skill's instructions are clear and well-structured.

- Try being more explicit in your request (e.g., "Use my brand guidelines skill to create a presentation").

### Can't create or upload a skill

On Team and Enterprise plans, an organization owner can turn off skill creation for users. If the option to create or upload a skill is missing, your organization may have **User-created skills** turned off, or—on Enterprise plans with custom roles—your role may not include the **Create skills** capability. You can still enable and use skills your owner has provisioned. Contact your organization owner if you need to create your own.

### Skills greyed out

If skills appear greyed out, code execution may be disabled at the organization level (for Team and Enterprise plans) or individually. Check with your organization's Owner (Team, Enterprise) or make sure to enable code execution in **[Settings > Capabilities](https://claude.ai/settings/capabilities)** (Free, Pro, Max, Ultra).

### Upload errors

Common reasons for upload failures:

- ZIP file exceeds size limits

- Skill folder name doesn't match the skill name

- Missing required skill.md file

- Invalid characters in skill name or description

### Group doesn't appear when I try to share a skill

The group needs the **Share resources with this group** visibility setting turned on by an organization owner. Contact your organization owner if a group you expect to see is missing.

### Share button not visible

The **Skill sharing** toggle is on by default for Team plans and for Enterprise plans that haven't set a skills preference. For organizations with HIPAA readiness or other regulated configurations, skills and skill sharing are off by default and an admin can enable them. The toggle for sharing with groups (Enterprise plans only) is also off by default. An owner must navigate to **[Organization settings > Skills](https://claude.ai/admin-settings/skills)** and enable at least one of the toggles before the "Share" button appears. If your organization uses custom roles, your role must also have the **Share skills with groups** capability enabled. If you don't see the option to share, check with your organization owner.

### "Publish to org" button not visible

Your organization's **Publishing** setting may be turned off, or the skill may not be one you created. You can't publish skills that were shared with you, Anthropic's built-in skills, or skills you installed from your organization's library. If it's your own skill and you don't see the button, check with your organization owner.

---

## Best practices

**Start simple.** Begin with Anthropic's pre-built skills to understand how they work before creating custom skills.

**Be specific.** Write clear descriptions when writing custom skills. A specific description tells Claude when to invoke your skill.

**Test your skills.** After uploading a custom skill, test it with a few different prompts to ensure it works as expected.

**Organize by purpose.** Create separate skills for different purposes rather than a single skill that’s meant to do everything.

---

## Learn more about using skills

For more information and video demonstrations, refer to **[Teach Claude your way of working using skills](https://claude.com/resources/tutorials/teach-claude-your-way-of-working-using-skills).**