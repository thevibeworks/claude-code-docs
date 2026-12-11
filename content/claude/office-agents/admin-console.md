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

# Manage Claude for Microsoft 365 from the Enterprise Admin Console

> Turn on sign-in for Claude for Excel, PowerPoint, Word, and Outlook from the Enterprise Admin Console, and manage the add-in's settings there.

If you manage Claude Desktop from the
[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), you
can manage Claude for Microsoft 365 there too.

## How console settings reach the add-in

A member signs in from the add-in with their Claude account. The add-in
then gets its connection and its settings from the console. Prompts still
go to your gateway or cloud provider.

Your settings apply only to members who sign in to this organization.
Members can change the connection. Control access at your gateway or
provider.

For what the add-in sends to Anthropic, see
[What leaves the device](https://claude.com/docs/office-agents/data-storage.md#what-leaves-the-device).
For the features that members get, see the third-party platform column in
[Differences from signing in with a Claude account](https://claude.com/docs/office-agents/third-party-platforms.md#differences-from-signing-in-with-a-claude-account).

## Before you start

Ensure that:

* You're an Owner or Primary Owner of the organization.
* Your users are members of the organization.
* The Connection page under Desktop 3P is saved. Bedrock Mantle and
  custom Bedrock base URLs aren't supported.
* Your provider meets the add-in's
  [requirements](https://claude.com/docs/office-agents/third-party-platforms.md#requirements-by-connection-path).
* If you use a gateway, it accepts members' tokens as
  `Authorization: Bearer` and
  [allows CORS](https://claude.com/docs/office-agents/third-party-platforms.md#cors-requirements)
  from `https://pivot.claude.ai`, including the `authorization` header.
* Your network allows the
  [third-party platform domains](https://claude.com/docs/office-agents/third-party-platforms.md#third-party-platforms-3p),
  plus `claude.ai`, `api.anthropic.com`, `hcaptcha.com`, and
  `*.hcaptcha.com`.

If your add-in gets gateway or Foundry credentials from Microsoft Entra ID
or a bootstrap endpoint, keep that setup and leave sign-in off. A member who
signs in to this organization stops using that setup. They need a token or
key instead, and it doesn't renew.

## Turn on sign-in

Sign-in from the add-in is off by default.

> [!WARNING]
>
> A member who selects "Log in" can also sign in with another paid Claude
> account or organization. This is true whether sign-in is on or off. With a
> personal plan, for example, the add-in sends prompts and document content
> to Anthropic, and your console settings don't apply.
>
> To block personal plans and organizations that you don't allow, set up
> [tenant restrictions](https://support.claude.com/en/articles/13198485-enforce-network-level-access-control-with-tenant-restrictions)
> and include this organization's ID in the allowed list. Tenant
> restrictions need a proxy with TLS inspection, and they cover only traffic
> through that proxy. A member can still authorize the sign-in from a device
> or network that doesn't use the proxy, such as a phone or a home network.

**1. Open the Office Agents page**

On claude.ai, switch to the organization and open Organization
settings, Products, Office Agents.

**2. Turn on the switch**

Turn on "Allow sign-in from the Claude add-in". If your provider is
Bedrock, also enter "IAM role for the Microsoft 365 add-in". Select
"Save changes".

**3. Deploy the add-in**

Deploy the add-in from Microsoft AppSource for
[Excel, PowerPoint, and Word](https://claude.com/docs/office-agents/excel.md#deploy-to-your-organization)
or [Outlook](https://claude.com/docs/office-agents/outlook.md#deploy-to-your-organization).
Outlook also needs Microsoft Graph admin consent.

If you can't deploy from AppSource, use the manifest file for
[Excel](https://claude.com/docs/office-agents/excel.md#deploy-to-your-organization),
[PowerPoint](https://claude.com/docs/office-agents/powerpoint.md#deploy-with-a-custom-manifest),
[Word](https://claude.com/docs/office-agents/word.md#deploy-with-a-custom-manifest), or
[Outlook](https://claude.com/docs/office-agents/outlook.md#install-from-a-manifest-file).
Either way, replace any manifest made for a third-party platform,
because it can hide "Log in".

**4. Give members a credential**

Give members the credential for your provider:

* **Gateway**: a gateway token
* **Foundry**: a Foundry API key
* **Vertex AI**: a Google client ID and secret
* **Bedrock**: no credential

The add-in can't use Claude Desktop's sign-in or helper script for your
provider.

## Sign in as a member

Send members these steps. Replace `<organization name>` with the
organization's name as shown on claude.ai.

A member whose add-in is already connected logs out first. Logging out
[deletes their saved Outlook conversations and writing style](https://claude.com/docs/office-agents/data-storage.md#outlook-data-deleted-when-a-sign-in-ends).

You can start from this text:

```text wrap theme={null}
Please sign in to <organization name> from the Claude add-in in Excel, PowerPoint, Word, or Outlook.

1. Open the add-in. If it's already connected, select "Logout" from the "More options" menu, then "Sign out" if asked. Logging out permanently deletes your saved Outlook conversations, writing style, and what Claude has learned about your writing.
2. Select "Log in". In the browser, select "Connect". If asked, pick the organization marked "Enterprise 3P".
3. Check that the page shows "Authorizing for" with <organization name>. Only then select "Authorize".
   - If it shows something else, select "Switch organization", pick <organization name>, and select "Authorize".
   - If you can't switch to it, select "Decline" and log out of claude.ai in that browser. Then repeat step 2 and sign in with your work Claude account.
4. In the add-in, enter the credential from your admin and select "Continue". With Bedrock, the add-in uses your Microsoft work account instead.
```

## Change settings or turn off sign-in

The Office Agents page controls Office apps, features, document access
policies, and skills.

The add-in also uses the console's model list, OpenTelemetry collector, and
[some MCP servers](#check-which-mcp-servers-the-add-in-uses). The
[collector](https://claude.com/docs/office-agents/opentelemetry.md#endpoint-requirements) and the
servers must allow CORS too.

* **When changes take effect**: a change usually reaches an add-in that's
  online within about 10 minutes. If it doesn't, ask the member to restart
  the Office app.
* **Skill limits**: list up to 200 skills under "Skill bundles". The add-in's
  [limits on skill downloads](https://claude.com/docs/office-agents/third-party-platforms.md#skill-limits-for-a-bootstrap-endpoint)
  apply too.
* **Skill URLs**: the console refuses a pre-signed Amazon S3 URL, because that
  URL holds an AWS access key ID. To serve a skill file from S3, use a URL
  with no key ID in it, such as an Amazon CloudFront URL.
* **Configuration size**: the console stores at most 256 KiB for your whole
  configuration, including Claude Desktop settings and permission policies.
  Long skill URLs and descriptions can reach this limit before you list 200
  skills. Whichever setting you change, a save that goes over the limit fails
  with "The configuration as a whole: Must be at most 256 KiB as JSON." To
  save, shorten skill URLs or descriptions, or remove skills.
* **After you change the connection**: ask members to select "Logout" and
  sign in again. Logging out
  [deletes their saved Outlook conversations and writing style](https://claude.com/docs/office-agents/data-storage.md#outlook-data-deleted-when-a-sign-in-ends).
  A new gateway address or header applies without logging out if their
  token still works.
* **To turn off sign-in**: turn off the switch and select "Save changes".
  Members then see "Claude
  isn't available for your organization here".

## Check which MCP servers the add-in uses

The add-in uses a server from "Managed MCP servers", on the Connectors page
under Desktop 3P, only if its settings match this table. The add-in can't
apply tool rules, so any rule removes the whole server from the add-in, even
one set to "allow".

| Setting | What the add-in needs |
| - | - |
| "Transport" | "Streamable HTTP", or "SSE (legacy)" if the server also accepts Streamable HTTP |
| "URL" and "Headers" | No placeholder in double braces, such as `{{name}}` |
| "Tool policy" | No rules |
| "Headers helper script" | Empty |
| "OAuth" | "None" or "Auto-register (dynamic client registration)" |

The add-in also doesn't use the built-in "Microsoft 365", "Web search", and
"GitHub" servers.

Members don't see a server that the add-in doesn't use, and neither the add-in
nor the console says why. If the add-in can use no server, the
["Connectors" menu](https://claude.com/docs/office-agents/connectors-and-skills.md#connectors) is missing
or says "No connectors available".

Where you set a tool rule decides who loses the server in the add-in:

* **In the server's "Tool policy"**: all members lose it. A group's
  [permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies)
  can't clear the rule.
* **In a group's permission policy**: every member of that group loses it,
  even if another of their groups selects the server without a rule.

> [!WARNING]
>
> Claude Desktop uses the same tool rules. If you remove a rule to bring a
> server back to the add-in, a tool set to "blocked" can run in both Claude
> Desktop and the add-in. To keep a tool blocked, keep the rule. The server then
> stays out of the add-in.
>
> Without a rule, the member's approval is the add-in's only check on a tool.
> The add-in asks before each call, unless the member selects the "Always allow"
> button for that server, such as "Always allow FactSet tools". That choice
> covers all of the server's tools.

A server that the add-in uses connects in one of two ways:

* **"None" with at least one entry under "Headers"**: the add-in sends those
  headers and connects with no sign-in. A server that needs no sign-in still
  needs one entry, such as `X-Tenant-ID`.
* **"Auto-register (dynamic client registration)", or "None" with no
  "Headers"**: each member selects "Connect" in the "Connectors" menu and signs
  in with OAuth. The authorization server must support dynamic client
  registration.

Use OAuth sign-in for a server that needs a credential. With sign-in through
the console, the add-in has no supported way to send a fixed key or token. The
console refuses a header that looks like a credential, such as `Authorization`
or `X-API-Key`, and the headers helper script that it suggests removes the
server from the add-in.

If a server shows "Connection failed" in the "Connectors" menu, or a member
sees an error after selecting "Connect", check that the server meets the
[CORS requirements for connectors](https://claude.com/docs/office-agents/third-party-platforms.md#cors-requirements-for-connectors).
Where those requirements say `headers`, use the names under "Headers". With
OAuth sign-in, the authorization server must meet them too, and both servers
must meet the
[OAuth sign-in requirements](https://claude.com/docs/office-agents/third-party-platforms.md#oauth-sign-in-requirements).

## Withhold an MCP server

You can withhold a server from both the add-in and Claude Desktop in two ways:

* **From everyone**: remove it in the console.
* **From a group**: set a server list in that group's
  [permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies)
  without it. A member keeps the server if they're also in a group whose
  policy selects it, unless
  [a tool rule](#check-which-mcp-servers-the-add-in-uses) removes it from the
  add-in.

The add-in doesn't use a server's "Default state". A server set to "Off" works
like any other, and members can switch it off in the
["Connectors" menu](https://claude.com/docs/office-agents/connectors-and-skills.md#connectors).

No console setting removes the "Always allow" button, such as "Always allow
FactSet tools", from a connector's approval card in the add-in. A tool policy
doesn't remove it either: the add-in doesn't connect to a server that has any
tool policy rule in the console, whatever the rule's value. To keep a server's
tools from members, withhold the server.
