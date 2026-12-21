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

# Claude Science migration FAQ

> Claude Science has moved from the standalone app [into Claude](https://claude.ai/science), and you can bring your work with you.

> [!WARNING]
>
> Access to the standalone Claude Science app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work won't be deleted, but it won't move automatically.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science).

Claude Science isn't going away. Once you turn on Claude Science (beta) in Claude, you can still analyze data, connect to remote compute, search scientific databases, review the literature, and create reproducible figures. Your work stays on your computer or server, and you can bring it into Claude even after access to the standalone app ends. On Team and Enterprise, your admin may need to allow it first. If it isn't available to you yet, see [What if I can't use Claude Science in Claude, or add my work, yet?](#what-if-i-cant-use-claude-science-in-claude-or-add-my-work-yet)

The app's end dates apply even if Claude Science in Claude isn't available to you by then. Older versions of the Claude Science app may need an [update](https://claude.com/docs/claude-science/update-claude-science.md) to keep working up to the date your app access ends. If you can't update the Claude Science app, you don't need the app to [add your work to Claude](#how-do-i-move-my-app-work-to-claude). The app is no longer available to download, including to reinstall it or use it on another computer. People who haven't used the app before may not be able to sign in to it.

## Get your work after app access ends

If you can't sign in to the standalone Claude Science desktop app, **your projects, chats, and saved files are still on the computer or server where you used it.** You don't need the app to add them to Claude.

On Team and Enterprise, your admin may need to allow adding your work first. Organizations with HIPAA compliance enabled can't add work after March 31, 2027.

1. On that computer, quit the standalone Claude Science app if it's open. Closing its window isn't enough.
2. Go to [claude.ai/move-claude-science](https://claude.ai/move-claude-science).
3. Follow the steps to choose the projects to add.

> [!WARNING]
>
> Don't erase that computer or delete the `.claude-science` folder (or any other data location you chose). It may have the only copy of your app work.

* **You used a server or uninstalled the app:** You can [still add your work](#what-if-i-used-another-computer-or-a-server-or-uninstalled-the-app).
* **You need a file now, or can't add your work:** [Copy your files without the app](#how-do-i-get-my-files-without-the-app).

## Member FAQs

> [accordion] I used to use the app. Is Claude Science going away?
>
> No. It's the same Claude Science, now in Claude. Your projects can come with you, with their chats and files. Project memory can too, unless your organization has HIPAA compliance enabled. Some connections need setting up again, including remote compute, which your admin may need to allow first.

> [accordion] What's new in Claude?
>
> Claude Science works alongside the chats, skills, and connectors you already have in Claude.
>
> * **Work from any computer:** There's nothing to install. Code runs in the cloud by default, and work you do in Claude follows you from one computer to the next.
> * **Check in from your phone:** Start a long job on your server or cluster, then [check on it from the Claude mobile app](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#check-on-a-job-from-your-phone).
> * **Explore results in redesigned viewers:** On a computer, open figures, proteins, molecules, and genome tracks. [Click part of a figure](https://claude.com/docs/claude-science-in-claude/artifacts.md#question-or-refine-a-result-with-claude) to ask about it or change it.
> * **Send a link to a result:** Open a figure, table, or protein structure and select **Share**.
> * **Work with your team (Team and Enterprise):** [Share a new analysis or a project you moved](https://claude.com/docs/claude-science-in-claude/work-with-your-team.md), so teammates can explore your results and pick up where you left off.
> * **Build a pipeline once for your lab (Team and Enterprise):** [Bundle it as a plugin](https://claude.com/docs/claude-science-in-claude/work-with-your-team.md#share-a-pipeline-as-a-skill-or-plugin) that teammates can run on their own data.
> * **Choose when Claude checks its work:** The Reviewer runs on demand by default, which helps you manage your usage. Turn on [auto-review](https://claude.com/docs/claude-science-in-claude/core-concepts.md#auto-review) when you want it.
>
> On Team and Enterprise, your admin may need to turn on some of these, and some aren't available to every organization.

> [accordion] Will I lose access to my Claude Science app work?
>
> Your app work won't be deleted. It stays where it is, but you can't open it in the app after your app access ends. You can still add it to Claude later (on Team and Enterprise, if your admin allows it and it's available for your organization) by visiting [claude.ai/move-claude-science](https://claude.ai/move-claude-science). Organizations with HIPAA compliance enabled can't add work after March 31, 2027.
>
> The app [clears](https://claude.com/docs/claude-science/troubleshooting.md#a-file-that-claude-made-is-gone) files that Claude made but didn't save as artifacts or into your folders, like some results of remote jobs, and they don't come over. Have Claude save the ones you need soon after it makes them. Before you quit the app, or your access ends, wait for jobs on [your servers and clusters](https://claude.com/docs/claude-science/remote-compute-clusters.md#running-jobs) or [Modal](https://claude.com/docs/claude-science/compute-providers.md#running-cloud-jobs) to finish.
>
> If you still have access to the standalone app, we recommend adding your work and switching to Claude before it ends on December 16, 2026 (January 8, 2027 for Enterprise), to limit interruptions. Work you do in the app after adding your projects to Claude won't be added automatically.

> [accordion] How do I move my app work to Claude?
>
> Your app work is saved on the computer or server where the app is installed, not in your Claude account, so we can't move it for you automatically. You choose what to add. Adding work uploads a copy to your Claude account. The originals stay where they are.
>
> 1. On the computer where you used the app, quit the app if it's open. Closing its window isn't enough.
> 2. Open [claude.ai/move-claude-science](https://claude.ai/move-claude-science). Check that you're signed in to the Claude account and organization you want to add your work to.
> 3. Follow the steps to choose the **orgs** folder inside your Claude Science folder.
> 4. Choose the projects to add, and review what comes with them.
>
> If you used another account or organization on the same computer, you can add its work, too. Some organizations' work can't be added to another. You also may not be able to add work from a Team or Enterprise organization that you've left or that you use with a different login. The copy follows the settings of the account or organization you add it to, so make sure you're allowed to move it. Memories about you, websites you allowed, and skills you published don't come with it. To add your memories, and on Pro, Max, or Ultra the websites you allowed, sign in to the account and organization you used them with.
>
> How long it takes depends on how much you add. You can add more at any time, including after your access ends, and you don't need access to the standalone app to do it. Organizations with HIPAA compliance enabled can't add work after March 31, 2027.
>
> On Team and Enterprise, your admin may need to turn on Claude Science in Claude or allow you to add your app work first, or adding may not be available for your organization yet.

> [accordion] What if I used another computer or a server, or uninstalled the app?
>
> The standalone Claude Science app keeps your work in a folder called `.claude-science` in your home folder, unless you chose another location, which the app shows in Settings > Storage > Data location. A location you chose in Settings is also on the line that starts with `data_dir =` in `.claude-science/config.toml`. Don't delete the folder.
>
> If you chose another location, `.claude-science` may also have an **orgs** folder, with earlier projects. Add your work from both locations, one at a time.
>
> * **Another computer:** Repeat the steps on each computer where you used the app. You can't add app work from a phone.
> * **Uninstalled:** Uninstalling keeps your work in that folder. You can't reinstall the app, but you don't need it to add your work to Claude. On Windows, don't uninstall with `--purge`, which permanently deletes your work.
> * **Remote server:** Stop the app on the server with `claude-science stop`. If your institution's data policies allow it, copy the **orgs** folder from that folder on the server to your computer, then follow the same steps and choose the copied folder.

> [accordion] What comes over, and what doesn't?
>
> > [!NOTE]
> >
> > If your organization has HIPAA compliance enabled, your skills, Specialists, and memories (including project memory) don't come over. Neither does what your code printed, unless something that comes over repeats it. To keep your skills and Specialists, [download or copy them](#how-do-i-download-my-work-from-the-app) before your access to the standalone app ends.
>
> **Comes over with the projects you choose:**
>
> * Chats. You can continue each one where you left off. Very long chats show their first and newest messages, with the full text as a file in the project. A chat that can't be added as a chat comes as a text file in its project.
> * Saved files, including figures and PDFs, with a record of how each was made where the app saved one. To use a file over 30 MB that came over, start a new chat in its project.
> * Project instructions.
> * Project memory. Claude uses it in new chats in the project. In chats you moved, Claude can read it but can't add to it. If memory is off in a moved chat, start a new chat in the project.
>
> A project with more than about 2,000 files or 10 GB may come over as several projects, with "(older chats)" or "(more files)" after the name.
>
> **These come too, if you choose them:**
>
> * Memories about you.
> * Specialists, each as its own plugin you can turn on or off.
> * Custom skills, including drafts, uploads, and GitHub imports. Published skills are already in Claude.
> * Websites you allowed (Pro, Max, and Ultra).
>
> Featured connectors are included in Claude Science in Claude. Specialists and skills arrive turned off if they were off in the app, or had restrictions there that can't carry over. You can turn them on in Plugins or Customize, whichever your sidebar shows.
>
> Specialists and custom skills keep their instructions, but steps that used tools only the app had, like its environment manager, may not run in Claude. If a step doesn't run, ask Claude for another way to do it.
>
> **Doesn't come over automatically, but you can set it up again in Claude:**
>
> * Connector sign-ins, custom connectors, and cloud storage connections, where Claude supports them. On Team and Enterprise, an Owner usually [adds custom connectors](https://claude.com/docs/connectors/custom/add-unlisted.md#on-a-team-or-enterprise-plan), then you connect with your own account.
> * You can set up remote compute, like clusters and lab machines (Pro, Max, and Ultra, or Team and Enterprise where it's available, if your admin allows it). It now connects over HTTPS with remote control, which we recommend, or over SSH.
> * Permissions you gave the app. Add folders from the + menu in the Claude desktop app, choose Auto or Manual in the chat box, and choose "Always allow" for connector actions when Claude asks. The same choice is in Plugins or Customize > Connectors, whichever your sidebar shows. On Team and Enterprise, your admin may limit these options.
> * Websites you allowed (Team and Enterprise). Copy your list, or find it in the full report you can download after adding, and ask your admin to add them.
> * Package mirror settings saved on your computer. You can [use a package mirror](https://claude.com/docs/claude-science-in-claude/tools-and-environments.md#use-a-package-mirror) in the virtual machine on your own computer.
> * API keys for sites that a plugin lists (on Team and Enterprise, once your admin turns it on). You can [save the key again](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#save-an-api-key-for-a-site) in Claude. Claude doesn't use the key while the site is in your allowed websites.
> * Modal connections. New [plugin](https://claude.ai/directory/modal) for Modal available in the Claude Directory. You keep your Modal account, images, and data.
> * BioNeMo NIM connections. New [plugin](https://claude.ai/directory/plugins/ccda11ff-a89f-4ea5-978a-c4d053db6028@anthropic-plugin-directory) for NVIDIA BioNeMo NIM available in the Claude Directory.
>
> **Doesn't come over, and isn't available in Claude yet:**
>
> * Other saved credentials, like passwords and API keys for sites that no plugin lists. Some services let you sign in instead.
>
> **Doesn't come over, and stays where it is:**
>
> * Older versions of files.
> * Files over 250 MB. The limit is 30 MB for most images, for some other files, and on the Free plan. You can attach some skipped files to a chat separately. If a file within these limits was skipped for its size, add your work again.
> * Files that look like credentials.
> * Code you typed in a chat's **Notebook**, and what it printed, except code in the record of how a saved file was made. If you still have access to the standalone app, you can keep a copy: open the chat's menu, choose **View notebook**, then select **.ipynb**. You get a zip file. Its notebooks don't include plots. Repeat for each chat.
> * Other tools' results, helper agents' replies, and earlier versions of edited messages. Most code Claude ran comes as separate files in the project, with what it printed, and doesn't show in chats.
> * Specialists and custom skills, if your admin blocks custom skills (Team and Enterprise). You can download or copy them from the app. See "How do I download my work from the app?"
>
> When you finish, you'll see any skipped skills, Specialists, or large files on the last screen, and you can download the full report. On Pro, Max, and Ultra, that screen also has an **Add** button for some of your custom connectors, so you don't have to type them in again. To keep older versions of files, see "How do I download my work from the app?"

> [accordion] What's changing?
>
> In Claude, you use Claude Science in a chat instead of in a separate app. On Team and Enterprise, some features, like searching scientific databases and connecting to remote compute, may not be available for your organization.
>
> * **Where code runs:** In the cloud by default, where data loaded in memory may be cleared sooner when a chat is idle. This doesn't delete your files, but Claude may need to rerun code to load your data again.
> * **Your own compute:** You can [connect remote compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md), like your HPC cluster, for GPU and other large jobs. For smaller jobs, you can run code on your own computer through the Claude desktop app (on Enterprise, once your admin turns it on), which keeps data loaded longer. To help protect your Mac or Windows PC, code there runs by default in a virtual machine, separate from your other software and from files you haven't added.
> * **Websites:** In the cloud, code can reach the sites your plugins and settings allow. To add one, go to Settings > Capabilities (on Team and Enterprise, ask your admin), wait a few minutes, then start a new chat.
> * **Auto-review:** Off until you [turn it on](https://claude.com/docs/claude-science-in-claude/core-concepts.md#auto-review), even if it was on in the app. It draws down your usage faster. It runs when Claude finishes an analysis, not partway through. On Team and Enterprise, your admin needs to allow it first. If it doesn't run in a chat you added from the app, start a new chat. If auto-review is off, you can still [run the Reviewer on demand](https://claude.com/docs/claude-science-in-claude/overview.md#check-claude%E2%80%99s-work).
> * **Side chats, including `/btw`:** Not available yet. We're exploring ways to let you break in without stopping Claude's work.
> * **Molecule sketcher:** On a computer, ask Claude for a molecule file, open it, and select **Edit** to draw. Select **Done**, then **Save** to have Claude [save your edit](https://claude.com/docs/claude-science-in-claude/interactive-viewers.md#edit-a-molecule).
> * **Projects:** Projects you add from the app become classic projects, where you can use Claude Science.

> [accordion] Can Claude Science run code on my own computer?
>
> Yes, [through the Claude desktop app](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-your-own-computer) on a Mac, a Linux computer, or a Windows PC with an Intel or AMD processor. Intel Macs need desktop app version 19.9903 or later. On Enterprise, your admin needs to turn it on first. To help protect your Mac or Windows PC, code runs by default in a virtual machine, separate from your other software and from files you haven't added. Claude can read folders you add to the chat. You can run code directly on an Apple silicon Mac, a Linux computer, or a [Windows 11 PC](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#run-code-directly-on-windows) to use its installed software (on Team and Enterprise, once your admin allows it), but your files are less protected than in the virtual machine. Otherwise, for large files, large jobs, or GPUs, [connect a server or cluster](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-a-server-lab-machine-or-cluster) instead. When you connect your own Apple silicon Mac or Linux computer the same way, Claude works with large files where they are and can use the computer's GPU (on a Mac, [with extra setup](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#use-the-gpu-on-a-mac)). On Windows, [connect to Windows Subsystem for Linux (WSL)](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-to-wsl-on-windows).

> [accordion] Can I connect my lab's server or cluster?
>
> Yes, if it runs Linux (including [WSL](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-to-wsl-on-windows)) or is an Apple silicon Mac. If you used SSH in the standalone app, you still can. Connect each machine again, in either of these ways:
>
> * **Remote control (recommended):** [Run one command on the machine](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-with-remote-control). Code runs in a [sandbox](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#turn-off-the-sandbox) by default. This helps keep your machine and data safe by limiting which files and sites the code can reach.
> * **SSH:** [Connect from the Claude desktop app](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-over-ssh) with your existing SSH key. As in the standalone app, shell commands run without a sandbox.
>
> On Team and Enterprise, SSH is on by default, and your admin needs to turn on remote control. These options aren't available to every organization yet. HIPAA organizations can't use remote control, and have [their own steps for SSH](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#hipaa-organizations).

> [accordion] What if I can't use Claude Science in Claude, or add my work, yet?
>
> Your app work stays where it is. If you still have access to the standalone app, download anything you'll need in the meantime. If your access has ended, see how to [copy your files](#how-do-i-get-my-files-without-the-app) and [read your chats](#how-do-i-read-my-chats-without-the-app) without the app. Check [claude.ai/science](https://claude.ai/science) to see if Claude Science in Claude is available to you.
>
> * **Your plan:** Claude Science in Claude needs a Pro, Max, Ultra, Team, or Enterprise plan. It's in beta, and isn't available to some Team and Enterprise organizations yet. If you're on the Free plan and used the app with this account, you may be able to add some of your app projects to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), but you need a paid plan to use Claude Science in Claude.
> * **Your admin hasn't set it up:** If it's available for your organization, ask your admin to turn on Claude Science in Claude on the [admin settings page](https://claude.ai/admin-settings/claude-science). If you see **Request access** at [claude.ai/science](https://claude.ai/science), select it to ask them.
> * **Your admin doesn't allow you to add app work to Claude:** Keep your own copies of your files and chats. If your admin allows it later, you can still add your original work.
>   See [What if my organization doesn't allow adding my app work to Claude?](#what-if-my-organization-doesnt-allow-adding-my-app-work-to-claude)
> * **Your organization is waiting for access:** You may be able to [add your app work to Claude](https://claude.ai/move-claude-science) in the meantime, if your admin allows it. While you have access to the standalone app, download your files and export any chats you need.

> [accordion] What if my organization doesn't allow adding my app work to Claude?
>
> Your app work won't be deleted. It stays on the computer or server where you used the app, but you can't open it in the app after December 16, 2026 (January 8, 2027 for Enterprise).
>
> 1. **Ask your admin if they can allow it.** A small number of organizations don't have this option yet because of their data and compliance configuration.
> 2. **If you still have access to the standalone app, download what you need.** See [How do I download my work from the app?](#how-do-i-download-my-work-from-the-app) After access ends, you can [copy your files without the app](#how-do-i-get-my-files-without-the-app).
> 3. **Keep your [Claude Science folder](#what-if-i-used-another-computer-or-a-server-or-uninstalled-the-app).** If your organization allows you to add your app work to Claude later, you can still add your work, even after your access to the standalone app ends. Organizations with HIPAA compliance enabled can't add work after March 31, 2027.

> [accordion] How do I download my work from the app?
>
> You don't need to download your work to move it to Claude. Download it only if you can't add it at [claude.ai/move-claude-science](https://claude.ai/move-claude-science) or if you want your own copies, like of older file versions. If your organization has HIPAA compliance enabled, download or copy your skills and Specialists, since they don't come over.
>
> These steps need access to the standalone Claude Science app. If your access has ended, see how to [copy your files](#how-do-i-get-my-files-without-the-app) and [read your chats](#how-do-i-read-my-chats-without-the-app) without it.
>
> * **Files Claude created:** Open a project, select its name, then **Download artifacts…**. Check the files you want (hidden files start unchecked), then select **Download**. You get a zip file with the newest version of each file, without comments. Repeat for each project.
> * **Files you uploaded:** Open **Files** and choose **Download** from the file's menu.
> * **Older versions of a file:** Open the file, use the arrows next to the version number, like v3, to go to the version you want, then select the **Download** icon. Older versions are marked "(old)." Repeat for each version.
> * **Chats:** Open the chat's menu, choose **Export session**, then select **Download**. You get a JSON file of the chat. It doesn't include files, so download those too. Repeat for each chat.
> * **Custom skills:** Open **Settings > Skills**, select a skill, then choose **Download skill** from its menu. Repeat for each skill. Skills marked **Draft** can't be downloaded, but you can copy their folders from the **skills** folder inside your **orgs** folder.
> * **Specialists:** Open **Settings > Specialists**, select one, and copy its **Instructions**. Note its description, skills, and connectors, too. Repeat for each Specialist.

> [accordion] How do I get my files without the app?
>
> Files that the standalone Claude Science app saved to your projects, like figures and reports, are ordinary files on the computer or server where you used the app.
>
> 1. Search the **orgs** folder for one word from the file's name, such as "figure". If you [chose another location](#what-if-i-used-another-computer-or-a-server-or-uninstalled-the-app), search its **orgs** folder too.
>    * **Mac or Linux:** In a terminal, run `find ~/.claude-science/orgs -iname "*figure*"` to list each match's path. On a Mac, paste a path in **Go > Go to Folder** in Finder.
>    * **Windows:** Paste `%USERPROFILE%\.claude-science\orgs` in File Explorer's address bar, then search for `*figure*`.
>    * **If you don't see your file:** Search for its extension instead, like `*.csv` in place of `*figure*`. Names in this folder leave out accented and non-English letters, and a file renamed in the app may still have its old name.
> 2. Copy the files you need. Each version is a separate file, with a name like `v1a2b3c4d_Figure2.png`. Don't move, rename, or edit the originals, so you can still add them to Claude.
>
> These steps don't include chats. To get your chats, or copy your files all at once, see [How do I read my chats without the app?](#how-do-i-read-my-chats-without-the-app)

> [accordion] How do I read my chats without the app?
>
> Add them to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science). If you can't, and you're allowed to use [Claude Code](https://code.claude.com/docs/en/overview) with those chats, it can read them and save them on your computer, along with copies of your files.
>
> 1. Fully quit the standalone Claude Science app (on a server, run `claude-science stop`), and start Claude Code on the same computer or server.
> 2. Paste this prompt into Claude Code. If you started the app with `--data-dir` or `--config`, add your data folder's path to the prompt.
>
> ```text wrap theme={null}
> Export all my Claude Science app chats from the operon-cli.db files in ~/.claude-science/orgs, and in the data_dir of ~/.claude-science/config.toml if it has one, to Markdown in a new folder, and copy my saved files there under the names they have in the app, if my disk has room for them. Work from copies, including any -wal files, and don't change the originals. On Windows, you can read them with the built-in winsqlite3.dll.
> ```
>
> If you can't use Claude Code, see [What if my organization doesn't allow adding my app work to Claude?](#what-if-my-organization-doesnt-allow-adding-my-app-work-to-claude)

> [accordion] What happens to running jobs when my app access ends?
>
> Jobs that Claude [sent to a cluster or server over SSH](https://claude.com/docs/claude-science/remote-compute-clusters.md#running-jobs) keep running until they finish or reach their time limit, but their results don't move to Claude automatically. For a smooth transition, we recommend only starting jobs in the app that will finish before your access ends. As soon as a job finishes, have Claude save the results you need as artifacts.
>
> To get the results of a job that's still running when your access ends, or files over about 100 MB that stayed on your cluster or server:
>
> 1. Before your access ends, go to **Settings > Compute** in the app, select your host, and note its **Scratch directory**.
> 2. Once the job finishes, log in to your cluster or server and run `ls -lt <scratch directory>/.claude-science/jobs/`. Each job has its own folder, with the most recently changed first.
> 3. Copy the files you need from the job's folder.
>
> If you didn't note the scratch directory, try common locations like `$SCRATCH`, `$WORK`, `/scratch/$USER`, `~/scratch`, or `~/.claude-science-scratch`.
>
> Modal jobs also keep running and billing, but their results can be lost. If one might not finish in time, [have Claude write its results to a Modal Volume](https://claude.com/docs/claude-science/compute-providers.md#running-cloud-jobs) when starting it.

> [accordion] Do Claude Science plugins work in Claude Code?
>
> Not yet. You can use Claude Science in chats in Claude on the web and in the Claude desktop app.

> [accordion] How do I download a file after I add it to Claude?
>
> Open the project on claude.ai or in the Claude desktop app, and select **Files** or **Context**, whichever you see. Open the file, then select the **Download** icon. Some file types, like `.exe` and `.js`, can't be downloaded.

> [accordion] Who can see my work after I add it?
>
> Projects you add are private to you until you share them. On Team and Enterprise, they're stored in your organization's account, and your organization may be able to access them, like through data exports.

## Admin FAQs

> [accordion] What do I need to do?
>
> After the transition, access is simpler. Members use Claude Science in the same place as their other work in Claude, and you no longer manage a separate app. Some settings from the Claude Science app don't carry over, so review your Claude settings before you turn it on. Some features, like searching scientific databases and connecting to remote compute, may not be available for your organization. If your organization has zero data retention for Claude Code, follow [these steps](https://claude.com/docs/claude-science-in-claude/overview.md#organizations-with-zero-data-retention) in place of steps 1 and 2 below. If it has HIPAA compliance enabled, start with [the steps for HIPAA organizations](https://claude.com/docs/claude-science-in-claude/overview.md#hipaa-organizations).
>
> Once Claude Science in Claude is available for your organization, follow these steps, even if member access to the standalone app has already ended:
>
> 1. If Chat and Cowork unified is off, go to **Organization settings > Capabilities**, make sure **Cloud code execution and file creation** is on, then turn on **Chat and Cowork unified**. If you see a list of custom roles, check that only the ones you want are selected. To keep Chat and Cowork unified off, [set up Claude Science for Cowork](https://claude.com/docs/claude-science-in-claude/overview.md#organizations-without-chat-and-cowork-unified) in place of steps 1 and 2.
> 2. Go to **Organization settings > Claude Science**, select **Set up**, and follow the steps to turn on Claude Science in Claude. Having the standalone Claude Science app turned on doesn't do this for you. Network access in **Set up** applies to your whole organization and usually starts on. If you use custom roles, members who should use Claude Science also need **Chat**, **Code execution and file creation**, and **Chat and Cowork unified** in **Organization settings > Roles**.
> 3. If you see **Allow members to add previous Claude Science app work**, make sure it's on, so members can add their app work and keep working on it in Claude.
> 4. On Enterprise, check that the right members have access. In set-up, if you limited the app by role, **Only certain groups** starts selected. If you keep it, no connectors are added, and no plugins turn on until you [add groups](https://support.claude.com/en/articles/13837433-manage-plugins-for-your-organization) at the end of set-up. To add groups later, go to [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science) and select **Set access** next to each set of plugins. For adding app work, go to **Organization settings > Roles** and, if you see **Add previous Claude Science app work**, turn it on in the [custom roles](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans) that need it.
> 5. To let members [save their own API keys](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#save-an-api-key-for-a-site) for sites that plugins list, turn on **API keys for plugins** in **Organization settings > Capabilities**. Saved keys work only for code that runs in the cloud.

> [accordion] What if I don't turn it on, or it isn't available for my organization yet?
>
> After access to the Claude Science app ends, members can use Claude Science in Claude once it's available for your organization and you turn it on. Their app work stays where it is, but they can't use the app to access it.
>
> We're adding support for more organizations. To check yours, go to [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science).
>
> * **If you're waiting for access:** We'll email you when you can turn it on. In the meantime, members may be able to add their app work to Claude if **Allow members to add previous Claude Science app work** is on.
> * **If your data and compliance configuration isn't supported yet:** As an Owner or Primary Owner, go to **Organization settings > Claude Science**. If **Allow members to add previous Claude Science app work** is available, you can turn it on so members can add their work to Claude. If you use custom roles, also turn on **Add previous Claude Science app work** in **Organization settings > Roles**. If it's unavailable or you leave it off, ask members to keep their own copies of the files and chats they need. Members who still have access to the standalone app can download files and export chats until it ends. See "How do I download my work from the app?"
> * **If your organization has HIPAA compliance enabled:** Members can't add work after March 31, 2027.

> [accordion] What changes for members in the app?
>
> * On Team, access to the standalone app ended on December 16, 2026. Point members to [Get your work after app access ends](#get-your-work-after-app-access-ends).
> * On Enterprise, members who have used the app before can keep using it where it's already installed until January 8, 2027.
> * Members who haven't used the Claude Science app before can't download it, and may not be able to sign in to it. They can use Claude Science in Claude once it's available for your organization and you turn it on.
> * In the Claude Science app, members who still have access see a notice with the date it ends. It may prompt them to add the work they'd like to continue in Claude, and say their admin may need to set this up first.

> [accordion] How do members move their app work, and can I prevent it?
>
> Members choose which work to add at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), from the computer where they used the app. "What comes over, and what doesn't?" lists what's included. They can include work they did in another organization or account (like an individual plan they used before your team's plan) if it is stored on their computer. Some organizations' work can't be added to another. Members can send you their list of allowed websites to add for your organization.
>
> To prevent members from adding work to your organization, turn off **Allow members to add previous Claude Science app work**. Members' work stays where it is, and they can add it later if you turn the setting on. Organizations with HIPAA compliance enabled can't add work after March 31, 2027. Ask members to keep their own copies of what they need. Members who still have access to the standalone app can download files and export chats until it ends. See "How do I download my work from the app?"
>
> This setting doesn't stop members from adding your organization's work to another organization or account they use. That copy follows the other organization's or account's settings.
>
> * **If your data and compliance configuration isn't supported yet:** If the setting is available, it's off until you turn it on.
> * **Team:** The setting is on, unless you turned off the app's setting, "Allow members to access Claude Science work previously saved on their computer." Either way, it starts on when you first go through **Set up**, so turn it off there if you don't want it.
> * **Enterprise:** Until you first go through **Set up**, this setting matches what you chose in the app, or is off if you didn't choose. In **Set up**, it's on by default, so turn it off there if you don't want it.

> [accordion] Do my organization's app settings carry over automatically?
>
> Mostly no. For most Team organizations, the app's setting for previously saved work carries over to **Allow members to add previous Claude Science app work** until you first go through **Set up**, where it starts on. Review plugins, connectors, network access, and memory when you set up Claude Science in Claude. Modal, NVIDIA BioNeMo NIM, and custom connector settings don't come over. Your organization's [package mirror](https://claude.com/docs/claude-science-in-claude/tools-and-environments.md#use-a-package-mirror) carries over to the virtual machine on members' computers.
>
> Where SSH is available, your organization's **SSH** setting carries over, and members connect each machine again. **Remote Control** is a [separate setting](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#team-and-enterprise-plans), so you can leave it off and still allow SSH.

> [accordion] Which data and reporting controls apply?
>
> Work that members add is stored in your organization's Claude account. Work that isn't added stays where it is.
>
> * **Team:** Copies added to Claude are kept under our [standard data retention practices](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data).
> * **Enterprise:** Added projects and the chats inside them follow your organization's data retention settings for projects. Other items, like artifacts, skills, and memories, may follow different rules.

## For members and admins

> [accordion] Does pricing or billing change?
>
> No. Claude Science is still included in your plan, with nothing separate to buy.
>
> * **Pro, Max, and Ultra:** Usage counts toward the same limits as the rest of Claude, and usage credits work as they do today.
> * **Team:** Usage counts toward the same limits as the rest of Claude, and your organization's extra usage settings still apply.
> * **Enterprise:** Usage is billed as it is today, under your organization's existing usage and spend settings.

> [accordion] Does Life Sciences Verification Program (LSVP) access carry over?
>
> Yes, [LSVP](https://support.claude.com/en/articles/16975617) access carries over. On Team and Enterprise, your organization's approval stays in place. If your admin has assigned you one approved use case, it applies in Claude chats. If you have more than one, counting High-risk use cases, see [how to choose a use case for each chat](https://support.claude.com/en/articles/16975617). Ask your admin if you're not sure what you have. On Enterprise, access still follows the custom roles the program is assigned to.

> [accordion] I have more questions. Where do I go?
>
> Contact [Claude support](https://support.claude.com/en/articles/9015913-how-to-get-support). Members can ask their admin about organization settings. Admins can read [Claude Science admin controls](https://claude.com/docs/claude-science/admin-controls.md), and Enterprise admins can contact their Anthropic account team.
