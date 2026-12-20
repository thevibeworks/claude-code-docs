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
  plus `claude.ai`, `assets-proxy.anthropic.com`, `api.anthropic.com`,
  `hcaptcha.com`, `*.hcaptcha.com`, and `challenges.cloudflare.com`. If you
  use single sign-on, it also allows `api.workos.com` and `sso.claude.com`.
* If you use
  [IP allowlisting](https://support.claude.com/en/articles/13200993-restrict-access-to-claude-with-ip-allowlisting)
  for Claude, the allowlist includes the public IP addresses that members
  connect from.
* If you use
  [tenant restrictions](https://support.claude.com/en/articles/13198485-enforce-network-level-access-control-with-tenant-restrictions),
  the allowed list includes this organization's ID. The ID is the "Value"
  under "Desktop sign-in" on the Connection page.

If your add-in gets gateway or Foundry credentials from Microsoft Entra ID
or a bootstrap endpoint, members who sign in to this organization stop using
that setup.
[Set up Microsoft sign-in](#set-up-microsoft-sign-in-for-foundry-or-a-gateway)
first if you can. If you can't, or members use Excel, PowerPoint, or Word on
the web, keep that setup and leave sign-in off. With sign-in on, those members
may need a token or key that doesn't renew.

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
> and include [this organization's ID](#before-you-start) in the allowed list. Tenant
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

Members need no token or key where
[Microsoft sign-in](#set-up-microsoft-sign-in-for-foundry-or-a-gateway)
is set up and available.
The add-in can't use Claude Desktop's other sign-ins or its helper script.

## Set up Microsoft sign-in for Foundry or a gateway

If your Connection page uses Microsoft Entra ID to sign in to Foundry or your
gateway, the add-in can connect with the work account that's signed in to
Office. It uses the Entra app on that page and renews the token itself. For
Foundry, the page must name the resource, tenant ID, and client ID.

This works only in Microsoft's commercial cloud. A gateway's issuer must be
`https://login.microsoftonline.com/<tenant ID>/v2.0`. A gateway that takes
an access token needs a scope for its own API. The scope must name the API by
a URI, such as `api://example.com/.default`, or by the client ID of the Entra
app on the Connection page, such as `<client ID>/.default`.

Use an access token for your gateway if you can. An ID token lasts about an
hour, and Office can keep returning it after it expires. The add-in waits up to
30 minutes for a new one. A member who opens the add-in or sends a message in
that time sees the connection form, and may not be able to connect until Office
issues a new token. The message isn't sent. If they keep the add-in open, its
text is usually back in the message box after they connect.

Microsoft sign-in is available only where Office itself signs in for the
add-in. Don't rely on it in Excel, PowerPoint, or Word on the web, or in
versions of Office that don't support nested app authentication. Where it isn't
available, members enter a gateway token or Foundry key in the form, and it
doesn't renew. If your gateway or Foundry resource takes only Microsoft Entra
tokens, those members have no lasting way to connect.

> [!WARNING]
>
> Another Claude organization that a member authorizes can request the member's
> tokens from any of your Entra apps that has the redirect URI below, and send
> them to its own address. That covers ID tokens, and access tokens for
> Azure AI or other APIs that the app has consent for. The tenant restrictions
> in [Turn on sign-in](#turn-on-sign-in) limit this only for traffic through your
> proxy.

**1. Restrict sideloading**

A sideloaded manifest can request tokens from an app that has the redirect
URI in the next step. These settings limit sideloading, but may not block
every way to do it:

* **Excel, PowerPoint, and Word**: after you deploy the add-in,
  [turn off Office Store access](https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-addins-in-the-admin-center),
  then check that members still see the add-in.
* **Outlook**: remove the
  [My Custom Apps role](https://learn.microsoft.com/en-us/exchange/clients-and-mobile-in-exchange-online/add-ins-for-outlook/specify-who-can-install-and-manage-add-ins).

**2. Add the redirect URI**

In the Entra app registration, add a Single-page application platform with
the redirect URI `brk-multihub://pivot.claude.ai`.

If the app also has `https://pivot.claude.ai/msal-redirect.html`, remove
it unless a manifest's or Bedrock's sign-in uses this app in Office on the
web. This sign-in doesn't need it.

**3. Grant consent and access**

Grant admin consent for the app's permissions. A gateway that takes an ID
token needs the Microsoft Graph delegated permissions `openid`, `profile`,
`email`, and `User.Read`. For Foundry, the app needs the Azure Cognitive
Services delegated permission `user_impersonation`, and members need the
Cognitive Services User role on the resource.

If Microsoft sign-in is available but the add-in can't sign in or renew the
token by itself, it shows "Use your Microsoft account" above the connection
form.

## Sign in as a member

Send members these steps. Replace `<organization name>` with the
organization's name as shown on claude.ai. In step 4, keep only the line for
your provider.

A member whose add-in is already connected logs out first. Logging out
[deletes their saved Outlook conversations and writing style](https://claude.com/docs/office-agents/data-storage.md#outlook-data-deleted-when-a-sign-in-ends).

You can start from this text:

```text wrap theme={null}
Please sign in to <organization name> from the Claude add-in in Excel, PowerPoint, Word, or Outlook.

1. Open the add-in. If it's already connected, select "Logout" from the "More options" menu, then "Sign out" if asked. Logging out permanently deletes your saved Outlook conversations, writing style, and what Claude has learned about your writing.
2. Select "Log in". The add-in shows a code, and a browser page opens. If no page opens, select "Continue in browser".
   - If the page asks you to sign in to Claude, use your work email.
   - If the page shows the add-in's code, select "Connect". If the code differs, close the page and tell your admin.
   - If the page asks for a code, enter the one from the add-in and select "Connect".
   - If the page then asks for an organization, pick <organization name>. It shows "Enterprise 3P" under its name.
3. Check that the page shows "Authorizing for" with <organization name>. Only then select "Authorize".
   - If it shows something else, select "Switch organization", pick <organization name>, and select "Authorize".
   - If you can't switch to it, select "Decline" and log out of claude.ai in that browser. Then repeat step 2 and sign in with your work Claude account.
4. Return to the add-in.
   - Gateway: enter the token from your admin and select "Continue".
   - Foundry: enter the API key from your admin and select "Continue".
   - Vertex AI: enter the client ID and secret from your admin and select "Continue". A Google sign-in page opens in your browser. Sign in with your work Google account. Then select "Copy sign-in code". Paste the code into the add-in.
   - Bedrock: enter nothing. The add-in uses your Microsoft work account.
5. If another Office app asks you to log in, repeat steps 2 to 4 in that app.

If you see an error message, send a screenshot to your admin.
```

If you set up
[Microsoft sign-in](#set-up-microsoft-sign-in-for-foundry-or-a-gateway), use
this text for step 4:

```text wrap theme={null}
4. Return to the add-in. If it doesn't connect by itself, select "Use your Microsoft account". If that button isn't shown or doesn't connect you, enter the token or key from your admin and select "Continue".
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

## Troubleshoot member sign-in

If a member can't finish signing in, ask them for a screenshot and find what
it shows in this table. After you fix the problem, ask the member to select
"Try again" or to sign in again.

| The member sees | What it means | What to do |
| - | - | - |
| In the browser, "Authorizing for" with another organization's name, or "Signed in as" in its place | The browser is signed in to another Claude organization or to a personal account. | Ask the member to follow step 3 under [Sign in as a member](#sign-in-as-a-member), or to start again from step 1 if they already selected "Authorize". If they can't switch to your organization, [invite or provision](https://claude.com/docs/third-party/claude-desktop/admin-console.md#connect-your-identity-provider) their work account. |
| In the browser, "We couldn't verify your browser" | The browser check on claude.ai couldn't finish. | Allow `hcaptcha.com` and `*.hcaptcha.com` on your network. |
| In the add-in, "Claude isn't available for your organization here" | The member can't use add-in sign-in in the organization that they chose. | Check that the Connection page under Desktop 3P is saved and that "Allow sign-in from the Claude add-in" is on under Office Agents. Check that the member is still in the organization. If they chose another of your organizations, ask them to select "Sign out" and sign in again. |
| In the add-in, "Couldn't load your organization's settings" | The add-in couldn't get your settings from `api.anthropic.com`. | If "Try again" fails, check that your network allows `api.anthropic.com`. If you use an IP allowlist, check that it includes the address that the member connects from. If you use tenant restrictions, check that they list [this organization's ID](#before-you-start). |
| In the add-in, "This add-in can't use your organization's Bedrock base URL" or "This add-in can't use your organization's inference provider" | The first message means that the connection has a custom Bedrock base URL. The second means that it uses Bedrock Mantle. The add-in supports neither. | Either change the connection on the Connection page, which also changes it for Claude Desktop, or turn off "Allow sign-in from the Claude add-in" under Office Agents. If you turn it off, [deploy the add-in with its own connection](https://claude.com/docs/office-agents/third-party-platforms.md#deploy-the-add-in-for-your-organization) and ask members to select "Sign out". |
| In the add-in, "Connection failed" | The add-in has your settings but can't connect to your provider. | Ask the member to select "Copy error details" and send you the text. Find the error under [Troubleshooting for third-party platforms](https://claude.com/docs/office-agents/third-party-platforms.md#troubleshooting). For a gateway, also check [CORS](https://claude.com/docs/office-agents/third-party-platforms.md#cors-requirements). To enter another credential, the member selects "Go back". |
