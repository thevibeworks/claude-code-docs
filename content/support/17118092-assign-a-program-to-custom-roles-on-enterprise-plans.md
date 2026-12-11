# Assign a program to custom roles on Enterprise plans

This article explains how to assign an Anthropic-issued program to users through custom roles on Enterprise plans.

Anthropic offers several verification programs, such as the Cyber Verification Program (CVP), or access to models that might not be generally available. To gain access to these programs, go to our **[Verification Portal](https://portal.anthropic.com/)** to see what programs are available to you, and apply.

Once you’ve applied and been approved for a program, Anthropic issues a "program" or "grant" to your organization. To use the program or grant, you must assign it to a group of people within the organization. In Claude Enterprise, a program applies to members through a custom role: you add the grant to a role, and assign the role to groups of members. Your organization settings list each grant under its program as an access level, such as Defense Access in the Cyber Verification Program. Some programs list use cases instead. A use case is a kind of work that Anthropic approved your organization for.

Available on Claude Enterprise plans.

## Before you begin

- Your organization must already have a grant. You’ll see grants only after Anthropic issues one to your organization. To apply to a specific program, go to our **[Verification Portal](https://portal.anthropic.com/)** to see what programs are available.

- You need to be an Owner or Primary Owner in a Claude Enterprise organization to give access, or have a custom role with **Identity & Access** set to "Can manage." To change users to "Custom," that role also needs **User Management** set to "Can manage."

- Users who should get access need the role type "Custom." You can change people from "User" to "Custom" while you give them access. Owners and Admins need a few extra steps (see **[Change an Owner or Admin to Custom](#h_110e887c7e)** below). The Primary Owner can't be changed to "Custom" and doesn't get access from roles.

- If your organization uses SCIM with group mappings, your identity provider (IdP) sets each user's role type, and you can't change it while you give access. To get the grant, a user needs to be in an IdP group that's mapped to the custom role (see **[Change role types with SCIM](#h_42373b27cd)** below).

## Give members access with a custom role

In Claude Enterprise, Programs and Grants are issued to your organization and apply to members through roles. For some programs, Anthropic creates a role for you: you can’t change its grants, but you can assign groups to it. For others, you add the grant to a role of your own.

### Give access from the Programs page

1. Navigate to **[Organization settings > Programs](https://claude.ai/admin-settings/programs)**.

2. Find the access level or use case, and select "Give access" in its row. If the row has "Manage in Roles" instead, follow the steps under "Give access from a role" below.

3. Under **Role**, pick a role. To make a new one, type its name and select "Create role."

4. Under **Groups**, pick a group and select "Add." Repeat for each group that should get access.

  1. If no seats are free, the group is added switched off and gets nothing unless you switch it on (see "Seat caps" below).

  2. If your organization has no groups yet, name a new group and choose its members.

5. If you're giving a use case, check the list under **Use cases**. The use case you started from is already on.

  1. Members with more than one assigned use case can **[choose one](https://support.claude.com/en/articles/16975617-what-is-the-life-sciences-verification-program#h_c4e36b51c5)** in Claude on the web and in the Claude desktop app, when **[Chat and Cowork unified](https://support.claude.com/en/articles/16761823)** is on for them. They choose in each chat, or they can select a default use case that applies to new chats, except in the places below. They can't choose their use case in incognito chats, voice conversations, scheduled tasks, Cowork tasks, Claude Code, projects with **Project coordinator** on, or chats started in the Claude mobile apps. In these places, their access usually applies automatically. If they have more than one use case and their work is blocked there, they can start a regular chat on the web or in the desktop app and choose their use case. To avoid that, give each person at most one regular use case and one High-risk use case.

6. Select "Give access."

7. If **Choose who changes to Custom** opens, some of these people don't have the role type "Custom." Select who should get access, then confirm. Anyone you leave out keeps their role type and doesn't get access, but still takes a seat.

Changes may take up to 15 minutes to take effect.

### Before you change someone to Custom

On the role type "Custom," people have only what their custom roles give them. The **Choose who changes to Custom** step marks the people to check first:

- **Would lose all access:** None of their roles includes Claude features such as chat, so you can't select them yet. Check "Include your organization's features, like chat and connectors" if it's shown, or first give them a role that includes chat.

- **May lose access:** They could have fewer features, connectors, or models than now. Check their roles before you select them.

- **Gets extra access:** A role also gives them something else, such as admin permissions. Select them only if they should have it.

If you create a new role in the **Give access** window, whether it includes your organization's features depends on who's in the groups:

- **Everyone has the role type "User":** The role includes these features, for up to 1000 people.

- **Some people are already on "Custom":** You decide with the "Include your organization's features, like chat and connectors" box. Check it if the people on "User" have no other custom role, because they need it to keep using Claude.

**Note:** If you check the box, people in these groups who are already on "Custom" get these features too.

### Change an Owner or Admin to Custom

1. Give the person a separate custom role with the admin permissions they need. For an Owner, create a role just for them and turn on **Owner access** there.

2. Make sure one of their roles includes chat.

3. On the **Members** page, change their role type to "Custom." You can't change your own role type, so ask another Owner to do it.

**Warning:** Don't turn on **Owner access** for the role that gives the program. Everyone on that role would get an Owner's admin rights.

### Change role types with SCIM

1. Check that everyone in the IdP group has a role that includes chat. A mapping changes everyone in the group, and on "Custom," people have only what their roles give them.

2. Select "Open User provisioning" in the Give access window or on the access level's page.

3. Change the group's mapping.

### Give access from a role

1. Navigate to **[Organization settings > Roles](https://claude.ai/admin-settings/roles)** on claude.ai or in Claude Desktop.

2. Select "Add role" to create a role. To edit an existing one, open the three-dot menu at the end of its row and select "Edit role."

3. In the **Details** tab, enter a **Role name**. Under **Groups**, choose the groups whose members should get access.

4. Select the **Models and programs** tab. In some organizations, it's called **Programs**.

5. Under **On this role**, turn on the switch for each access level this role should have. For a program with use cases, check the box for the use case.

6. Save your changes. If some people don't have the role type "Custom," choose who changes.

### See who has access

1. Navigate to **[Organization settings > Programs](https://claude.ai/admin-settings/programs)**. The page shows how many people have each access level or use case, which roles give it, and its status. "Active" means people have it. "Not in use" means no one has it yet.

2. Select the name of the access level or use case. Its page lists the people on its roles and its requirements, which depend on the access level. People who have it are marked "Has access."

3. If someone is marked "Needs Custom" and their role type is "User," select "Change to Custom" in their row. For Owners and Admins, follow the steps under "Change an Owner or Admin to Custom" above. If your identity provider sets role types, follow the steps under "Change role types with SCIM" above.

4. To give access to more people, select "Add people" and choose a group that already has access. They join that group and get everything else its roles give. This doesn't change their role type, so repeat step 3 for anyone marked "Needs Custom." You can't add people here to groups that your IdP syncs.

In **[Organization settings > Roles](https://claude.ai/admin-settings/roles)**, the role shows **Program role**.

### Remove access

1. Open the custom role and select the **Models and programs** tab (or **Programs**).

2. Turn off the access level's switch, or clear the use case's box.

3. Save your changes. If you're asked to confirm, select "Remove and save."

To remove one person, take them out of the role's groups.

### Seat caps

Some access levels and use cases have a cap on how many people can have them. Everyone on a role with the access takes a seat, whatever their role type. Someone on several of these roles takes one seat.

**Important:** If you go over an access level's cap, it turns off for everyone in your organization. If you go over a use case's cap, every role with that use case loses the program's access. Access comes back once you're within the cap.

Seats are counted before you save:

- **In the Give access window:** If a change goes over a cap, you see a warning and the button says "Give access over cap." Switch groups off until the total is within the cap. Groups that are already on the role can only be removed in the role.

- **In a role:** You see that an access level "would be over cap" before you save. For a use case, the warning comes when you save. Turn off the access level or use case, or remove a group in the **Details** tab.

- **If a cap can't be checked:** The Give access window says "Couldn't check the cap," and the button says "Give access anyway." In a role, you see "Couldn't check seats" when you save. Check how many people are in the groups before you continue.

## Where the model appears

Users get access to the model through the grant. Once the role has the grant, users whose role type is "Custom" and who are in one of the role’s groups can use the model. In chat, open the model menu and look under "More models." In Claude Code 2.1.251 or later, start it with `claude --model claude-mythos-5-1`, because `/model` may not list it.

A model that comes with a grant isn’t listed on the **Models** page or in a role’s **Add model** list, and you don’t add it there. Owners, Primary Owners, and Admins who keep their built-in role don’t get the model, even if they’re in one of the role’s groups.

## Troubleshooting

### The model doesn’t appear for an Owner, Primary Owner, or Admin.

Custom roles don’t apply to Owners, Primary Owners, and Admins who keep their built-in role, so a grant on a custom role doesn’t reach them. To check that the grant works, test with a user whose role type is "Custom" and who is in one of the role’s groups.

### The Programs page, or the "Models and programs" tab of the role, is missing.

Your organization doesn't have a grant yet, or your role can't view it. These pages are only available for Enterprise plans. Contact your Anthropic account team or an Owner of your organization.

### The buttons or switches are grey.

Hovering over one shows "Contact an owner to change this setting." Ask an Owner or Primary Owner.

### The role says "Managed by Anthropic."

Anthropic created this role, and you can't change its access levels. Assign your groups to it in the **Details** tab to give them access to your program.

### The role shows "Grant withheld," or the Programs page shows "Inactive" or "Action required."

"Inactive" means the access is off for everyone. "Action required" means it's off for at least one role.

Open **Programs** and select the name of the access level or use case, then fix each requirement marked "Not met." If you see "Over cap," follow the next entry. If there's nothing to fix, or you can't change a requirement, contact your Anthropic account team.

### The access level or use case is over its cap

Access is off for everyone the cap covers. To restore it:

1. Open **Programs** and select the name of the access level or use case.

2. In the **People** card, select "Fix."

3. Turn it off for one or more roles until the total is within the cap, then save.

If there's no "Fix" button, or the role is managed by Anthropic, remove groups from the role or people from its groups.

### Someone is on the role but doesn't have access

Open **Programs**, select the name of the access level or use case, and find the person:

- **Needs Custom:** Their role type has to change to "Custom" (see **[See who has access](#h_2cc0c52e17)** above).

- **Off while inactive:** The access is off for everyone (see the entry on **[Inactive](#h_a13f35a621)** above).

- **No access:** They're the Primary Owner, who can't be changed to "Custom." They can use a second account, or transfer primary ownership first.