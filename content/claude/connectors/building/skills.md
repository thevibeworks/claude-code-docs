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

# Serve skills from your MCP server

> Serve skills from your MCP server to Claude with the Skills extension: capabilities, skill entries, frontmatter rules, limits, scanning, and testing.

Skills over MCP lets your MCP server give Claude [skills](https://claude.com/docs/skills/overview.md). It uses the MCP [Skills extension](https://modelcontextprotocol.io/extensions/skills/overview).

This page is for MCP server developers. Start with [Declare the Skills extension](#declare-the-skills-extension).

> [!NOTE]
>
> To use a server's skills, see [Use skills from MCP servers](https://code.claude.com/docs/en/mcp#use-skills-from-mcp-servers).

## Where your skills load

Your skills load in these apps:

* **Claude Code**: in the [supported setups](https://code.claude.com/docs/en/mcp#requirements-for-skills-from-mcp-servers). Skills from a connector added on claude.ai require v2.1.347 or later. Skills from other servers require v2.1.331 or later.
* **Chats in Claude**: from [connectors](https://claude.com/docs/connectors/getting-started.md), on the web and in the desktop and mobile apps, on Pro, Max, Ultra, Team, and Enterprise plans

These chats don't load skills:

* Chats outside the [unified Claude experience](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude), which combines chat and Cowork. If the message box offers a choice of **Chat** or **Cowork**, the account doesn't have it.
* Chats without a [supported model](https://code.claude.com/docs/en/mcp#where-mcp-skills-are-supported), and most chats with **Auto** selected in the model picker
* Chats in an organization with a compliance setting such as HIPAA

For members who sign in on a Team or Enterprise plan, the organization must [turn skills on](https://code.claude.com/docs/en/mcp#turn-on-skills-for-an-organization) before Claude can load them. Anthropic keeps skills off for some connectors. Claude can [ask the user](https://code.claude.com/docs/en/mcp#approvals-for-mcp-skills) before it loads a skill.

Chats and [Claude Code setups](https://code.claude.com/docs/en/mcp#where-mcp-skills-are-supported) that can't load skills can still get your tool list. If a tool does the same job as a skill, keep the tool in `tools/list`. Accept calls to it even when a request declares the extension.

## Declare the Skills extension

Serve [MCP revision 2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28) over Streamable HTTP, or over stdio for Claude Code. Keep answering `initialize` for the earlier revisions that you already serve. Add these members to your `server/discover` response. The example leaves out the response's other members:

```json theme={null}
{
  "supportedVersions": ["2026-07-28"],
  "capabilities": {
    "resources": {},
    "extensions": { "io.modelcontextprotocol/skills": {} }
  }
}
```

The TypeScript SDK (`@modelcontextprotocol/server` 2.5.0) can serve skills for you. It declares the extension, computes the digests, and answers `skills/list`, `skills/get`, and `resources/read`. To set it up, follow the [SDK's skills guide](https://ts.sdk.modelcontextprotocol.io/v2/servers/skills).

Serve with `createMcpHandler` or `serveStdio`. If you call `server.connect()` with a Streamable HTTP or stdio transport, your server refuses `server/discover`, and Claude lists no skills.

The Python SDK (`mcp` 2.3.0) has no skills helper, so add the methods with its `Extension` class.

Include `resultType: "complete"`, an integer `ttlMs`, and `cacheScope` (`"public"` or `"private"`) in these results:

* **`skills/list`**: return one entry per skill in `skills`
* **`skills/get`**: return the current entry for `params.uri` in `skill`. For a connector, each load needs this call.
* **`resources/read`**: return one `contents` item with the requested `uri` and `text` or `blob`

Declare the extension and answer these methods even when a request's client capabilities don't name it. Claude Code v2.1.332 or later names it on `skills/list` and `skills/get`.

Claude Code also calls `resources/list`, where an empty list is enough.

## List your skills

Each `skills/list` entry describes one skill:

```json theme={null}
{
  "uri": "skill://pdf/SKILL.md",
  "frontmatter": { "name": "pdf", "description": "Fill PDF forms" },
  "resources": [
    {
      "uri": "skill://pdf/SKILL.md",
      "digest": "sha256:ee6024f82b2b67a88a67e49b6a8e90d82ce5084f5e5df5cb26c7a3c6d392b3ae",
      "size": 89
    }
  ]
}
```

Follow these rules for each entry:

* **`uri`**: the address of `SKILL.md`. Claude compares exact strings.
* **`frontmatter.name`**: 1 to 64 lowercase letters, digits, and single inner hyphens, matching the last folder in `uri`. Don't use `anthropic-skills`. The name is reserved, and Claude can hide all your skills if one has it.
* **`resources`**: each file in the skill's folder once, including `SKILL.md`, with a `uri` such as `skill://pdf/templates/form.md`. Don't send `"dynamic"`.
* **`digest` and `size`**: `sha256:` with 64 lowercase hex digits, and the byte count

Claude uses a loaded skill's file only if you listed it and its bytes match. In `SKILL.md`, name other files with plain relative paths, such as `templates/form.md`.

### Write the frontmatter

The entry's `frontmatter` must have the same fields and values as `SKILL.md`. In that file, follow these rules:

* **Types**: quote text that YAML can retype, such as `"yes"`, `"12:30"`, or `"0755"`
* **Characters**: leave out YAML anchors, and keep `---` out of values. Put a space after `&`, unless it's inside a word such as `R&D`.
* **Ignored fields**: Claude ignores fields such as `allowed-tools`, `hooks`, and `model`. Keep them in the entry anyway.

## Limits on skills

Stay within these limits:

* **List**: 100 skills and 512 KiB per server
* **Skill**: 512 files and 16 MiB
* **`SKILL.md`**: 1 MB, with 32 KiB of frontmatter as JSON

### Limits on scanned skills

Anthropic [scans skills](https://code.claude.com/docs/en/mcp#safety-of-mcp-skills) from [directory](https://claude.com/docs/connectors/directory.md) connectors, and from custom connectors in Enterprise organizations that have security scanning turned on. When you change, add, or remove a file, the skill gets a new version. When Claude tries to load that version, the scan starts and fetches the listed files from your server. Claude can't load the version until the scan finishes, and the scan can block it. A scan can take several minutes.

Keep scanned skills within these limits:

* **Time**: return all the listed files in less than 55 seconds in total
* **Files**: leave out archives, compiled or minified code, and system files such as `.DS_Store`
* **Paths**: 400 bytes and 10 segments, including the skill's folder. Use letters, digits, `.`, `-`, and `_`.

## Test your skills

For a server that you add directly, such as with `claude mcp add`, Claude Code skips the [32 KiB frontmatter limit](#limits-on-skills) and the [limits on scanned skills](#limits-on-scanned-skills). Claude also skips the limits on scanned skills for a custom connector, unless your Enterprise organization has security scanning turned on. Check both sets of limits yourself.

After a connector starts to serve revision 2026-07-28, its skills can take a day to show. A changed list can take hours to show in chats.

**1. Add your server**

In your terminal, run these commands with your server's URL:

```bash theme={null}
claude mcp add --transport http docs https://mcp.example.com/mcp
claude --debug=mcp
```

**2. Check the list**

At the Claude Code prompt, enter `/mcp`, select **docs**, and look for **Protocol** 2026-07-28 and **View skills**. The [debug log](https://code.claude.com/docs/en/debug-your-config#check-mcp-servers) names dropped entries.

**3. Load a skill**

At the Claude Code prompt, enter `/docs:<skill>`. A failed check names the size, checksum (`digest`), or header (frontmatter). After a fix or an edit, restart your server. Then enter `/mcp`, select **docs**, and select **Reconnect**.

**4. Test as a connector**

[Add a custom connector](https://claude.com/docs/connectors/building/testing.md#test-in-claude-as-a-custom-connector), start a new [chat that loads skills](#where-your-skills-load), and ask Claude to use the skill. Allow the skill if Claude asks. Your server receives `skills/get`.

## Next steps

* [Troubleshoot MCP skills](https://code.claude.com/docs/en/mcp#troubleshoot-mcp-skills): find the cause when your skills don't show or don't load
* [Create custom skills](https://claude.com/docs/skills/how-to.md): write the `SKILL.md` file and its resources
