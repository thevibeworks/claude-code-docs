# Auto-connect your organization’s apps to Claude

This article explains how auto-connect works and how admins can authorize connectors for their organization, either through their identity provider or directly with Claude-issued auto-connect. With auto-connect, you authorize a connector once for your entire organization, and your team inherits access automatically on first login.

Auto-connect is available for Team and Enterprise plans on Claude.

## What is auto-connect?

Auto-connect is an authorization and authentication model for connectors in Claude. Instead of having every person authenticate each connector individually, admins provision connector access centrally.

Each connector uses one of two identity sources:

- **IdP-managed:** Your identity provider relies on single sign-on (SSO) being enabled on Claude and the connector. With that in place, the IdP signs the user into the connector.

- **Claude-issued:** Claude can indicate to the connector which user signed into Claude, and send that information to the connector, under an issuer URL that’s unique to your organization. You don’t need an identity provider or SSO.

Once you enable a connector for your organization, your team gets it automatically the first time they log in. With IdP-managed auto-connect, identity is inherited from their existing identity provider groups and roles. With Claude-issued auto-connect, users are matched at the connector by email address.

## What you control

You decide which connectors are enabled, which groups or roles get them, and at what access level:

- Auth connectors once for your organization, and access is given to your team automatically.

- Use **[role-based permissions](https://support.claude.com/en/articles/13930458-set-up-role-based-permissions-on-enterprise-plans)** to choose exactly which roles get each connector, so different teams get the access that fits their work. See **Choose which roles get auto-connect** below.

- Choose which permissions Claude can request when members connect through your identity provider, and narrow that further for individual roles.

- Revoke access. With IdP-managed auto-connect, deprovisioning someone in your identity provider removes their connector access at the same time. With Claude-issued auto-connect, removing someone from your Claude organization stops Claude from signing them in. Remove them from the connected service as well.

- Require that a connector only ever connects through auto-connect so personal accounts stay out of work tools.

**Note:** Each connector, and your identity provider if you use one, is operated by a third party under its own terms. With IdP-managed auto-connect, Claude relays the authorization your identity provider issues, and access decisions, scoping, and the data each connector can reach are governed by your identity provider’s policies and the connected service’s permissions, not by Anthropic. With Claude-issued auto-connect, Claude signs the sign-in for current members of your organization.

At your instruction, Anthropic sends each member's email address, a unique identifier, and sign-in details, such as how and when they last signed in, to the connector. Claude checks organization membership only and doesn’t enforce SSO, MFA, or the connector's own sign-in rules. Access decisions, scoping, and the data each connector can reach are governed by your Claude settings and the connected service's permissions.

Token lifetimes and lifecycle are managed by the connected authorization server and, with IdP-managed auto-connect, your identity provider. Existing sessions end when the connector’s access token expires or is revoked.

## Choose which roles get auto-connect

When you set up auto-connect for a connector, you choose which roles inherit the connector when you set up role-based permissions. You can use role-based permissions to pilot a connector with a specific team before turning it on for your whole organization.

1. Go to **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)** and select a connector.

2. Click "Set up" next to **Auto-connect**.

3. On the **Connect** step, choose an **Identity source**:

  1. **IdP-managed:** Confirm your identity provider connection. Follow the setup guide to configure this connector in your identity provider, and to turn on enterprise-managed auth in the connector's own admin settings. Click "Test connection" to confirm the connection works.

  2. **Claude-issued:** Follow the steps in **Set up Claude-issued auto-connect** below.

4. On the **Roles** step, select who should get this connector automatically.

  1. **User, Admin, Owner, Primary owner**: your organization's built-in roles, as a group.

  2. Any custom role, selected individually.

  3. To pilot a connector with one team, select only that team's custom role and leave the built-in roles unchecked. Members on the User, Admin, Owner, or Primary Owner role won't get the connector until you come back and add that option.

