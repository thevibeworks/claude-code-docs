# Restrict access to Claude Mobile apps

Owners, Primary Owners, and users in custom roles with Owner access can use the **Mobile app restriction** setting to choose whether members of their organization can use Claude Mobile apps with their work account. This article explains the restriction options, how to apply them to your organization or to specific roles, and what users see when they're blocked.

This setting is available on Team and Enterprise plans. Restricting by role is only available on Enterprise plans.

## Choose an option

The Mobile app restriction setting has three options. These options determine which Claude Mobile apps users can use with their work account.

The default setting is **No restriction**, except for organizations that enable HIPAA for the first time starting December 2, 2026. The setting doesn't affect Claude on the web, including in a phone's browser, or Claude Desktop.

| **Setting option**    | **Claude for iOS** | **Claude for Android** | **Claude for Intune** |
| --------------------- | ------------------ | ---------------------- | --------------------- |
| No restriction        | Works              | Works                  | Works                 |
| Block unmanaged apps  | Blocked            | Blocked                | Works                 |
| Block all mobile apps | Blocked            | Blocked                | Blocked               |

Claude for Intune is available for iOS on Enterprise plans, and has to be set up first. Without it, **Block unmanaged apps** leaves users with no mobile app. Learn more about **[setting up Claude for Intune](https://support.claude.com/en/articles/17203415)**. Claude Duet’s mobile apps are treated like Claude for iOS and Android, so both block options also block them.

## Restrict your whole organization

To restrict your whole organization:

1. Go to **Organization settings > Capabilities > Claude mobile apps**.

2. Select an option under **Mobile app restriction**.

3. If you're adding a restriction or making it stricter, confirm the change.

This applies to every user in your organization, including owners. Allow up to 15 minutes for a change to take effect. Some things that are already open can continue longer. See **[Current limitations](#h_93f592a940)**.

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

When a blocked user opens your organization in a blocked Claude Mobile app, they see **Not available in this app** in place of the chat. Claude Duet may show different wording. Newer app versions may also hide your organization and later remove its saved copy from the phone, including unsent drafts. Nothing is deleted from the user's account.

Users stay signed in and can still use their personal account or other organizations. They aren't notified ahead of time, so tell them before you turn on a restriction.

Older app versions are blocked too, but may show a generic error and don't remove saved data. A phone that's offline keeps its copy.

## Current limitations

- Push notifications may still arrive, including short previews of Claude's responses and iOS Live Activities.

- Voice calls that are already open continue until they end, for up to about an hour.

- Dictation, read aloud, and new voice calls may still work in Claude Duet's mobile apps. Dictation and read aloud may occasionally work in Claude for iOS and Android.

- Claude Code and Cowork screens that are already open can keep updating. Most stop within an hour, but on some older app versions an open Claude Code session has no time limit.

- With Block unmanaged apps, some web content inside Claude for iOS, such as artifacts, may still open.

- On older Claude for iOS versions, files and images already on screen may still open.

This setting is a policy control for official Claude apps. It isn't designed to stop a modified app or a custom client, and a restriction may briefly not apply during a service disruption. For stronger controls, use it with SSO, **[IP allowlisting](https://support.claude.com/en/articles/13200993)** (public beta, Enterprise plans), and device management.

## HIPAA-ready organizations

Organizations that enable HIPAA for the first time starting December 2, 2026 begin with **Block all mobile apps**, so users' phones may hide your organization and later remove its saved copy.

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

Yes. This setting only covers Claude Mobile apps, so users can still sign in to Claude from a phone’s browser.