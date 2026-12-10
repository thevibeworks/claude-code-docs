# Restrict access to Claude Mobile apps

Owners, Primary Owners, and users in custom roles with Owner access can use the **Mobile app restriction** setting to choose whether members of their organization can use Claude Mobile apps and Claude in mobile browsers with their work account. This article explains the restriction options, how to apply them to your organization or to specific roles, and what users see when they're blocked.

Starting December 9, 2026, existing restrictions also cover Claude in mobile browsers. Admins don't need to do anything.

This setting is available on Team and Enterprise plans. Restricting by role is only available on Enterprise plans.

## Choose an option

The Mobile app restriction setting has three options. These options determine which Claude Mobile apps users can use with their work account, and whether they can use Claude in mobile browsers.

The default setting is **No restriction**, except for organizations that enable HIPAA for the first time starting December 2, 2026. Both block options also cover Claude in mobile browsers, which includes browsers on phones and tablets. The setting doesn't affect Claude Desktop or Claude in a computer's browser.

| **Setting option**    | **Claude for iOS** | **Claude for Android** | **Claude for Intune** | **Claude in mobile browsers** |
| --------------------- | ------------------ | ---------------------- | --------------------- | ----------------------------- |
| No restriction        | Works              | Works                  | Works                 | Works                         |
| Block unmanaged apps  | Blocked            | Blocked                | Works                 | Blocked                       |
| Block all mobile apps | Blocked            | Blocked                | Blocked               | Blocked                       |

Claude for Intune is available for iOS on Enterprise plans, and has to be set up first. Without it, **Block unmanaged apps** leaves users with no mobile app. With **Block unmanaged apps**, users can still sign in to Claude for Intune through their browser. Learn more about **[setting up Claude for Intune](https://support.claude.com/en/articles/17203415)**.

Claude Duet’s mobile apps are treated like Claude for iOS and Android, so both block options also block them.

## Restrict your whole organization

To restrict your whole organization:

1. Go to **Organization settings > Capabilities > Claude mobile apps**.

2. Select an option under **Mobile app restriction**.

3. If you're adding a restriction or making it stricter, confirm the change.

This applies to every user in your organization, including owners. A blocked owner can change the setting from a computer.

Allow up to 15 minutes for a change to take effect. Some things that are already open can continue longer. See **[Current limitations](#h_93f592a940)**.

## Restrict specific people on Enterprise plans

To use a custom role to restrict only some people:

1. Go to **Organization settings > Roles**, and create or open a custom role.

2. On the **Restrictions** tab, select an option. A new role starts with all the capabilities, connectors, and models your organization allows, and access adds up across custom roles, so before you save, turn off anything these people shouldn’t have.

3. Click "Save."

4. Assign the role to a group, and add people to that group.

5. On the **Members** page, set each person's role to **Custom**. They'll then have only the access their custom roles give. Learn more about **[managing custom roles](https://support.claude.com/en/articles/13930452)**.

If the organization setting and a user's custom roles differ, the most restrictive option applies. A role can add to your organization's restriction but can't loosen it, and one restricting role is enough to block someone. To block everyone except a few people, leave the organization at **No restriction**. Then assign a custom role with a restriction to a group that contains everyone else, and change each of those people's role to **Custom** on the **Members** page.

Anyone who can manage roles can remove a role's restriction, including one that applies to them. These changes are recorded in your audit logs and in the Compliance API.

## What blocked users see

When a blocked user opens your organization in a blocked Claude Mobile app, they see **Not available in this app** in place of the chat. In a mobile browser, they see **Not available in a mobile browser** in place of Claude. They can log out, or switch to another organization if they have one. Claude Duet may show different wording. Newer app versions may also hide your organization and later remove its saved copy from the phone, including unsent drafts. Nothing is deleted from the user's account.

Users stay signed in and can still use their personal account or other organizations. They aren't notified ahead of time, so tell them before you turn on a restriction.

Older app versions are blocked too, but may show a generic error and don't remove saved data. A phone that's offline keeps its copy.

## Current limitations

- Blocked apps may still show some notifications, such as those sent before the restriction, product updates from Anthropic (not in Claude Duet), and ones from users' other accounts or organizations. Mobile browsers may still show notifications, including short previews of Claude's responses.

- Voice calls that are already open continue until they end, for up to about an hour.

- Dictation and read aloud may occasionally work in blocked apps, including Claude Duet.

- Claude Code and Cowork screens that are already open can keep updating. Most stop within an hour, but on some older app versions an open Claude Code session has no time limit.

- With Block unmanaged apps, some web content inside Claude for iOS, such as artifacts, may still open.

- On older Claude for iOS versions, files and images already on screen may still open.

- Some mobile browsers can't be detected and aren't blocked. A few parts of Claude, such as Claude Design, still open in a mobile browser.

- A tab that's already open may keep showing what it has for a while.

- With Block unmanaged apps, links to Claude that open in a browser from Claude for Intune are blocked too.

- Computers that run Android are treated as mobile devices.

This setting is a policy control for official Claude apps and mobile browsers. It isn't designed to stop a modified app, a custom client, or a browser that hides what it is. For stronger controls, use it with SSO, **[IP allowlisting](https://support.claude.com/en/articles/13200993)** (public beta, Enterprise plans), and device management.

## HIPAA-ready organizations

Organizations that enable HIPAA for the first time starting December 2, 2026 begin with **Block all mobile apps**, which also covers mobile browsers that we can detect. Users' phone apps may hide your organization and later remove its saved copy.

Owners, Primary Owners, and users in custom roles with Owner access can change the **Mobile app restriction** setting. Changing this setting doesn't change which features your BAA covers. Learn more about **[HIPAA-ready Enterprise plans](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans)**.

Organizations that enabled HIPAA before December 2, 2026 start with **No restriction**. Applying the HIPAA configuration later doesn't change the setting.

## Audit logs and the Compliance API on Enterprise plans

Changes to the **Mobile app restriction** setting are recorded as these events in your audit logs and the Compliance API:

| **Change**           | **Audit log**                                                                                                                              | **Compliance API**                                           |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------ |
| Organization setting | `org_public_mobile_apps_enabled`, `org_public_mobile_apps_disabled`, `org_managed_mobile_apps_enabled`, `org_managed_mobile_apps_disabled` | `claude_organization_settings_updated`                       |
| Role restriction     | `org_role_permission_added`, `org_role_permission_removed`                                                                                 | `rbac_role_permission_added`, `rbac_role_permission_removed` |

In both places, the `action` field of the role events shows the restriction. **Block unmanaged apps** appears as `taint_public_mobile_apps_blocked`. **Block all mobile apps** appears as both that value and `taint_managed_mobile_apps_blocked`. Individual blocked attempts aren't logged.

## Frequently asked questions

### Can users still use Claude in their phone’s browser?

With **No restriction**, yes. Both block options also cover mobile browsers, though some can't be detected. Users can still use Claude in a computer's browser.