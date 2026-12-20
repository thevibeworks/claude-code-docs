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

# Tools and environments in the Claude Science desktop app

> In the Claude Science desktop app, where Claude's Python and R environments live, and why some packages can't be installed.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

In the Claude Science desktop app, Claude writes and runs Python, R, and shell commands (PowerShell on Windows). Python and R run in a persistent kernel that keeps variables in memory across steps in a session. The kernel ends after about 30 minutes idle, when Claude uninstalls a package from its environment, or when the session ends.

## Starter environments

First launch creates two read-only conda environments in \~/.claude-science:

* Python: numpy, pandas, scipy, matplotlib, seaborn, pillow
* R: tidyverse, ggplot2, jsonlite

## Task environments

When work needs packages the starters don't have, Claude reuses an existing named environment or proposes creating a new one (for example, single-cell or structural-biology). A permission card shows the environment name and initial packages. Environments are shared across all projects on the machine. To list or delete environments, ask Claude; there's no settings page for them.

## Installing packages

Claude installs from these sources by default:

* Conda: micromamba from the conda-forge, bioconda, defaults, and pytorch channels
* Python: pip from PyPI
* R: CRAN and Bioconductor

To have conda and pip download packages from an internal mirror instead, see [Point package installs at an internal mirror](https://claude.com/docs/claude-science/corporate-networks.md#point-package-installs-at-an-internal-mirror).

A package installed into an environment is permanent and available in every session and project using that environment. A package installed inline in a code cell (`pip install` or `install.packages()`) lasts only until the kernel restarts. To keep a package, ask Claude to install it into the environment. For a Python package Claude can't install there with pip, see [Python package sources for starter and task environments](#python-package-sources-for-starter-and-task-environments).

The sandbox has no root access or system package manager. `apt` and `sudo` aren't available; Claude uses conda-forge or builds from source instead.

### Python package sources for starter and task environments

When Claude uses pip to install a Python package into a [starter](#starter-environments) or [task environment](#task-environments), it installs only prebuilt packages (wheels) from PyPI or, if one is set up, your [internal mirror](https://claude.com/docs/claude-science/corporate-networks.md#point-package-installs-at-an-internal-mirror). It doesn't install a package from a git repository, a web address, a local folder, or a local file. If the package, or a package it depends on, has no wheel for your computer and Python version, the install fails. That includes a package published only as source code. In a Windows starter environment, if only a dependency has no wheel, the package installs without any of its dependencies. Ask Claude to install the others by name.

When the newest version of a package has no wheel for your computer and Python version but an older version does, pip installs the older version. To find out which version you have, ask Claude. If you need the newest version, use one of the ways below.

To use a package Claude can't install this way, ask Claude to install it into the environment with conda if conda-forge has it. On macOS and Linux, [starter environments](#starter-environments) refuse some conda packages, such as sphinx and some tensorflow builds, so have Claude install those into a [task environment](#task-environments). If conda-forge doesn't have the package, ask Claude to install it with pip in a code cell, where it lasts only until the kernel restarts.

### Environments in granted folders

Code Claude runs can read granted folders but can't change anything in them, including Python and conda environments from any tool, with exceptions on Windows (see [Sandbox](https://claude.com/docs/claude-science/core-concepts.md#sandbox)).

Claude can run code from an environment there unless its Python is somewhere the sandbox can't read, such as `~/.local/share/uv`. Claude can't create environments there or change their packages.

On Linux, pip, uv, and pixi fail with `Read-only file system`, and conda with `EnvironmentNotWritableError`. In a uv project, `uv run` and `uv sync` fail the same way whenever they have to update the environment, for example after `pyproject.toml` changes. To skip that update, ask Claude to use `uv run --no-sync`.

To add packages, choose one of these:

* **Ask Claude to use a [task environment](#task-environments) instead.** Packages installed there stay available in every session and project that uses it.
* **In a uv project, ask Claude to use a separate environment.** Have Claude set `UV_PROJECT_ENVIRONMENT` to the full path of a folder in the session's [workspace folder](https://claude.com/docs/claude-science/core-concepts.md#projects-and-sessions) and install packages there with `uv pip install --python`. The variable must stay set for later uv commands, including `uv run`. `uv add` and `uv remove` still fail because they change project files, and `uv run` can fail in projects that build with setuptools. The separate environment belongs to that session, so another session starts without it. It's cleared with the workspace folder (see [A file that Claude made is gone](https://claude.com/docs/claude-science/troubleshooting.md#a-file-that-claude-made-is-gone)). For a change every session keeps, change the environment yourself in a terminal outside Claude Science.
* **Change the environment yourself.** In a terminal outside Claude Science, use the tool's own commands to add, update, or remove packages.

## GPUs

If your Linux machine has NVIDIA GPUs, the sandbox makes them available to code Claude runs, including on multi-GPU machines. To use them, turn on the **Host GPU** switch in **Settings > Compute**. Sessions you start after that can use the GPU. A session started while the switch was off keeps running without it, and so does a session continued from it with **Continue as a new session**.

> [!NOTE]
>
> Turning on the **Host GPU** switch reduces the default sandboxing configuration applied by Claude Science. Code in GPU sessions uses your graphics driver directly.
