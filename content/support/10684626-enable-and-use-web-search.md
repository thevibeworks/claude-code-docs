# Enable and use web search

You can have Claude search the internet to provide you with up-to-date information and insights. Web search isn't available with Claude Opus 3.

Web search expands Claude's knowledge with real-time data, helping you make better-informed decisions with current information.

**On Team and Enterprise plans:**

Web search is on by default for most new Team and Enterprise plans. On January 15, 2027, it turns on for most existing Enterprise plans where an owner hasn't saved a web search setting. To keep it off, an owner can select "Keep disabled" before that date. Organizations with HIPAA or customer-managed encryption keys (CMEK), and those on K-12 programs, aren't affected.

On older Team plans, web search stays off until an owner turns it on. Owners can turn it on or off at any time in **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

Once web search is on for your organization, any member of the organization can switch it on while starting a chat by clicking the "+" button in the lower left corner of the chat window and selecting "Web search." Users can toggle this off for chats that don't require web search capabilities.

**Note:** If you have the new Claude experience, there's no web search toggle. Claude searches the web when it helps.

## Enable web search in a chat

1. Click on the “+” button in the lower left corner of the chat window.

2. Find "Web search” in the dropdown and click on it.

3. A checkmark will appear next to “Web search” when it’s enabled.

You can disable the feature at any time by clicking “Web search” again.

On Claude for iOS, turn web search on or off in **Settings > Capabilities**. On Claude for Android, tap “+” (then “More” if you don't see it) and tap “Web search.”

## How web search works

When you ask about topics that benefit from current information, Claude invokes a search tool to inform and ground its generated responses with content from the live web. Every response includes citations, so you can easily verify sources yourself.

### During a search

When Claude searches the web:

1. You'll see an indicator that Claude is searching the web.

2. Claude processes multiple sources to find relevant content.

3. Claude provides a conversational response that includes:

  - Direct citations to sources

  - Source links for further reading

  - Relevant quotes when appropriate

### Web fetch and direct links

When “Web search” is toggled on, Claude can also retrieve content directly from web pages when provided with specific URLs. This feature, called web fetch, allows Claude to access and analyze the full content of articles, blog posts, and other web pages you want to discuss.

**Important note for free Claude accounts:** When you provide Claude with a direct link to a long article or document and ask it to analyze or summarize the contents, the entire article is retrieved into Claude's context window. This can consume a significant portion of your usage limit, especially for lengthy content. For example, asking Claude to summarize a 10,000-word article will use substantially more of your context window than a regular web search query.

## Image results

When web search is enabled, Claude can also search for and display images directly in your conversation. You don't need to enable a separate setting—image results are part of web search.

For example, you might ask Claude to:

- Show you what a recipe looks like before you start cooking

- Find photos of a product you're considering

- Help identify a plant, insect, or object by searching for visual matches

- Compare what similar items look like side by side

Claude selects images from web search results, powered by Bing, and displays them alongside its text response. Each image includes a source link so you can visit the original page for more details.

Image search is powered by Bing (**[Microsoft Privacy Statement](https://www.microsoft.com/en-us/privacy/privacystatement)**).

Claude can also display interactive content in search results. For more detailed information, see here: **[Visual and interactive content](https://support.claude.com/en/articles/13641943-visual-responses-and-interactive-widgets)**.

## Manage usage on free Claude accounts

As a free user, you have usage limits that reset every five hours. Since web search and fetch both contribute to these limits, here are some tips to make the most of your capacity:

- **Be mindful of direct links:** Before asking Claude to analyze a long article via its URL, consider whether you need the full analysis or just key points.

- **Toggle web search off when not needed:** If you're having a conversation that doesn't require current information, disable web search to conserve your usage.

- **Use web search strategically:** Focus on queries where up-to-date information is essential.

To disable web search and conserve your capacity:

1. Click on the “+” button in the lower left corner of the chat window.

2. Find "Web search” in the dropdown and click on it.

3. The checkmark next to “Web search” will disappear when it’s disabled.

You can re-enable it anytime you need current information.

## Tips for effective use

1. **Ask about recent information**: If you ask questions like "Are there any upcoming meteor showers?" or "What are the latest developments in quantum computing?", Claude will search the web for current data.

2. **Specify in your prompt:**

  - If you want to ensure that Claude uses web search, include "Search the web" or "Use web search" in your prompt to Claude.

  - You can also instruct Claude not to use web search in the prompt.

3. **Request multiple sources**: Claude can gather and synthesize information from various sources to give you a comprehensive view.

4. **Verify important information**: While Claude strives for accuracy:

  - Cross-reference cited sources to understand the full picture.

  - Use authoritative sources for critical decisions.

## Limitations

- Search availability may vary based on connectivity.

- Occasionally, website links may not function.

- Claude may use your location (inferred from your IP address) when responding to a request for localized results.

- Search times may vary based on query complexity.

- Usage of web search and web fetch counts toward your usage limits.

## Support

- For web search questions or support, please visit our **[Online Safety Contacts](https://support.claude.com/en/articles/11174660-online-safety-contacts)** page.

- For content removal requests, please visit our **[Report, block, and remove content from Claude](https://support.claude.com/en/articles/10684638)** page.