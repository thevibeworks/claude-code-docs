# Get started with Claude Data

Claude Data turns questions about your company’s data into dashboards, data stories, narrated short videos, and letters. Connect a data warehouse or another app, ask a question in plain language, and Claude writes the queries and builds the result.

This guide covers connecting your data, creating and refining your work, and sharing it. Claude Data was previously called Claude Dashboards, and dashboards you’ve already made keep working.

Claude Data is available on Pro, Max, Ultra, Team, and Enterprise plans. It's on by default on Team plans and for most Enterprise organizations. Certified queries and live sharing are available on Team and Enterprise plans, and both are on by default on Team plans. On Enterprise plans, live sharing is off by default, and certified queries turn on by default for most organizations on January 6, 2027, unless an owner has already saved a setting. For organizations with customer-managed encryption keys (CMEK) or organization-wide zero data retention (ZDR), certified queries stay off until an owner turns them on. Claude Data isn't available to organizations with a hybrid deployment.

## How Claude Data works

Claude writes a query for the data each chart needs and runs it against your data source. Each chart shows its query, so you can see exactly what it’s counting, along with when its data was last refreshed.

Dashboards are one format you can make. You can also ask for:

- **Scrollyteller:** Scrolling stories built from your numbers

- **Visual short:** Short videos that walk through your numbers

- **Visual analysis:** Written summaries of your numbers

Dashboards are made for quick, exploratory questions, like how this week’s signups compare with last month’s. When a question needs deeper analysis, send the dashboard to another tool and continue there.

Everything you create is saved in the **Artifacts** tab. Learn more about **[artifacts and how to use them](https://support.claude.com/en/articles/17153992)**.

## Connect your data

Before you create anything, connect the data you want to ask about:

- **A data warehouse:** Connect your company’s data platform, such as Amazon Redshift, BigQuery, ClickHouse, Databricks, or Snowflake.

- **Other apps you’ve connected to Claude:** For example, ask for a dashboard of your Salesforce opportunities.

Learn more about **[connecting your apps to Claude](https://support.claude.com/en/articles/11176164)**.

## Create with Claude Data

### From a chat

Ask Claude in any chat. For example:

- "Build a dashboard of this quarter’s revenue by region."

- "Show weekly signups for the last six months, split by plan."

- "Turn this quarter’s revenue numbers into a data story."

### From the Artifacts tab

1. Go to the **Artifacts** tab. If you see your library instead, open it and select "Artifacts" if you see tabs. If there are no templates on the page, click "New" in the top right. If you don't see **Data** in the menu, select "More templates" or "More."

2. Select "Data."

3. Describe what you want to make.

### Tips for better results

Say what you want to know, not just what to chart. "How do this month’s signups by channel compare with last month’s?" gets you further than "a signups chart." If the data lives in a specific table or app, name it.

### Refine your work

- **Ask Claude:** Ask for changes in the chat, like "Add a filter for region" or "Change this to a weekly view."

- **Edit directly:** Click a title, caption, or chart to change it yourself, without asking Claude.

- **Check the query:** Open a chart’s query to see how Claude got the number. If it isn’t counting what you meant, tell Claude what to change.

### Restore an earlier version

Version history shows earlier versions. Edits you make directly appear there too.

1. Open the dashboard and open its version history.

2. Select a version to preview it. The preview is read-only and doesn’t change the dashboard.

3. Click "Restore."

The dashboard returns to that version for everyone who opens it, and the restore appears as its own entry in version history. People with view-only access can’t edit a dashboard or restore a version.

### How data refreshes

Claude refreshes a dashboard's data when someone opens it and the data is due for a refresh. It doesn't refresh on a schedule, but **Refresh data** intelligently re-queries for data based on specified interval and user access patterns.

## Use certified queries

Certified queries are the official queries your data team has approved. Claude can reuse them when it builds new dashboards. Charts built on certified queries carry a badge. To check a number, click it or open the data sidebar.

People with permission to certify can certify a query on any connector, including dbt, Looker, or Cube.  To certify queries, you need write access to the Data artifact and permission to manage the plugin marketplace that stores them. By default, Owners and Primary Owners can manage marketplaces. On Enterprise plans, so can users with a custom role that has Libraries set to "Can manage." To let other people certify without giving them control of your other plugins, store your certified queries in their own marketplace. Then give those people the Marketplace manager role for that marketplace (Enterprise plans only).

**To certify a query:**

1. Open a chart’s query and edit it.

2. Turn on "Certify query."

3. Add any instructions for Claude in "Additional context."

4. Click "Test."

5. Click "Publish."

The query shows as certified after a check finishes.

**Note:** If you have permission to certify, publishing your changes updates the certified query. If you don’t, you can still save your changes, but your version won’t have the certified badge. To remove a certification yourself, turn off "Certify query" and click "Save." Dashboards that use that query lose their certified badge.

Certifying a query doesn't grant access to its data. A query still runs with the viewer's connector, or with the sharer's if live sharing is on.

If your plugin syncs from a repository, editors propose queries in a pull request. Synced plugins aren't available to every organization yet.

### Queries certified by a connector

Some tools mark their own metrics as verified. If a connector returns that mark with the results, the query shows "Certified in" and the tool's name, along with who verified it and when, if the tool says. No one in your organization has to certify it. The mark shows only on the dashboard and isn't saved to your certified queries.

## Share and send your work

Everything you make in Claude Data starts private to you. To share it, open it and click "Share." They can also be shared outside your organization. Learn more about **[sharing artifacts](https://support.claude.com/en/articles/9547008)**.

## Share live results with your organization

Without live sharing, a shared dashboard loads its data with each person's own connections. With live sharing, people in your organization can see results from yours, including saved results. A dashboard runs the queries the sharer approved, using the sharer's access, so viewers don't need their own connectors.

To turn on live sharing, open **Sources**, open a connector's menu, select "Your access," review the queries, and select "Share access." When you add or change a shared query on the page, you're asked again.

**Important:** Live sharing runs on your access to the data source. Before you share this way, keep in mind:

- Viewers in your organization can see everything a shared query returns, even if it isn't on the page or they can't open it at the source.

- Viewers can change a query's parameters, and it runs with your access.

- If you chose "Always allow" in chat, Claude can update your share without asking.

- Shared queries can include tools that change data. Where you can, share from a read-only role.

- People outside your organization don't see shared results.

- Any editor can stop sharing by selecting "Their access." Sharing pauses if you lose access or go 90 days without opening the artifact.

## Usage

Claude Data counts toward your plan’s usage limits, like the rest of your work with Claude. Learn more about **[how usage and length limits work](https://support.claude.com/en/articles/11647753)**.

## Turn on Claude Data for your organization

This section is for Owners and Primary Owners on Team and Enterprise plans.

Owners manage Claude Data in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**, under **Templates**. Certified queries and live sharing are in **Organization settings > Artifacts > Data**. On Enterprise plans, owners can limit Claude Data to specific groups with custom roles. Learn more in the **[Artifacts admin guide for Team and Enterprise plans](https://support.claude.com/en/articles/16994751)**.