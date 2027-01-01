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

# Track usage with tags (beta)

> Define tags that users fill in on projects, chats, and sessions in Claude Desktop on 3P, and see what work costs in your collector or at your gateway

A tag is a label that you define and users fill in, so that you can see what work costs. For example, an organization that bills its work to clients can define a `client` tag. Users fill in the tag on a project and, if you allow it, on a single chat or session. Your [collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) receives the value with the usage of that work, and you can also send the value to your model provider in a request header.

Tags require Claude Desktop 18.57950.1 or later. Tags on chats, sessions, and scheduled tasks require Claude Desktop 19.28495.1 or later. Tags on Code sessions over SSH or in WSL, and `header`, do too. Earlier versions ignore `chatsAndSessions` and `header`.

## Define tags

Define the tags in the [`usageTags`](https://claude.com/docs/third-party/claude-desktop/configuration#usagetags) setting:

```json theme={null}
{
  "usageTags": [
    {
      "name": "client",
      "required": true,
      "chatsAndSessions": "required",
      "header": "X-Client"
    },
    {
      "name": "team",
      "values": ["Audit", "Tax"],
      "chatsAndSessions": "optional"
    }
  ]
}
```

Each tag takes these fields:

| Field | Description |
| - | - |
| `name` | The tag's name: up to 64 letters, digits, dots, hyphens, and underscores. |
| `values` | Optional. The values that users can choose from. Without this field, users type any text. |
| `required` | Optional. When `true`, users must fill in the tag to create a project. |
| `chatsAndSessions` | Optional. Whether users can add the tag to chats, sessions, and scheduled tasks that aren't in a project: `off` (the default), `optional`, or `required`. |
| `header` | Optional. The name of a request header that carries the tag's value to your model provider: up to 64 letters, digits, hyphens, and underscores. Claude Desktop ignores a tag whose `header` has any other character. [Don't name a header that carries a credential](#see-cost-by-tag-at-your-gateway-or-provider). |

A tag can have up to 1,000 values of up to 80 characters each. In Claude Desktop 20.10192.0 or later, you can type the values in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), one per line, or add them from a file with **Import CSV**.

With `chatsAndSessions` set to `required`, the first message waits until the tag has a value, and so does the creation of a scheduled task. That setting isn't a guarantee: for example, a scheduled task that already exists doesn't ask, so usage without the tag can still reach your collector.

## Where users fill in tags

Users fill in tags in these places:

* **A project**: when they create it, and in the **Tags** section of [the project's page](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-page-of-a-project). Everything in the project gets the project's tags, and can't have others.
* **A chat or session**: in the **+** menu, under **Tags**. To change a tag later, users select it in the title bar. The change applies from their next message, or from a later one if Claude is still working. The tags of a Code session can't be changed after it starts.
* **A scheduled task**: in its form. Each run gets the task's tags. A task that Claude schedules gets the tags of the chat or session that made it.

A new chat, session, or scheduled task starts with the values that the user last chose on that computer. Quick Entry uses the same values and doesn't show them.

## See cost by tag in your collector

After you [set up the export](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#set-up-the-export), your collector receives each value as an attribute named `claude.project.` followed by the tag's name, for example `claude.project.client`, whether the tag is on a project, a chat, or a session. To see the cost by client, sum the `claude_code.cost.usage` metric by `claude.project.client`.

A Code session can also get tags from a project, depending on where it runs:

* **On the user's computer, in a folder that belongs to one project with tags**: the attribute is also on the session's telemetry. An archived project gives none.
* **In a folder that belongs to two projects**: in Claude Desktop 20.12914.0 or later, the session gets the tags of the project whose folder is nearest, or neither project's tags if both projects have the same folder. In earlier versions, the session gets neither project's tags.
* **Over SSH or in WSL**: the session gets only its own tags

## See cost by tag at your gateway or provider

Give the tag a `header`. Each model request of a tagged chat, task, or Code session then carries the value, for example `X-Client: Acme`, with or without a collector.

* **Encoding**: Claude Desktop percent-encodes characters outside printable ASCII, so `Zürich` arrives as `Z%C3%BCrich`.
* **Same name elsewhere**: the tag's header replaces a header of the same name from [`inferenceCustomHeaders`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencecustomheaders) or a credential helper. A request without the tag keeps that header.
* **No header**: a Code session that a [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts doesn't send the header.
* **Trust**: the header holds what the user chose, so don't grant access by it, and don't name a header that carries a credential, such as `Authorization`.
