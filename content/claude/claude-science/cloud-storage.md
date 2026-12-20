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

# Cloud storage in the Claude Science desktop app

> In the Claude Science desktop app, export artifacts to cloud storage you've connected, and see how its credentials are kept.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

In the Claude Science desktop app, you can export artifacts to Amazon S3, Google Cloud Storage, or Azure Blob Storage that you've connected.

In **Settings > Credentials**, choose **AWS**, **Google Cloud**, or **Microsoft Azure**, then Connect. Provide the credential (access key, service-account JSON, HMAC key, service principal, or connection string) and list the bucket names (AWS, GCP) or **Blob containers** (Azure) this credential covers. S3-compatible stores use the AWS form with the **S3-compatible endpoint** field; you'll need to allowlist that endpoint host separately.

Listing a bucket adds its address to the sandbox network allowlist so code can reach it without a network permission card. Access within the bucket is still limited to the credential's permissions. Credentials are stored encrypted on your computer. When you approve one, code that Claude writes receives its value, so that the code can reach the provider.

Claude reads and writes objects with ordinary code using the provider's Python library (`boto3`, Azure SDK). **Settings > Storage** lists connected credentials and lets you browse and import objects (up to 100 GB) or export artifacts.

> [!NOTE]
>
> From code, reach Google Cloud Storage with an **HMAC key** via `boto3`, or use the import/export flow. `gsutil`, `gcloud storage`, and the google-cloud-storage Python library use path-style addresses that aren't reachable from the sandbox.

> [!WARNING]
>
> Code that Claude writes can use a credential you add here only after you approve a **Credentials** card that names it. By default, approval lasts for the conversation, but Claude Science can still ask about code that uses the credential. See [What auto mode checks](https://claude.com/docs/claude-science/auto-mode.md#what-auto-mode-checks). If a bucket should never be reachable from an analysis session, don't add its credential.
