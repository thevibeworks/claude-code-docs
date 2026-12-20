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

# Update the Claude Science desktop app

> Update the Claude Science desktop app on Mac, Windows, or Linux, and get past an Update required message or an update that fails.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

In the Claude Science desktop app, your projects, conversations, and artifacts stay in your data folder. Updating stops running sessions, so afterward select **Resume** in any session that shows it above the message box.

## Update from the app

1. Select **Update now** in the **Update required** box, or **Restart to update** on the "Update available" notice at the lower right of the window. With neither, select **Check for updates** under **Settings > General > About**, then **Restart to update**.
2. If sessions are still running, select **Stop & restart**, which stops them.
3. Leave Claude Science open while it downloads and restarts, which can take several minutes. If it says "Restart timed out", or nothing changes for an hour, start Claude Science the way you usually do. On Windows, don't quit Claude Science first.

## A Mac app in its own window

If **Update now** shows an error in red:

1. Choose **Claude Science > Check for App Updates…** in the menu bar at the top of the screen. If you don't see that menu, click the Claude Science window first.
2. Wait while the window that opens checks and downloads, then select **Restart to update**. If sessions are running, select **Stop session and restart** or **Stop sessions and restart** instead. If macOS asks for an administrator's password and you don't have one, ask your IT team.
3. Send a message. If the **Update required** box comes back, do steps 1 and 2 once more.

If you can't find the menu, leave Claude Science open for ten minutes. Then quit with Command-Q, which stops running sessions (closing the window isn't enough), wait ten seconds, and open Claude Science from your **Applications** folder.

> [!WARNING]
>
> If the window from step 2 says "install the newest Claude Science app over this one", or if Claude Science won't open and says "This copy of Claude Science can't be opened", contact [Claude support](https://support.claude.com/en/articles/9015913-how-to-get-support) with the exact words you see. The app is no longer offered for download, including to install it again. You can still add your work to Claude (see [Reinstalling and new computers](#reinstalling-and-new-computers)).

If you still can't update, [get help](#if-the-update-still-fails).

## From a terminal or on a server

Run these commands in a terminal on the computer where Claude Science runs. The second one stops running sessions. On Linux, if `command -v bwrap` or `command -v socat` prints a path that isn't in `/usr/bin`, `/usr/local/bin`, or `/bin`, [update from the app](#update-from-the-app) instead, and see [not approved](https://claude.com/docs/claude-science/troubleshooting.md#not-approved).

```bash theme={null}
claude-science update
claude-science stop
```

If `claude-science stop` says "Not killing pid", press Ctrl-C in the terminal where Claude Science is running, or restart the computer. If it tells you to remove a file, don't. Then start Claude Science the way you usually do, and open the new link that it prints.

## Reinstalling and new computers

You can use the Claude Science desktop app where it's already installed, until the [date for your plan](https://claude.com/docs/claude-science/migration-faq.md). It's no longer offered for download, including to install it again or on another computer, even if a message in the app tells you to reinstall. If an update failed, follow [If the update still fails](#if-the-update-still-fails). Don't delete any folders, because your work is in them.

You don't need the app to add your work to Claude, and you may be able to use Claude Science in Claude. On the computer that has your work, go to [claude.ai/move-claude-science](https://claude.ai/move-claude-science). Your work is in the `orgs` folder inside the folder that **Settings > Storage > Data location** shows, which is `.claude-science` in your home folder unless you changed it. If you changed it, `.claude-science` may also have an `orgs` folder, with earlier projects.

* **Work on a server**: stop the app with `claude-science stop`, and copy the `orgs` folder to a new, empty folder on your computer, if your institution's data policies allow it. Then choose the copied folder.
* **Team and Enterprise plans**: your admin may need to turn on Claude Science in Claude or allow you to add your app work, or adding may not be available for your organization yet.
* **The computer is gone**: your work isn't synced to your Claude account, so it's only in a backup of your data folder, if you have one.

## If the update still fails

* **On Windows, an update said "restart aborted" or "The update is installed"**: don't quit Claude Science or run `claude-science stop`, and don't shut down or restart your PC, or sign out of Windows. Letting your PC sleep doesn't close Claude Science. If security software is blocking the new version, Claude Science might not open again. Select **Update now** or **Restart to update** again after a few minutes. If it still fails, ask your IT team whether security software is blocking Claude Science, and send them [Where the app stores data](https://claude.com/docs/claude-science/manage-on-devices.md#where-the-app-stores-data). If you don't have an IT team, contact [Claude support](https://support.claude.com/en/articles/9015913-how-to-get-support).
* **Claude Science still asks you to update**: on Windows, if an update said "restart aborted" or "The update is installed", follow the entry above instead. On a Mac where Claude Science opens in its own window, quit it with Command-Q, wait ten seconds, then open it from your **Applications** folder. Anywhere else, run `claude-science stop` in a terminal (on a Mac or Linux, if the command isn't found, type `~/.local/bin/claude-science stop`), quit Claude Science if you're on a Mac, then open it again. If `claude-science stop` says "Not killing pid", follow [the terminal steps](#from-a-terminal-or-on-a-server).
* **The message says "restart aborted" or "The update is installed"**: on a Mac or Linux, if you started Claude Science from a terminal, follow [the terminal steps](#from-a-terminal-or-on-a-server). Otherwise, follow [restart aborted](https://claude.com/docs/claude-science/troubleshooting.md#restart-aborted).
* **The message says "Not using the data folder that config.toml names"**: the update didn't install, and you're still on the version you had. Follow [Not using the data folder that config.toml names](https://claude.com/docs/claude-science/troubleshooting.md#not-using-the-data-folder-that-config-toml-names).
* **The message says "the new version couldn't start"**: you're still on the version you had. Updating again, even from a terminal, gets the same version until a newer one is released, so contact [Claude support](https://support.claude.com/en/articles/9015913-how-to-get-support) with the exact words you see.
* **On Linux, version 0.1.71 won't start after you typed `claude-science update`**: see [not approved](https://claude.com/docs/claude-science/troubleshooting.md#not-approved) before you try 0.1.71 again. If Anthropic [requires a later version](https://claude.com/docs/claude-science/manage-on-devices.md#required-updates), Claude doesn't reply on 0.1.70 until you update. To go back to version 0.1.70, run this command in a terminal on the computer where Claude Science runs, then start Claude Science again (the flag is safe only in this command):
  ```bash theme={null}
  claude-science update --to f866abff --accept-layout-downgrade
  ```
* **Anything else**: contact [Claude support](https://support.claude.com/en/articles/9015913-how-to-get-support) with your version and the exact words you see.
