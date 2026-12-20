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

# Ask the user for input with MCP elicitation

> MCP elicitation in Claude: where Claude shows form and link requests from your connector, the specification version to target, and the limits.

Elicitation is the part of the Model Context Protocol (MCP) that lets your server ask the person using Claude for input during a tool call. A request is either a form, which Claude builds from a schema you send, or a link, which the person opens in their browser.

This page is for developers whose remote MCP server needs something the person has to supply. To send a request and handle the answer safely, follow [Elicitation](https://modelcontextprotocol.io/specification/2026-07-28/client/elicitation) and [multi round-trip requests](https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/mrtr) in the MCP specification. Then design for what is specific to Claude. Everything here applies to specification version 2026-07-28.

> [!NOTE]
>
> If you want people to sign in to your own server, see [Authentication for connectors](https://claude.com/docs/connectors/building/authentication.md).

## Specification version to target

Target specification version [2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28/changelog), and keep serving older versions from the same endpoint. Some Claude connections use the older `initialize` handshake without asking first, and a server that speaks 2026-07-28 alone can't answer them.

* **How Claude picks the version**: Claude asks your server which versions it supports with [`server/discover`](https://modelcontextprotocol.io/specification/2026-07-28/server/discover). Answer within a second or two and list `2026-07-28` in `supportedVersions`. Otherwise, Claude uses `initialize`
* **What older versions get**: on 2025-11-25 and earlier, don't rely on forms or links in Claude
* **SDK**: `@modelcontextprotocol/sdk` 1.x, which [Build your first MCP server for Claude](https://claude.com/docs/connectors/building/quickstart.md) installs, stops at 2025-11-25. Use `@modelcontextprotocol/server` 2.x or Python `mcp` 2.x

## Check what each call declares

On specification version 2026-07-28, Claude states on each call which kinds of request it can take, in `params._meta["io.modelcontextprotocol/clientCapabilities"]`. Read it on every `tools/call`, because it can change from one call to the next. If a call declares no `elicitation`, don't ask. Return an ordinary result that says what's missing.

The capability tells you when not to ask. It doesn't promise that a person sees the request, as [Where Claude shows elicitation requests](#where-claude-shows-elicitation-requests) explains.

## Choose between a form and a link

> [!WARNING]
>
> Use a link for anything secret, such as a password or an API key. The MCP specification forbids secrets in a form, and in a chat conversation Claude doesn't mask form fields on screen.

### Design a form request

In a chat conversation, Claude shows the field types that the [specification](https://modelcontextprotocol.io/specification/2026-07-28/client/elicitation) allows. Design for these behaviors in a chat conversation:

* **Checks**: validate every answer on your server. Claude checks `required`, lengths, ranges, item counts, choices, and string formats before it sends an answer
* **Answers**: Claude can leave an empty optional field out of `content`. If the person clears a text field's default, the field can come back as an empty string. An unticked checkbox can come back `false`. Treat `false` and a missing boolean as no. Don't put a boolean field in `required`, because Claude doesn't treat it the same way everywhere
* **Other types**: Claude can refuse a form with a type or string format that the specification doesn't allow, nested objects included, and the tool call can then fail

### Design a link request

In a chat conversation, Claude shows the URL before the person opens the link. Build the request to these rules:

* **Address**: use `https`, no user name or password, and an ASCII host name with no label that starts with `xn--`
* **Destination**: don't link to an Anthropic site. In a chat conversation, Claude refuses links to claude.ai, claude.com, and some other Anthropic sites
* **Waiting**: when the person continues, Claude sends the tool call again. If the work on your page isn't complete, return a tool error (a result with `isError: true`) that says what is missing. Don't return the same link request again, because the person then sees an identical request with no explanation. An `input_required` result with no `inputRequests` and no [upload targets](https://claude.com/docs/connectors/building/files.md#return-an-upload-target) isn't a way to wait, because Claude calls again at once and each call uses up a [round](#design-within-the-elicitation-limits)

In a chat conversation, when Claude refuses a link, the person can decline but not continue.

## Where Claude shows elicitation requests

On specification version 2026-07-28, Claude shows forms and links from a remote MCP server in these places:

* Chat conversations in claude.ai on the web and in the Claude desktop and mobile apps, when the call [declares `elicitation`](#check-what-each-call-declares)
* Interactive Claude Code sessions in the terminal and local sessions in the Code tab of the Claude desktop app, for servers [added to Claude Code directly](https://code.claude.com/docs/en/mcp#installing-mcp-servers)
* Local sessions in the Code tab of the Claude desktop app, for servers added to Claude as connectors, when the call declares `elicitation`
* The [Claude Code extension for VS Code](https://code.claude.com/docs/en/vs-code), version 2.1.346 or later&#x20;
* [Claude Code on the web](https://code.claude.com/docs/en/claude-code-on-the-web) at claude.ai/code, for the person who owns the cloud session and has it open
* Cloud sessions in the Code tab of the Claude mobile apps, for the person who owns the session and has it open, if the session runs on infrastructure that Anthropic manages. Don't expect `accept` there for a form with a `date`, `date-time`, or multi-select field. Plan for `decline`, `cancel`, or no second call. The [form and time limits for Claude Code on the web](#elicitation-requests-in-claude-code-on-the-web) apply there too. In the Android app, a cloud session doesn't always show a form or link, so test your request at claude.ai/code
* Threads in [Claude Code projects](https://code.claude.com/docs/en/claude-projects) on the web and in the Claude desktop app, for the person who owns the project and has the thread open, if the thread runs on infrastructure that Anthropic manages. The [form and time limits for Claude Code on the web](#elicitation-requests-in-claude-code-on-the-web) apply there too

Older versions of the mobile apps don't always show a request, so update the app before you test there.

Don't expect these requests in Cowork where it's separate from chat. In non-interactive mode (`claude -p`) and in scheduled or unattended runs, nobody is there to answer. For cloud sessions in the desktop app's Code tab, see [Answer an elicitation request in a cloud session](https://code.claude.com/docs/en/mcp#answer-an-elicitation-request-in-a-cloud-session).

Claude can't always show a request. Your server then sees one of these:

* No `elicitation` capability on the call
* `cancel` or `decline` at once
* `cancel` when the tool call times out
* No second call

Claude can also cancel a request without showing it when earlier requests went unanswered while Claude answered the same message from the person.

After `cancel`, return an ordinary result that says the request wasn't answered, so that Claude can tell the person.

### Elicitation requests in Claude Code on the web

Claude Code on the web differs from a chat conversation, for example in these ways:

* **Forms**: use only the field types, string formats, and schema keywords that the specification allows, and keep to 64 fields and 256 options in a choice. Claude Code on the web can refuse a form that breaks one of these rules
* **Time to answer**: plan for 60 seconds from the start of the tool call, for all requests in the call together. Claude can wait longer, so accept an answer and its `requestState` for at least four minutes after you send a request

## Design within the elicitation limits

One [`input_required`](https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/mrtr) result and the call that answers it make a round.

The table shows the limits on a request in a chat conversation and what happens past each one.

| Limit | Value in chat | Past the limit |
| - | - | - |
| Time to answer | Plan for 90 seconds | Claude withdraws the request, and your server gets `cancel` or no second call |
| Rounds in one tool call | Keep to nine | The call can fail |
| Requests in one result | Keep to four | Claude can cancel the extra requests or reject the result |
| Requests in one tool call, all rounds together | Keep to 10 | Claude can cancel further requests without showing them |
| Size of one result, with `requestState` | Keep it under 32 KiB | Claude can cancel the request without showing it, or the call can fail |
| Fields in a form | Keep to 64 | Claude can refuse the form or drop the extra fields |
| Length of `message` | Keep to 4,000 characters, shown as one paragraph of plain text | Claude can cut the rest |
| Length of a link | Keep to 8 KiB | Claude refuses the link |

The longest time to answer differs between chat conversations, from about 90 seconds to a little under four minutes. Some conversations have a limit for each answer. Others have a limit on the whole tool call, counted from the start of the call, or have both limits. Your server can't tell which applies, so send requests early in the call, and accept an answer and its `requestState` for at least four minutes after you send a request.

## Next steps

* [Test your connector](https://claude.com/docs/connectors/building/testing.md): add your server to Claude as a custom connector and watch a real call