5. On the **Scopes** step, choose which permissions Claude can request when members connect. These apply to every role you selected. To narrow permissions for a specific role, use that role's **Connectors** tab instead (see below).

6. Click "Save & turn on."

Once set up, the connector's settings show its current state: **Applied roles** lists which roles get auto-connect, and **Scopes** shows what's granted. To expand a pilot, click "Edit" next to **Applied roles** and add "User, Admin, Owner, Primary owner" or more custom roles.

**Note:** **Browser sign-in** and **auto-connect** can be on for a connector at the same time. When they are, Claude tries **auto-connect** first and prompts the user to sign in individually if that fails, so members aren't locked out while an identity provider issue gets resolved.

## Connector settings inside a custom role

You can also start from a role in **Organization settings** > **Roles** instead of a connector. On a custom role's **Connectors** tab, **How members connect** controls how that role's members authenticate, across every connector at once, or per connector:

- **Individually**: members sign in with their own accounts.

- **Auto-connect**: members connect through the identity source set for each connector.

- **Set per connector**: choose individually for each connector.

## Use Claude-issued auto-connect

With Claude-issued auto-connect, Claude sends a signed assertion to the connector, under an issuer URL that’s unique to your organization. The connected service uses this URL to confirm that Claude signed the sign-in for a current member of your organization, so the service has to list it as a *trusted issuer*.

You don’t need an identity provider or SSO, although we still recommend enforcing SSO for your Claude organization. Claude checks organization membership only and doesn’t enforce SSO, MFA, or the connector's own sign-in rules.

### Before you start

- **A supported connector:** Only connectors whose provider supports Claude-issued auto-connect can use it. See **Connectors** below.

- **An admin of the connected service:** You need someone who can add a trusted issuer to your workspace. This might be you.

- **Matching email addresses:** Users are matched by email, so each user’s Claude email must match the email on their account in the connected service.

- **The provider’s own requirements:** Some providers have their own requirements, such as SSO on their side. Check the provider’s setup guide.

Each connector uses one identity source at a time. You can switch later on the same setup screen.

### Set up Claude-issued auto-connect

Set up Claude-issued auto-connect once for each connector.

1. Go to **Organization settings > Connectors** and select a connector.

2. Click "Set up" next to **Auto-connect**.

3. On the **Connect** step, select "Claude-issued" under **Identity source**.

4. Copy the issuer URL.

5. In the connected service’s admin console, add the URL as a trusted issuer for your workspace. Follow the provider’s setup guide, linked from the **Connect** step. If you’re not an admin of that service, share the URL and the guide with someone who is.

6. If the connected service gives you a workspace or tenant ID, paste it into the tenant field in Claude.

7. Back in Claude, click "Test connection" to run the connection test, then click “Continue.”

8. Choose who gets the connector. All roles get it by default.

9. Click "Save."

If the test fails, check that the issuer URL is trusted in the correct workspace, that the tenant ID is correct, and that the workspace has an account with your email address.

To turn off Claude-issued auto-connect, open the connector’s **Auto-connect** settings and choose "Disable." Users then connect to the service themselves.

### Use express admin setup

Some connectors can add the trusted issuer for you. If the Connect step shows a "Connect [service]" button, use it instead of adding the issuer by hand. It works for both Claude-issued auto-connect and for IdP-managed auto-connect.

1. Click "Connect [service]."

2. Check the Claude organization and, for Claude-issued auto-connect, the issuer URL. Then click "Continue."

3. Sign in to the service as an admin of your workspace, and approve.

Some services also send back a tenant ID. With Claude-issued auto-connect, it's filled in for you. With IdP-managed auto-connect, add it in your identity provider if the app there asks for one. Then test the connection and finish setup as usual.

### What users see

The connector is already connected the first time a user needs it, with no sign-in page or consent screen. A user whose email doesn’t match an account in the connected service isn’t connected automatically and sees the usual Connect prompt.

