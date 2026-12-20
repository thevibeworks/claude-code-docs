---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Scan skills and plugins for security risks

> Check the skills and plugins your Enterprise organization adds for signs of misuse, read each scan result, and fix or allow what the scan blocks.

A skill or plugin can look helpful and still misuse the access you give it, such as by sending your files to a service you didn't choose. On the [Enterprise plan](https://claude.com/pricing), skill and plugin security scanning helps guard against that. Claude scans what your organization adds and keeps a skill or plugin that fails the scan from being used.

A pass means the scan didn't find that kind of misuse. It doesn't mean the skill or plugin is safe in every way, so add skills and plugins only from sources you trust.

To find out what a result means for you, go to [Scan results](#scan-results). If you manage your organization's plugins, you can also [turn scanning on or off](#turn-scanning-on-or-off) and [choose whose uploads are scanned](#choose-whose-uploads-are-scanned).

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Choosing which plugins members get**: see [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md)
> * **Claude Desktop on your own model provider**: see [Skill scanning](https://claude.com/docs/third-party/claude-desktop/extensions.md#skill-scanning)

## What gets scanned

Claude scans each new version of these when someone adds or changes it:

* **What members upload or edit for themselves**: for example, a skill a member uploads to format your team's weekly report. If your organization uses [custom roles](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans), you can [choose whose uploads are scanned](#choose-whose-uploads-are-scanned)
* **Skills members save with Claude**: each time they save one, for the members whose uploads are scanned
* **Skills and plugins added to your organization's library**: whoever adds them
* **Plugins synced from a repository**: each time a sync brings in a new version

A plugin's scan covers the skills and hooks inside the plugin.

Your organization's scan doesn't cover these:

* **Versions your organization already had when scanning was turned on**: they keep working until an upload, edit, or sync replaces them, and that next version is scanned
* **Skills created with Claude and saved before November 13, 2026**: they keep working, and the next version is scanned
* **Plugins from Anthropic and partner catalogs**: while scanning is on, the [**Inventory** tab](https://claude.com/docs/plugins/admin.md#review-your-organization%E2%80%99s-inventory) marks them **Not scanned**
* **MCP servers**: they aren't scanned. For their skills, see [Security scanning for MCP skills](https://code.claude.com/docs/en/mcp#safety-of-mcp-skills) in the Claude Code docs

## Scan results

A new skill or plugin can't be used until its scan passes or ends in a warning. The same applies to an update. If the skill or plugin says the previous version is still available, members keep using that version until then. For example, the member who uploads the weekly report skill can see any of these results:

| Result | What the member sees | Can they use the skill |
| :- | :- | :- |
| **Pass** | The skill appears with no message | Yes |
| **Warning** | The skill is marked **Caution**, and a banner says to use it only if they trust the source | Yes |
| **Failed** | The skill is marked **Blocked**, and a banner gives the reason if the scan recorded one | No, unless someone [allows the version](#allow-a-version-past-the-scan) |
| **Still scanning** | The skill is marked **In review**. Scans usually take 1–2 minutes | Not yet |
| **Couldn't finish** | The skill is marked **Not reviewed**, and a banner says the scan didn't complete | No |

> [!NOTE]
>
> When a new version of a plugin synced from a repository fails the scan, members keep the previous version if the plugin says it's still available. Otherwise, the plugin isn't available to them until a version passes, ends in a warning, or is [allowed](#allow-a-version-past-the-scan).

If you manage your organization's plugins, you also see results in **Organization settings**, on the [**Inventory** tab or the **Plugins** page](https://claude.ai/admin-settings/skills?tab=inventory) and under [**Requests**](https://claude.ai/admin-settings/skills?tab=requests).

## Turn scanning on or off

Skill and plugin scanning is on by default for Enterprise organizations that hadn't chosen a setting before October 2, 2026. Scanning doesn't apply to organizations using customer-managed encryption keys (CMEK), zero data retention (ZDR), or HIPAA configurations.

To change the setting, you need to be an Owner or Primary Owner, or have a [custom role](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans) with **Libraries** set to **Can manage**. Turning scanning on doesn't scan the skills and plugins your organization already has.

> [!WARNING]
>
> If you turn scanning off, members can use skills and plugins that the scan blocked. Turning scanning back on doesn't start a scan of the versions added while it was off.

To turn scanning on or off, follow these steps:

**1. Open Policy**

Go to [**Policy** in **Organization settings**](https://claude.ai/admin-settings/skills?tab=policy).

**2. Change the switch**

Turn **Skill and plugin security scanning** on or off. Where **Policy** is its own page, the switch is **Plugin security scanning**.

## Choose whose uploads are scanned

If your organization uses [custom roles](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans), you can choose which members' own uploads and edits are scanned. Turn on the **Skill and plugin security scanning** capability for every role that should have scanning. A member with several roles needs the capability in only one of them.

> [!WARNING]
>
> If none of a member's custom roles has the capability, what that member uploads or edits for themselves isn't scanned, for them or for anyone they share it with.

To set the capability for a role, follow these steps:

**1. Open the role**

Go to [**Organization settings > Roles**](https://claude.ai/admin-settings/roles), open the role, and select its **Capabilities** tab.

**2. Change the capability**

Turn the **Skill and plugin security scanning** capability on or off.

## Fix or allow a blocked skill or plugin

When the scan blocks a skill or plugin you added, use the reason in the banner to change its files, and upload it again. In the weekly report skill, for example, you might remove a step that sends the report to an outside service. Uploading the same files again gives the same result.

If you think the scan is wrong, ask someone who can [allow the version](#allow-a-version-past-the-scan). If the scan didn't complete and the banner has a **Retry** button, select it to scan again.

### Allow a version past the scan

You can allow a version that the scan blocked, or remove the warning from one, where its banner shows the option. To do this, you need to be an Owner or Primary Owner, or have a [custom role](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans) with **Libraries** set to **Can manage**.

> [!WARNING]
>
> Read the files and allow a version only if you trust its source. Allowing a version applies to everyone in your organization who has access to it. If the version is an update waiting to replace an earlier one, members get the update.

To allow a version, follow these steps:

**1. Open the skill or plugin**

Go to the [**Inventory**](https://claude.ai/admin-settings/skills?tab=inventory) tab of **Plugins & skills**, or to the **Plugins** page, in **Organization settings**. Select the row of the skill or plugin.

**2. Choose to allow it**

In the banner, select **Allow anyway…**. For an update that's waiting, select **Allow this update anyway…**. Some results can't be allowed, and the banner then says **This kind of scan result can't be allowed.**

**3. Confirm**

In the **Allow this version anyway?** dialog, select **Allow anyway**.

Members who have access can then use the version, and the scan's banner goes away. The next version is scanned again.

To undo this, select **Revoke** on the same page, then **Remove allow**. The scan's result then applies again, so a version it blocked is blocked again. Revoking doesn't bring back an earlier version.

## Next steps

* [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md): set who gets each plugin and review what members publish
* [Share a plugin with teammates](https://claude.com/docs/plugins/share.md): share a plugin you made, or publish it to your organization
