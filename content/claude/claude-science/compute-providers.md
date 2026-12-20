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

# Compute providers in the Claude Science desktop app

> How the Claude Science desktop app uses Modal and model servers you connect: billing, tokens, and workspace limits.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

The Claude Science desktop app can run jobs on Modal using a Modal account you own and control. You connect your account, jobs run on it, and Modal bills you directly. Anthropic doesn't provide or bill compute and never sees a payment method.

## Connecting Modal

In Settings > Compute > **Cloud providers**, click Connect on the Modal card. If you've signed in with the Modal CLI (`modal token new`), the app reads `~/.modal.toml` automatically; click Check again after the file exists. Alternatively, paste a **Token ID** and **Token secret** in Settings > Credentials, under Modal. Tokens you paste are stored encrypted on your computer. With your approval, code that Claude writes can receive your Modal token itself.

### Workspace restrictions set by your organization

On Team and Enterprise plans, your organization's admin can limit Modal to specific workspaces. When Claude uses your Modal token, the app checks the workspace that Modal reports for that token, not the label in your `~/.modal.toml`. If that workspace isn't on your organization's list, the app tells you that this Modal workspace is not allowed by your admin, and Claude can't run jobs there until you connect a token from an allowed workspace. Your admin can also turn Modal on or off for the organization (see [Modal](https://claude.com/docs/claude-science/admin-controls.md#modal)).

If your organization manages the network allowlist, set **Network restrictions** on the Modal page under **Settings** > **Compute** to **Allowlist** or **No network** before you run jobs. Jobs from a Modal setup with unrestricted network access are refused while your organization manages the list (see [Network allowlist](https://claude.com/docs/claude-science/admin-controls.md#network-allowlist)).

## Running cloud jobs

Input files are limited to 1 GiB per submit. For larger inputs that are online, Claude can download them to a Modal Volume and mount it into the job. Outputs written to `./out/` (up to 5 GiB) are returned with logs.

> [!NOTE]
>
> Closing the app doesn't cancel a running Modal job; it continues billing until it finishes or times out. Let running Modal jobs finish before you update. The first start after an update can rebuild the environment Claude Science uses for Modal, and a job ending meanwhile can lose its results if you close the app then or the rebuild exceeds about 10 minutes. Keep the app open until "Setting up environments…" disappears.

Keep the app open, and your computer awake and online, until Modal jobs finish and Claude has saved the results you need as artifacts. If you pasted your Modal token in **Settings > Credentials**, don't restart the app while a job runs, because that can lose its results. A job's container shuts down within about 15 minutes after the job ends, and results the app hasn't copied by then are lost unless they're in a Modal Volume. The app's copy is temporary (see [A file that Claude made is gone](https://claude.com/docs/claude-science/troubleshooting.md#a-file-that-claude-made-is-gone)).

Let jobs finish before your access to the app ends. If a job might still be running then, or its results are more than about 100 MB, have Claude write them to a Modal Volume when starting it. You can get them from your Modal account afterward.

Cost controls: there's no spend ceiling. When Claude proposes a Modal job, a **Start a Modal job?** card asks you to approve it. With **Once**, a card asks about each job. After you approve a job with a wider scope (**This conversation**, **This project**, or **Global**), later Modal jobs in that scope can start without a card, on any machine and with any time limit. **Concurrent jobs** (default 10, set on the Modal page under Settings > Compute) caps simultaneous containers that Claude Science on this machine can run. **Default container timeout** is 12 hours (maximum 23), enforced by Modal. Track spend on Modal's dashboard.

## Scientific model endpoints

Claude Science can connect to a model server (hosted, or a container you run) that serves a scientific model over HTTP, and call it directly from analyses.

On Team and Enterprise plans, your organization's admin can turn off scientific model endpoints for the organization. When your admin turns them off, you can't connect these providers or use endpoints you set up earlier, and the settings you entered are kept. Turning them off doesn't change which Claude models you can use (see [Scientific model endpoints](https://claude.com/docs/claude-science/admin-controls.md#scientific-model-endpoints)). If your organization manages the network allowlist, an endpoint at a public or internal host name works only while that list includes the host.