Before you announce the connector to your organization, ask two or three users to confirm that it’s connected and run a real request.

### When someone leaves your organization

Claude only signs for current members of your organization. When you remove someone, Claude stops signing them in to connected services, but access already granted at a service lasts until it expires. Remove them from each connected service as well as from Claude. Do this before their email address is reused, or a new person with that address could be signed in to the old account.

If you use directory sync (SCIM), check that the person no longer appears in your member list. Claude removes a member when your directory deletes them, but not when your directory only suspends them or marks them inactive.

## What works with auto-connect

Auto-connect works with the connectors your teams use day to day. With IdP-managed auto-connect, your identity provider controls who gets access. With Claude-issued auto-connect, Claude signs in current members of your organization.

### Identity providers

IdP-managed auto-connect requires SSO with a supported identity provider. See documentation for **[Okta](https://developer.okta.com/docs/guides/xaa-agent-to-app/main/)**, **[WorkOS](https://workos.com/blog/enterprise-managed-auth-ga-mcp-server-builders)** (and **[Claude auto-connect](https://workos.com/blog/workos-mcp-auth-supports-claude-issued-ema)**), and **[Descope](https://docs.descope.com/agentic-identity-hub/enterprise-managed-authorization)** for more details.

Claude-issued auto-connect doesn’t use an identity provider, so no identity provider setup is needed.

### Connectors

Currently, you can provision these connectors through auto-connect:

- Amplitude (see **[Amplitude’s documentation](https://amplitude.com/docs/amplitude-ai/amplitude-mcp/enterprise-managed-auth)**)

- Apollo.io (see **[Apollo’s documentation](https://knowledge.apollo.io/hc/en-us/articles/43827318678541-Integrate-Apollo-with-Claude#tabs-2)**)

- Asana (see **[Asana’s documentation](https://help.asana.com/s/article/cross-app-access)**)

- Atlassian (see **[Atlassian’s documentation](https://support.atlassian.com/security-and-access-policies/docs/configuring-enterprise-managed-authentication/)**)

- AWS (see **[AWS’s documentation](https://docs.aws.amazon.com/signin/latest/userguide/enterprise-managed-authorization.html#ema-step4-claude)**)

- Canva (see **[Canva’s documentation](https://www.canva.com/help/manage-cross-app-access/)**)

- ClickUp (see **[ClickUp’s documentation](https://developer.clickup.com/docs/connect-an-ai-assistant-to-clickups-mcp-server-1)**)

- Crossbeam (see **[Crossbeam’s documentation](https://help.crossbeam.com/en/articles/17758536-set-up-enterprise-managed-authentication-with-claude-and-crossbeam)**)

- Datadog (see **[Datadog’s documentation](https://docs.datadoghq.com/account_management/org_settings/cross_app_access/)**)

- Dropbox (see **[Dropbox’s documentation](https://help.dropbox.com/integrations/connect-dropbox-to-claude)**)

- Exa (see **[Exa's documentation](https://exa.ai/docs/admin/mcp-enterprise-managed-auth)**)

- Figma (see **[Figma’s documentation](https://help.figma.com/hc/articles/41992841175959)**)

- Granola (see **[Granola’s documentation](https://docs.granola.ai/help-center/sharing/integrations/mcp#enterprise-managed-authorization)**)

- HubSpot (see **[HubSpot’s documentation](https://knowledge.hubspot.com/integrations/set-up-enterprise-managed-authentication-in-claude)**)

- Linear (see **[Linear’s documentation](https://linear.app/docs/mcp#enterprise-managed-authorization)**)

- Lovable (see **[Lovable’s documentation](https://docs.lovable.dev/features/enterprise-managed-auth)**)

- Lucid (see **[Lucid’s documentation](https://help.lucid.co/hc/en-us/articles/54677752380180-Configure-enterprise-managed-authorization-for-the-Lucid-MCP-server)**)

- Mixpanel (see **[Mixpanel’s documentation](https://docs.mixpanel.com/docs/mcp/claude-enterprise-managed-auth)**)

- Monday.com (see **[Monday’s documentation](https://developer.monday.com/api-reference/docs/mcp-claude-auto-connect)**)

- Notion (see **[Notion’s documentation](https://www.notion.com/help/set-up-enterprise-managed-connections-for-notion-mcp)**)

- PagerDuty (see **[PagerDuty’s documentation](https://docs.pagerduty.com/ai-automation/advance/pagerduty-mcp-server/claude-auto-connect)**)

- Pendo (see **[Pendo’s documentation](https://support.pendo.io/hc/en-us/articles/58452992787227-Set-up-Claude-auto-connect-for-MCP-managed-authorization-beta)**)

- PostHog (see **[PostHog’s documentation](https://posthog.com/docs/model-context-protocol/claude-managed-authorization)**)

- Ramp (see **[Ramp's documentation](https://docs.ramp.com/developer-api/v1/claude-auto-connect)**)

- Semrush (see **[Semrush’s documentation](https://developer.semrush.com/api/v4/introduction/semrush-mcp/#set-up-enterprise-managed-authorization-for-the-semrush-mcp-connector-in-claude)**)

- Slack (see **[Slack’s documentation](https://slack.com/help/articles/54548358406419)**)

- Smartsheet (see **[Smartsheet’s documentation](https://help.smartsheet.com/articles/2483945)**)

- Statsig (see **[Statsig’s documentation](https://docs.statsig.com/integrations/mcp/enterprise-managed-auth)**)

- Supabase (see **[Supabase’s documentation](https://supabase.com/docs/guides/platform/sso/enterprise-mcp-authentication)**)

- Superhuman Mail (see **[Superhuman Mail’s documentation](https://help.superhuman.com/hc/en-us/articles/50653656865293-Set-up-Enterprise-Managed-Authorization-EMA-for-Superhuman-Mail-in-Claude)**)

- Unblocked (see **[Unblocked’s documentation](https://docs.getunblocked.com/unblocked-mcp/enterprise-managed-authorization/claude-okta)**)

- Vercel (see **[Vercel’s documentation](https://vercel.com/docs/agent-resources/vercel-mcp#set-up-claude-auto-connect)**)

- Wispr Flow (see **[Wispr Flow’s documentation](https://docs.wisprflow.ai/articles/8390563607-auto-connect-wispr-flow-to-claude-for-your-organization)**)

- Zoom (see **[Zoom’s documentation](https://support.zoom.com/hc/en/article?id=zm_kb&sysparm_article=KB0089254)**)

Claude-issued auto-connect works with connectors whose provider supports it. These connectors currently support it: Amplitude, Apollo.io, Asana, Atlassian, AWS, ClickUp, Crossbeam, Datadog, Dropbox, Exa, Figma, Granola, HubSpot, Linear, Lucid, Mixpanel, Monday.com, Notion, PagerDuty (by request), Pendo, PostHog, Ramp, Semrush, Smartsheet, Statsig, Supabase, Superhuman Mail, Vercel, Wispr Flow, and Zoom.

Any MCP provider can add support for auto-connect. See **[Enterprise-Managed Authorization](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization)** for more details.

### Custom connectors

Auto-connect also works with custom connectors, including ones your organization builds for its own use. They don't need to be listed in the Connectors Directory.

Before you set up auto-connect for a custom connector, check that:

- The connector's developer has added support for auto-connect. See **[Enterprise Managed Auth for connectors](https://claude.com/docs/connectors/building/enterprise-managed-auth)**.

- The MCP server and its authorization server can both be reached over the public internet. Auto-connect doesn't work with MCP tunnels.

- The connector requires users to sign in.

Then add the connector in **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**, and set up auto-connect the same way as for any other connector.