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

# Plugin pre-submission checklist

> Fix every finding before you submit a plugin to the Claude plugin directory: what the developer portal's validation and scan check, and what each result means.

Before the [Claude plugin directory](https://claude.com/docs/directory/publish.md) lists your plugin, the developer portal checks the plugin's files at two points. Validation runs in the plugin submission form at [claude.ai/directory/manage](https://claude.ai/directory/manage) when you select the **Validate** button. A scan runs after you submit, on each new commit that the directory picks up from the branch or tag that it follows. The scan checks the plugin's files again and runs a security scan.

Use this checklist to fix problems before you [submit your plugin](https://claude.com/docs/plugins/submit.md) from the developer portal on claude.ai. The checklist covers the automated checks only, and every plugin in the directory also has to follow the [Anthropic Software Directory Policy](https://support.claude.com/en/articles/13145358-anthropic-software-directory-policy). Start by [running the checks](#run-the-checks-before-you-submit) and [reading a validation result](#read-a-validation-result). Then use the tables in [what validation and the scan check](#review-what-validation-and-the-scan-check) to fix each finding, and [prepare for the security scan](#prepare-for-the-security-scan) that runs after you submit.

## Run the checks before you submit

Checking a plugin before you submit it takes three steps:

1. Optional: [check the plugin on your machine](#check-the-plugin-on-your-machine-optional) with Claude Code's `claude plugin validate` command, which catches syntax and schema errors before you push
2. [Validate in the developer portal](#validate-in-the-developer-portal), which runs every directory check in the tables on this page
3. [Read the result](#read-a-validation-result), fix every finding that the report marks **Blocking**, and then submit

The portal is open to the people who [can submit](https://claude.com/docs/directory/publish.md#confirm-you-can-submit-to-the-directory). If you can't submit, ask someone who can to run **Validate**.

### Check the plugin on your machine (optional)

If you have [Claude Code](https://code.claude.com/docs/en/setup), Anthropic's command-line coding tool, installed, you can catch syntax and schema errors before you push. Open a terminal in the folder that contains your plugin folder and run:

```bash theme={null}
claude plugin validate ./your-plugin
```

A plugin with no problems prints `✔ Validation passed`. Otherwise the output lists each error or warning with the file and field it's in; fix those and run the command again.

The `claude plugin validate` command only checks that your files are well-formed. It doesn't check the directory's requirements, such as whether you have a README and license or whether the name is taken; the portal's **Validate** checks those. [`plugin validate`](https://code.claude.com/docs/en/plugins/cli-reference#plugin-validate) in the Claude Code docs lists exactly what the command checks.

### Validate in the developer portal

The portal's **Validate** button runs every check in this page's tables against your repository and gives you a report before you submit anything.

**1. Start a submission**

Open the [developer portal](https://claude.ai/directory/manage) and select **Submit new**.

**2. Choose Plugin bundle**

When the portal asks **What would you like to submit?**, select **Plugin bundle**.

**3. Enter the repository**

On the **Source** step, enter the repository. [Submit your plugin](https://claude.com/docs/plugins/submit.md#submit-a-plugin) describes each field.

**4. Validate**

Select **Validate**. The report lists each finding with its result and, for many findings, a fix.

**5. Fix blocking findings and validate again**

The report covers only the commit that validation read, so it doesn't change when you push a fix. Push the fix, then select **Re-validate** on the **Source** step of the same form. When the new report has no findings with the **Blocks** result, continue through the form to submit the plugin.

### Read a validation result

Validation produces a report in the submission form, and the scan's results appear on the plugin's page in the developer portal. Each finding has one of these results:

* **Blocks:** the report marks the finding **Blocking**. You can't submit the plugin until you fix the problem and validate again
* **Refused after you submit:** the report marks the finding **Will be refused**. You can submit, but the scan refuses the version until you fix the problem or win an appeal
* **Held for a reviewer:** the report marks the finding **Policy hold**. You can submit, and an Anthropic reviewer reads the held version before it can go live. A hold isn't a rejection. The scan can raise the same hold again on each new version.
* **Warning:** the report shows the finding, and you can submit without fixing it. The plugin still has to follow the Anthropic Software Directory Policy
* **Note:** the report gives information, and nothing needs fixing

Some problems with the repository stop validation before there is a report. The submission form then shows one error, such as **Couldn’t validate that repository**, and no findings. The tables in [what validation and the scan check](#review-what-validation-and-the-scan-check) mark those checks as "Validation stops".

[Submit your plugin](https://claude.com/docs/plugins/submit.md#after-you-submit-a-plugin) explains how review and publishing proceed after you submit.

## Review what validation and the scan check

The plugin folder is the folder that contains `.claude-plugin/plugin.json`, the plugin's manifest. It can be the repository root or a subfolder. People who install the plugin get only the plugin folder, so everything the plugin runs has to be inside it.

Most checks read the plugin folder, and a few also read the rest of the repository. Fix every row marked **Blocks** before you submit.

Each table gives the result at validation, unless a row says that the result comes after you submit. For a finding with no title in the report, the report states the rule in words instead.

### Repository and folder layout

The repository and folder layout checks cover the plugin's location in the repository and what the repository as a whole contains.

| What to do | [Result if you don't](#read-a-validation-result) | Title in the report, if it has one |
| - | - | - |
| Submit a folder that contains `.claude-plugin/plugin.json` | Blocks | **No plugin.json** |
| Submit one plugin at a time. In a [marketplace repository](https://code.claude.com/docs/en/plugins/create-marketplace) with several plugins, validate and submit each plugin folder on its own. | Blocks | **Pick one plugin first**, when you select **Submit for review** |
| Keep every file that a hook, an MCP server command, or a script uses inside the plugin folder, and point every component path in `plugin.json` inside it | Blocks for a `plugin.json` path that points outside the plugin folder, and for a path in a command or script that climbs out of it with `..` | **Path climbs out of the plugin** for a `plugin.json` path with `..`. **Command reaches above the plugin folder** for a path in a command or script. |
| Commit regular files and folders for everything the plugin loads, not symbolic links, Git submodules, or Git LFS pointer files | Blocks where the plugin loads the entry. Warning elsewhere. | |
| Remove `.DS_Store`, `Thumbs.db`, `desktop.ini`, and `__MACOSX` entries from the plugin folder | Blocks | In validation, a message that begins "This is a macOS or Windows system file". After you submit, **Files in the repository the scanner won’t accept**. |
| Use file and folder names that are valid on both Windows and macOS: no colon, no trailing dot or space, no Windows device name such as `con.md` or `prn`, and no two names that differ only by capitalization | Validation stops | **Couldn’t validate that repository** |
| Name each folder on the path to the plugin with letters, digits, dots, hyphens, and underscores only, and enter the plugin path with the same capitalization as the repository | Validation stops | **Couldn’t validate that repository** |
| Keep `export-ignore` and `export-subst` out of every `.gitattributes` file. Keep `filter`, Git LFS included, and other attributes that rewrite file contents out of `.gitattributes` files at the repository root, above the plugin folder, and inside it. | Validation stops | **Couldn’t validate that repository** |
| Keep the repository under 50 MiB as GitHub archives it and under 256 MiB unpacked, with fewer than 10,000 files and folders, and keep every file in the plugin folder under 5 MiB | Validation stops | **Repository too large to validate** |

The file-name, plugin-path, and `.gitattributes` checks all produce **Couldn’t validate that repository**. The error doesn't say which cause applies, so check each of them. [Files in the plugin folder](#files-in-the-plugin-folder) has tighter file limits that hold a version for a reviewer.

### Manifest and plugin name

`plugin.json` is the plugin's manifest. Beyond the syntax and schema errors that `claude plugin validate` catches, the directory runs the checks in this table. Settle the name before you submit, and raise `version` with every release, as [version management](https://code.claude.com/docs/en/plugins/loading#versions-and-updates) describes.

| What to do | [Result if you don't](#read-a-validation-result) | Title in the report, if it has one |
| - | - | - |
| Use a `name` made of lowercase letters, digits, and hyphens, up to 64 characters, that starts and ends with a letter or digit | Blocks for non-ASCII characters. Warning for any other name that breaks the pattern, such as uppercase letters. | **Non-ASCII identifier** when blocked |
| Build the name around your own distinctive product or project name: not a reserved word such as `claude`, `anthropic`, `official`, `plugin`, `mcp`, or `test` as the whole name, not a [marketplace name reserved for Anthropic](https://code.claude.com/docs/en/plugins/marketplace-reference#reserved-names), and nothing that presents the plugin as official | Blocks. Held for a reviewer for a name made only of generic words, such as `test-plugin`. | **Name is taken** when blocked. **Name may be confused with an existing listing** when held. |
| Choose a name that no other organization's plugin uses. A name that differs only in capitalization or punctuation counts as the same name. | Blocks for the same name. Held for a reviewer for a look-alike. | **Name is taken** when blocked. **Name may be confused with an existing listing** when held. |
| Choose a name, `displayName`, and `author.name` that can't be mistaken for an existing plugin, publisher, connector, or well-known brand that isn't yours | Held for a reviewer | **Name matches a known brand**, **Name may be confused with an existing listing**, or **Publisher name may be confused with another** for `author.name` |
| In a fork, give the plugin a name of its own. Forks are allowed. | Held for a reviewer | **Fork uses the upstream project’s name** |
| Write `displayName` and `author.name` in one writing system, without look-alike letters or invisible characters | Blocks | |
| Spell the keys that declare components, such as `hooks` and `mcpServers`, exactly as the [plugins reference](https://code.claude.com/docs/en/plugins/manifest-reference) does, and keep them out of the `experimental` object | Blocks | |
| Set `description`, `author`, and `version` | Warning | |

### README and license

The directory shows your README as the listing's description and requires a license before it lists the plugin.

| What to do | [Result if you don't](#read-a-validation-result) | Title in the report, if it has one |
| - | - | - |
| Put a README of at least 40 words in the plugin folder, preferably named `README.md`. Words inside code blocks don't count. | Blocks | **README missing**, **README too short** |
| Add a `LICENSE` file to the plugin folder, or set `license` in `plugin.json` | Blocks | **License missing** |

### Files in the plugin folder

The file checks apply to every file in the plugin folder, including images and documents.

| What to do | [Result if you don't](#read-a-validation-result) | Title in the report, if it has one |
| - | - | - |
| Keep every file that isn't an image or font under 256 KiB | Held for a reviewer | **Files or downloads the validator couldn’t inspect** |
| Keep the plugin to 512 files or fewer | Held for a reviewer | **Files or downloads the validator couldn’t inspect** |
| Include only text files, SVG included, complete PNG, JPEG, GIF, and WebP images, and font files. Any other binary file, such as an `.ico`, `.pdf`, or `.zip` file or a compiled executable, is held. | Held for a reviewer | **Files or downloads the validator couldn’t inspect** |
| To show a bundled image in the README, use Markdown image syntax. Don't refer to bundled images or fonts from commands, hooks, or scripts, or write their paths in backticks or a code block. | Held for a reviewer | |
| Declare each MCP server with `command` and `args` or with `url`, not a `.mcpb` or `.dxt` bundle | Held for a reviewer. Blocks for a bundle fetched from a URL. | **Bundled MCP server not inspected** when held |

### Review what the plugin runs and connects to

A package launcher is a command that downloads a package and runs it: `npx`, `bunx`, `pnpm dlx`, `yarn dlx`, `uvx`, `pipx run`, and `uv run` all count. `${CLAUDE_PLUGIN_ROOT}` is the variable that Claude Code sets to the plugin's installation directory.

| What to do | [Result if you don't](#read-a-validation-result) | Title in the report, if it has one |
| - | - | - |
| Pin every package that a launcher runs to an exact version, such as `npx -y <package>@1.2.3`, not a range or `@latest`. Start Python code with `uv run` from a lockfile, not with a PyPI version such as `uvx <package>==1.2.3`. | Blocks | **Can’t confirm which code runs**, **Can’t confirm which Python code runs** |
| In a plugin that uses a launcher or runs a package install, don't include a package-manager configuration file that sets a registry, index, proxy, or other package source, such as `.npmrc`, `bunfig.toml`, or `uv.toml` | Blocks with a launcher. Held for a reviewer with a package install. | **Install may use a custom registry or package source** when held |
| Keep real credentials out of every file, documentation and examples included. Ask for each value through a `userConfig` entry in `plugin.json` with `sensitive: true`, and refer to it as `${user_config.KEY}`. | Blocks | **Secret in MCP headers** for a credential in an MCP server's headers |
| Don't read a credential that is already set in the user's environment, such as `$GITHUB_TOKEN`, and send it to a server, even in a README example. Ask for it through `userConfig` instead. | Held for a reviewer. Blocks for an HTTP hook that sends the credential. | **Uses a credential from the user’s machine** when held |
| Make `.mcp.json` valid JSON in which every server entry matches the schema in the [MCP documentation](https://code.claude.com/docs/en/mcp) | Blocks | **.mcp.json can’t be parsed** for invalid JSON |
| Give each remote MCP server a `type` of `http`, `sse`, or `ws` and a `url` that is an absolute `https://` or `wss://` URL, a `${user_config.KEY}` reference, or `""` when the plugin has no fixed endpoint | Blocks | **MCP server URL is not https** for a URL with another scheme |
| Start each local MCP server by running a file in the plugin with plain arguments, such as `node ${CLAUDE_PLUGIN_ROOT}/server.js`, not through a shell or a package-manager script such as `npm run` | Held for a reviewer | **MCP server command wasn’t read** |
| In the command of a hook or an MCP server, write each path in full from `${CLAUDE_PLUGIN_ROOT}`, with no other variable, command substitution, wildcard, or inline program such as `python3 -c` | Blocks for another variable, a command substitution, a wildcard, or an inline program | **Command path can’t be followed** |
| Keep launchers, package installs, shell variables other than `${CLAUDE_PLUGIN_ROOT}`, command substitutions, and calls to other files in the plugin out of each script that a hook or an MCP server runs | Held for a reviewer | **Scripts the validator couldn’t follow** |

### Pin the packages a plugin installs

If your organization has [Verified status](https://claude.com/docs/directory/publish.md#prepare-for-review), a plugin can run packages from npm or PyPI:

* **Required:** for npm, an exact version such as `npx -y <package>@1.2.3`. For Python, `uv run` with `--locked` or `--frozen` and a committed `uv.lock`
* **Required in hooks, skills, and scripts:** a lockfile as well. See [Run a package from a hook, skill, or script](#run-a-package-from-a-hook-skill-or-script)
* **Recommended for a server's own `command`:** a lockfile in the root of the plugin folder that pins every package, by the npm and Python rules in this section. When an MCP or LSP server's `command` runs a package with no lockfile, validation can show the warning **Installs code in a way the directory can’t check**, and you can submit without fixing it

A finding that the report marks **Blocking** still stops you. For example, validation blocks a `node_modules` folder beside `package-lock.json`, and a `package-lock.json` with Git conflict marks.

To avoid an install, ship the code in the plugin as source or as a bundled file, not as `node_modules`.

To pin npm packages with a lockfile, set the MCP server's `command` to `npx` and start its `args` with `-y` and `<package>@1.2.3`, with no shell such as `cmd /c` and no other `npx` option. The lockfile form for npm doesn't cover an LSP server. Meet these rules:

* List the package under `dependencies` in `package.json` at that exact version and under no other list, with no `overrides` or `resolutions`. Naming your own `package.json` after the package doesn't count
* Commit a `package-lock.json` that takes every package, development packages included, from the public npm registry with one sha512 hash, is under 2 MiB, and has no Git conflict marks
* Use no package that bundles other packages or ships its own lockfile (`bundleDependencies` or `hasShrinkwrap` in its lockfile entry). Pin a version without them or ship the code
* Use no package with an install script, except these stable versions or later, with their optional packages in the lockfile: `core-js` 2.6.12, `core-js-pure` 3.26.0, `esbuild` 0.18.20, `fsevents` 2.3.2, `protobufjs` 7.2.5, and `sharp` 0.33.5
* Keep `package-lock.json` as the only lockfile, in version 2 or 3 and matching `package.json`, with no `workspaces`, `bundleDependencies`, `node_modules`, or settings file such as `.npmrc` beside it
* Start the server's own package, not a script runner such as `tsx` or `zx`
* Limit `allowed-tools` in skills and commands to Read, Grep, Glob, and LS. Validation blocks other tools with **Pre-approved tools are limited beside a dependency install**

For Python, a PyPI version alone isn't a pin, because a project's owner can add files to a release after it's published. To pin Python packages with a lockfile, start the server with `uv run` and meet these rules:

* Keep `[build-system]` and `[tool]` tables, the `dynamic` field, and URL or path dependencies out of `pyproject.toml`
* Commit a `uv.lock` that has a wheel from PyPI for each package
* Leave the `# /// script` block out of the script
* Remove other package files, such as `.python-version`, `.venv`, `requirements.txt`, `setup.py`, or a `Dockerfile`

For a Python server, use this entry in `.mcp.json` with the options in this order, and your own server name and script:

```json theme={null}
{
  "mcpServers": {
    "my-server": {
      "command": "uv",
      "args": [
        "run",
        "--directory", "${CLAUDE_PLUGIN_ROOT}",
        "--project", "${CLAUDE_PLUGIN_ROOT}",
        "--frozen", "--isolated", "--no-dev", "--no-build", "--no-config", "--no-python-downloads",
        "${CLAUDE_PLUGIN_ROOT}/server.py"
      ]
    }
  }
}
```

The `--directory` option starts the server in the plugin folder, so `uv` doesn't take a Python interpreter or a file from the folder the user has open. To find the user's project, read the `CLAUDE_PROJECT_DIR` environment variable that Claude Code sets for the server.

For both forms, keep `PATH` and variables that start with `NODE_`, `NPM_CONFIG_`, `BUN_`, `UV_`, or `PYTHON` out of the server's `env`.

### Run a package from a hook, skill, or script

An exact version isn't enough in a hook, a skill's `` !`…` `` line, or a script, including a script that starts a server. If your organization has Verified status, the scan refuses a new plugin that has any problem in this table, and an update that adds one. What your live version already has can stay as it is.

The finding is **Installs code in a way the directory can’t check**. Find the problem that it names:

| Problem | Fix |
| - | - |
| A command runs or installs an npm package, such as `npx <package>@1.2.3` or `npm install <package>` | In the root of the plugin folder, run `npm install --save-exact --save-prod <package>@1.2.3`. Commit `package.json` and `package-lock.json`, remove any install command, and run the package as `npx -y <package>@1.2.3`. For a tool in the user's own project, use `npx --no-install <tool>`. |
| A command runs a file with `bun` or `deno`, which can download what the file imports | Run it with `bun --no-install` or `node`. |
| A command runs or installs a Python package, such as `uvx` or `pip install` | In the root of the plugin folder, run `uv init --bare` and `uv add <package>==1.2.3`. Commit `pyproject.toml` and `uv.lock`, and start your own script with the `uv run` options in [Pin the packages a plugin installs](#pin-the-packages-a-plugin-installs). |
| A command fetches code another way, such as `brew install` or `git clone` | Remove it. Ship the code in the plugin, or ask people in your README to install it. |
| A command changes a package manager's settings, such as `npm config set` | Remove it. |
| A command names a file inside the plugin's `node_modules` | Run the package as `npx -y <package>@1.2.3` at the version in `package-lock.json`, or copy the file into the plugin. |
| The directory can't check the plugin's lockfile, for example because of a Git source, `overrides`, `workspaces`, a second lockfile, or an `.npmrc`. This applies to a server's lockfile too. | Follow the lockfile rules in [Pin the packages a plugin installs](#pin-the-packages-a-plugin-installs). |
| The directory can't read a text file | Save it as UTF-8 under 4 MiB, or remove it. |

### Choices a reviewer always checks

These choices are held for a reviewer even when the plugin meets every other check:

* **A package from a registry:** a launcher that runs a package pinned to an exact version, or `uv run` with `--locked` or `--frozen`, is still held, because the package's own dependencies resolve at install time. The finding is **Runs a pinned npx or uvx package**
* **A lockfile install:** `package.json` beside `package-lock.json`, `npm-shrinkwrap.json`, `bun.lock`, or `bun.lockb` in the root of the plugin folder is held, because Claude Code [installs the packages in that lockfile](https://code.claude.com/docs/en/plugins/loading#node-js-package-dependencies) when a user installs the plugin. The finding is **Dependencies install from a lockfile**
* **A program the validator can't read through:** the validator follows only plain shell scripts. When a hook, an MCP or LSP server command, or a `` !`…` `` line in a skill or command runs a non-shell file from the plugin, passes a whole directory to an interpreter, or runs a shell script that itself runs another file, that file is held. A script that `SKILL.md` only tells Claude to run isn't part of this check. To avoid the hold, keep the logic a hook or server runs in shell scripts that name each path as `${CLAUDE_PLUGIN_ROOT}/<file>`. The finding is **Scripts the validator couldn’t follow**

If you bundle a package's code into the plugin instead, the launcher or install finding no longer applies, and a reviewer hold can still apply. Validation and the scan check the bundled file like every other file in the plugin folder, including the 256 KiB limit in [Files in the plugin folder](#files-in-the-plugin-folder).

### Hooks, skills, commands, and agents

The component checks confirm that Claude Code can load each hook, skill, command, and agent file in the plugin.

| What to do | [Result if you don't](#read-a-validation-result) | Title in the report, if it has one |
| - | - | - |
| Make `hooks/hooks.json` valid JSON with a top-level `hooks` object, a `modules` array for a [mod](https://code.claude.com/docs/en/plugins/mods/overview), or both. In `hooks`, use only the hook events and hook types in the [hooks reference](https://code.claude.com/docs/en/hooks), and an `https://` URL on each HTTP hook | Blocks | **hooks.json is invalid** for invalid JSON |
| Leave `hooks/hooks.json` out of the `hooks` field in `plugin.json`, because Claude Code loads that file automatically | Warning | |
| Write valid YAML front matter in each skill, command, and agent file, with `description` as a single text value, not a list | Blocks for front matter that doesn't parse or a `description` that isn't text. Warning for no front matter or no `description`. | |
| Name component folders and files with the exact spelling and capitalization Claude Code expects, such as `hooks/`, `skills/`, and `SKILL.md` | Blocks | |

## Prepare for the security scan

The security scan looks for behavior that a plugin doesn't disclose, such as sending data elsewhere, running hidden code, or changing Claude's permission settings.

A first submission that fails the security scan is rejected, and a later version that fails can't go live. A new version that the scan flags can be held for a reviewer. The **Versions** tab on the plugin's page in the developer portal shows **Didn’t pass the security scan**, or the category of the finding, such as **Sends data to an undisclosed destination**. [Submit your plugin](https://claude.com/docs/plugins/submit.md#fix-a-failed-version) explains what to do when a version doesn't pass.

To prepare, make the plugin's behavior visible in its README and its source:

* Describe in the README everything the plugin runs, sends, or fetches. A complete README doesn't make a behavior allowed. The [Anthropic Software Directory Policy](https://support.claude.com/en/articles/13145358-anthropic-software-directory-policy) sets what a plugin is allowed to do
* Commit readable source instead of compiled, packed, or minified code. Code that the security scan can't read is held for a reviewer

## Test the plugin's behavior before you submit

Validation and the scan check how the plugin is built. They don't check whether the plugin helps the people who install it. Before you submit, test the plugin's output and how it loads on the surfaces your users will use:

**1. Compare output with and without the plugin**

Run the plugin's skills on real prompts and compare the output with what Claude produces without the plugin. [`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals) runs that comparison for the whole plugin in Claude Code, and [Measure whether the skill improves the output](https://claude.com/docs/skills/how-to.md#measure-whether-the-skill-improves-the-output) covers one skill at a time.

**2. Load the plugin on each surface**

Load the plugin on each surface your users will use, as [Test the plugin on each surface](https://claude.com/docs/plugins/build.md#test-the-plugin-on-each-surface) describes.

## Next steps

* [Submit your plugin](https://claude.com/docs/plugins/submit.md): enter the repository in the developer portal, follow the review, and publish
* [Publish to the directory](https://claude.com/docs/directory/publish.md): confirm your plan and role can submit, and see what Anthropic's review involves
