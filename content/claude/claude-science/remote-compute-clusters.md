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

# Remote compute clusters in the Claude Science desktop app

> How the Claude Science desktop app runs jobs on a machine you reach over SSH: where results are, and what runs outside the sandbox.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

In the Claude Science desktop app, Claude can run jobs on a machine you reach over SSH, such as a lab workstation or an HPC login node. Claude Science uses your existing `~/.ssh/config`, authenticates with your key or `ssh-agent`, and installs nothing on the host itself.

On Team and Enterprise plans, your organization can turn SSH hosts off. When it has, **Add SSH host** isn't available, hosts you added earlier stay listed but refuse new commands and file transfers, and a job that's already running can still be stopped and its results collected (see [SSH hosts](https://claude.com/docs/claude-science/admin-controls.md#ssh-hosts) in the admin controls).

## Running jobs

On a host with Slurm's `sbatch` command, Claude Science submits jobs to Slurm by default. On a host without it, such as a workstation, jobs run as detached processes directly on the host you added. Claude Science doesn't submit jobs to other schedulers, such as PBS or LSF, so on a cluster that uses one, use a host where your site allows running jobs directly. Jobs survive connection loss.

To open a host's detail page, go to **Settings > Compute** and select the host under **SSH hosts**. On that page, set **Scratch directory** (must be on a shared filesystem for Slurm) and **Concurrent job limit** (default 100).

When Claude proposes a remote job, a **Run this job on `<host>`?** card shows the command and script. Approve with **Once**, **This conversation**, **This project**, or **Global** scope. On approval, the job script and inputs are copied to a job directory under the scratch directory.

> [!WARNING]
>
> Remote jobs run outside the sandbox, as your user on the host, with access to everything your account can read and write there.

Default job timeout is 30 minutes; tell Claude before submitting longer work. When a job finishes, outputs are pulled back into the session's [temporary](https://claude.com/docs/claude-science/troubleshooting.md#a-file-that-claude-made-is-gone) workspace folder. Files over the size threshold (about 100 MB by default) stay on the host, and Claude records their paths.

Soon after a job finishes, have Claude save the results you need as artifacts. Before your access to the app ends, let jobs finish and note the host's **Scratch directory** (and the earlier one, if it has changed). Copy files left on the host, and the results of any job still running when your access ends, from the job's folder in `<scratch directory>/.claude-science/jobs/`.
