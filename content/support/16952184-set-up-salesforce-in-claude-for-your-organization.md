# Set up Salesforce in Claude for your organization

Salesforce in Claude is a plugin built by Salesforce that brings your organization's Salesforce data and workflows into Claude. This article walks admins through enabling the plugin and connecting Salesforce for your organization.

For end-user instructions about how to use Salesforce in Claude, see **[Use Salesforce in Claude](https://support.claude.com/en/articles/16952186)**.

Salesforce in Claude is available on Team and Enterprise plans. It works in chat and Claude Cowork (web and desktop).

If your organization uses the beta, see **[Move from the beta](#h_e944dd5bdf)** below.

## What's included

Salesforce in Claude bundles:

- Skills built by Salesforce for sales, revenue, marketing, and B2B commerce teams. Each set needs the matching Salesforce license.

- The Salesforce connector. Users connect optional services, such as email or calendar, separately.

- A setup skill, `/configure`, that helps every user get started.

## Before you begin

You need:

- **Salesforce:** Enterprise Edition or higher, with Flex Credits, which you can get through Salesforce Foundations. Contact your Salesforce account executive if you need them.

- **Claude:** A Team or Enterprise plan, with Plugins (formerly Skills) and code execution and file creation turned on. Your Claude plan is separate from your Salesforce licenses.

## Step 1: Set up Salesforce (Salesforce admins)

Follow Salesforce's guide, **[Set Up Salesforce in Claude](https://help.salesforce.com/s/articleView?id=platform.set_up_salesforce_in_claude.htm&type=5)**, to:

1. Turn on Salesforce in Claude in Salesforce Go.

2. Give users the permissions they need.

3. Register Claude as an agent to set up the connection. This replaces the External Client App used in the beta.

4. Securely share the consumer key and consumer secret with an Owner of your Claude organization. Treat them like a password.

## Step 2: Add the plugin and connector (Claude admins)

You need Primary Owner or Owner access for the Claude organization to complete these steps.

### Add the plugin and connect Salesforce

1. Open the **[Salesforce plugin page](https://claude.ai/customize/plugins/id/a8c81f06-e5b9-4327-a57a-11c5fdf89b47%40anthropic-plugin-directory?via=directory)**, or click **Plugins** in the sidebar and search for "Salesforce."

2. Click "Add."

3. On the same page, click "Make available to org members." If your sidebar says **Customize**, open the plugin's **Connectors** tab and click "Add for your team" instead.

4. Enter the server URL. The standard production address is `https://api.salesforce.com/platform/mcp/v1/platform/headless`.

5. Enter the consumer key in the **OAuth Client ID** field and the consumer secret in the **OAuth Client Secret** field.

6. Click "Connect."

The Salesforce connector doesn't appear when you browse or search connectors. If you have a custom admin role or can't add it from the plugin page, use its **[direct link](https://claude.ai/directory/3506a031-fdd4-4a4e-9b6a-0af77a15efb2)**.

If your organization uses a Salesforce sandbox or signs in through My Domain, ask your Salesforce admin for the server URL for that address.

### Choose who gets the plugin

This setting doesn't add the connector, so complete the steps above too.

1. Go to **[Organization settings > Plugins](https://claude.ai/admin-settings/plugins)**. On the older layout, go to **Plugins & skills** and click the "Inventory" tab.

2. Find **Salesforce** and click the menu button at the end of its row.

3. Click "Default access" or "Set access."

4. Choose "Installed by default," "Available to install," or "Required." Learn more about **[controlling plugin distribution](https://support.claude.com/en/articles/13837433-manage-plugins-for-your-organization#h_cef6a5f497)**.

After that, each user signs in to Salesforce with their own account. Users can't connect until you add the connector.

## Step 3: Activate the Salesforce in Claude plugin (members of your organization)

After you complete steps 1 and 2, members of your organization can turn on and use the plugin.

If you’re a member of an organization and want to learn more about using the Salesforce in Claude plugin, see **[Use Salesforce in Claude](https://support.claude.com/en/articles/16952186)**.

## Move from the beta

Your beta setup doesn't carry over. Existing beta connections keep working until March 2027, and new beta setups are closed.

1. Complete steps 1 and 2 above. Tool restrictions don't move to the new connector, so set them again before users sign in.

2. Have users add the Salesforce plugin, sign in, and disconnect the beta connector.

3. Update anything that relies on the beta:

  1. Scheduled tasks and Slack, project, or agent setups that use the beta plugin may need the new plugin added.

  2. Saved artifacts that pull Salesforce data may stop loading once the beta connector is removed. Update them to use the new connector.

4. After everyone has moved, remove the **Sales Cloud** beta plugin and the **Salesforce - Beta** connector.

If Sales Cloud disappeared from your plugins, search for "Sales Cloud" on claude.ai and add it again. This works only for organizations approved for the beta.

## What Claude can see and do in Salesforce

Claude signs in as each user's own Salesforce account and sees only what that user's existing Salesforce permissions already allow. Salesforce admins can also control which actions Claude can take.

If a user chooses "Always allow" for a tool, Claude uses that tool to make changes without asking again, for any skill or request.

After a user activates a cadence, its auto-send email steps email everyone enrolled without asking again.