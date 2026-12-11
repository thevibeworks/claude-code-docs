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

# Connectors directory

> Browse verified and community MCP connectors in the Connectors Directory, one catalog for claude.ai, Claude Desktop, mobile, Claude Code, and Cowork

The Connectors Directory is a catalog of [MCP](https://claude.com/docs/connectors/building/mcp.md) servers that work across all Claude products: claude.ai, Claude Desktop, Claude Mobile, Claude Code, and Cowork.

The directory contains both verified connectors and community connectors. Verification isn't a security audit. [Connector verification](https://claude.com/docs/connectors/verification.md) explains what each label means.

> [!NOTE]
>
> All connectors in the directory are subject to the [Anthropic Software Directory Policy](https://support.claude.com/en/articles/13145358-anthropic-software-directory-policy) and the [Anthropic Software Directory Terms](https://support.claude.com/en/articles/13145338-anthropic-software-directory-terms).

## Understand how the directory works

* The same catalog serves claude.ai, Cowork, Desktop, mobile, and Claude Code
* Directory connectors are eligible for **Suggested Connectors**, which are in-chat recommendations shown when relevant to the user's task. Every directory entry is included automatically
* Ranking is usage-based, similar to other app stores
* No domain-ownership proof (DNS or `.well-known`) is required. That requirement applies only to the open MCP Registry, not the Anthropic Directory
* The help-docs link shown in the in-product connector setup flow is not partner-customizable

Directory connectors and custom connectors run on the same infrastructure. See [directory vs custom](https://claude.com/docs/connectors/building/directory-vs-custom.md).

## Browse the directory

Access the Connectors Directory through:

* **[claude.ai/customize/connectors](https://claude.ai/customize/connectors)** for your own account
* **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)** for Team and Enterprise Owners

On Team and Enterprise plans, an Owner adds a connector for the organization, and members then connect with their own account. On Enterprise plans, a member whose custom role includes managing the organization's libraries can add one too.

## Request a connector on a Team plan

On Claude Team plans, members who do not have permission to enable connectors see a **Request** button on each directory connector instead of a connect action. Selecting **Request** sends the request to your organization's Owners. The button changes to **Requested** while the request is pending.

If you are an Owner on a Team plan, member requests appear in two places:

* **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)** shows a **Requested by your team** section above the connector list
* The **Requests** tab under [**Notifications**](https://claude.ai/admin-settings/notifications?tab=requests) in **Organization settings** lists each requested connector

From either location you can enable the connector for your organization or dismiss the request. Claude shows the requesting member the outcome the next time they open the connectors directory.

## How Claude suggests connectors

Claude can suggest a connector when your request needs an app or service, whether or not you've connected it. In chat on [Team and Enterprise plans](https://claude.com/pricing), Claude suggests connectors from the ones your organization has added. To get one your organization hasn't added, see [Request a connector on a Team plan](#request-a-connector-on-a-team-plan).

You don't need to name the connector, unless it's for shopping. For example, if you ask Claude to find a trail to hike this weekend, Claude can suggest a connector for a trail-finding app.

Claude doesn't take payment to recommend any connected app. There are no sponsored rankings, no paid placements, and no advertising.

### When Claude asks you to choose a connector

Claude can ask you to choose before it uses some connectors, such as those for music, restaurant booking, and rides. When it asks, you see the connectors that fit your request, and Claude waits for your choice even if you've already connected one of them. Claude can skip that step when you name the connector, have used it for that kind of request before, or have told Claude to use it.

Claude can use other connectors you've connected without asking you to choose.

### Turn off connector suggestions

To stop Claude from searching the directory for connectors to suggest, go to [**Settings > Capabilities**](https://claude.ai/settings/capabilities) on claude.ai or in the Claude desktop app, and turn off the **Connector search** toggle. The toggle is on by default. Your connectors stay connected when you turn it off. In new chats, Claude also stops [asking you to choose a connector](#when-claude-asks-you-to-choose-a-connector). To get suggestions in new chats, turn the **Connector search** toggle back on.

To stop Claude from using a connector in a conversation, see [Use the connector in a conversation](https://claude.com/docs/connectors/getting-started.md#use-the-connector-in-a-conversation). To sign Claude out of the service or set which tools need your approval, see [Manage or disconnect a connector](https://claude.com/docs/connectors/getting-started.md#manage-or-disconnect-a-connector).

## Recognize when a connector's endpoint changes

Occasionally a provider updates the endpoint URL behind its directory listing, for example moving a server from `https://mcp.example.com/sse` to `https://mcp.example.com/mcp`. This is a routine change on the provider's side. Here is what you may notice in Claude:

* **Your existing connection keeps working.** Connectors you added before the change keep using the endpoint they were installed with, and your authentication is unaffected
* **It appears as a custom connector.** Because your connector no longer matches the updated directory listing, it's labeled as custom instead of showing as a named directory connector
* **The directory listing shows as not installed.** Adding the connector from the directory again without removing the original gives you two connections: your original one and a new one on the updated endpoint

To move to the new endpoint, remove the connector and re-add it from the directory. Claude prompts you to authenticate with the service again.

## Submit to the directory

Organizations can submit their MCP servers for review and inclusion in the directory:

**1. Review the submission guidelines**

Review the [submission guidelines](https://claude.com/docs/connectors/building/submission.md).

**2. Meet the standards**

Ensure your server meets security and compatibility standards.

**3. Submit in the developer portal**

Submit through the developer portal at [claude.ai/directory/manage](https://claude.ai/directory/manage).

Anyone on a paid Claude plan can submit, and on Team and Enterprise an Owner submits; see [who can submit to the directory](https://claude.com/docs/directory/publish.md#confirm-you-can-submit-to-the-directory) for the role and organization requirements. After publication, the same dashboard shows your server's health and usage; see [Manage your directory listing](https://claude.com/docs/connectors/building/managing-your-listing.md).

## Next steps

* [Connector verification](https://claude.com/docs/connectors/verification.md): what the Verified and Community labels mean
* [Get started with connectors](https://claude.com/docs/connectors/getting-started.md): set up a connector and use it in conversations
* [Build an MCP server for Claude](https://claude.com/docs/connectors/building/index.md): create your own MCP server
