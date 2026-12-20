# Install Claude Desktop

The Claude desktop apps bring Claude's capabilities directly to your computer, allowing for seamless integration with your workflow.

## Availability

Claude Desktop is available on macOS, Windows, and Linux (beta). What you can do depends on your plan:

| **Feature**   | **Free** | **Pro** | **Max** | **Ultra** | **Team** | **Enterprise** |
| ------------- | -------- | ------- | ------- | --------- | -------- | -------------- |
| Chat          | ✅        | ✅       | ✅       | ✅         | ✅        | ✅              |
| Claude Code   |          | ✅       | ✅       | ✅         | ✅        | ✅              |
| Claude Cowork |          | ✅       | ✅       | ✅         | ✅        | ✅              |

## System Requirements

- macOS: macOS 13 (Ventura) or higher

- Windows: Windows 10 or higher

- Linux: Ubuntu 22.04 LTS+ or Debian 12 (bookworm)+, on x64 or arm64

## Installation steps for mac OS and Windows

1. Visit the **[Claude downloads page](https://claude.ai/download)**.

2. Select the appropriate version for your operating system:

  - For Mac users, find **macOS** and click "Download."

  - For Windows users, find **Windows** and click "Download."

Once the download is completed:

1. Open the file to complete installation.

2. Launch Claude from your Applications folder (Mac) or Start menu (Windows).

3. Sign in with your account to get started.

## Installation steps for Linux

### Install using apt

On Linux, you can install Claude Desktop from Anthropic’s apt repository rather than as a downloaded .deb file so that updates arrive through your system's normal package updates rather than in-app.

1. On Ubuntu or Debian, open a terminal and run:
​

```
sudo curl -fsSLo /usr/share/keyrings/claude-desktop-archive-keyring.asc https://downloads.claude.ai/claude-desktop/key.asc
echo "deb [signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" | sudo tee /etc/apt/sources.list.d/claude-desktop.list
sudo apt update && sudo apt install claude-desktop
```

2. Launch Claude from your applications menu, or run `claude-desktop` from a terminal, and sign in.

**Keeping Claude Desktop up to date on Linux**

The app doesn't update itself. Updates arrive with your system's regular package updates (`sudo apt update && sudo apt upgrade`).

### Install using file download

**Note:** Downloading the .deb will not opt you into regular package updates. We highly recommend that you install using apt, or set up the apt repo using the steps above.

If you can’t install Claude Desktop using apt, you can install it by downloading a .deb file instead:

1. Visit the **[Claude downloads page](https://claude.ai/download)**.

2. Find the .deb for your architecture (x64 or arm64) and click "Download."

3. From the folder you downloaded the .deb file, run: `sudo apt install ~/Downloads/claude-desktop_amd64.deb`

4. Launch Claude from your applications menu (or run `claude-desktop`), then sign in.

### Verify the download on Linux (optional)

Verify the signing key fingerprint before trusting it:

1. Run: `gpg --show-keys /usr/share/keyrings/claude-desktop-archive-keyring.asc`

2. Confirm the output matches: `31DD DE24 DDFA B679 F42D 7BD2 BAA9 29FF 1A7E CACE`

### Current limitations when you use Claude Desktop on Linux

- Computer use isn't available.

- Dictation in chats works, but the **Dictate a new chat message** shortcut isn't available. On Free, Pro, Max, and Ultra plans, you can use quick write (beta) to dictate in almost any app on X11. Learn more about **[using quick write in Claude Desktop](https://support.claude.com/en/articles/18981055)**.

- Quick Entry, the global hotkey, works on X11. On native Wayland, it relies on your desktop's GlobalShortcuts portal.

---

## Choose a release channel

Release channels are available on all plans, in Claude for Mac and Claude for Windows. It isn’t available on Linux, Microsoft Store installs, or on computers where your IT team has set a Claude policy.

A release channel sets which version of Claude Desktop you get when the app updates:

- **Stable:** The default. Gets new versions less often, after more testing, so it's more reliable. Fixes and new features can reach you a few days later than on Latest.

- **Latest:** Gets a new version about once a day, so fixes and new features reach you sooner. It can be less reliable than Stable.

### Change your release channel to Latest

To get new versions sooner, change your release channel to Latest:

1. Navigate to **Settings > Desktop app**.

2. Under **Release channel**, select "Latest."

The change applies to the computer you're using, the next time Claude Desktop checks for updates. To check right away, close Settings, then select **Claude > Check for Updates** on Mac or **Help > Check for Updates** on Windows. While you're on Latest, **About Claude** shows "latest" after the version number.

### Change your release channel to Stable

To change your release channel to Stable:

1. Navigate to **Settings > Desktop app**.

2. Next to **Release channel**, select "Stable."

**Important:** Going back to Stable doesn't replace the version you have. Claude Desktop only moves to newer versions, so you keep your Latest version until a newer Stable version comes out. Until then, you don't receive Stable updates, including urgent fixes, which can contain security fixes. If a Latest update has already downloaded, it still installs when you restart. Don't reinstall Claude Desktop to get back sooner, because reinstalling can put data stored on your computer at risk, especially on Windows.

## If you can't choose a release channel

- **Your computer is managed:** If your IT team has set any Claude policy on your computer, **Release channel** doesn't appear. Claude Desktop follows Stable, even if you chose Latest before.

- **You installed Claude for Windows with an older installer:** **Release channel** is grayed out. To change your release channel, reinstall Claude Desktop from the **[Claude downloads page](https://claude.ai/download)**. Reinstalling can put data stored on your computer at risk, so save anything you need first.

- **Your version is out of date:** Update to Claude Desktop 4.29.0 or later.

- **You use Claude Desktop on a cloud provider:** **Release channel** doesn't appear. Your IT team sets the channel. Learn more about **[the release channel setting](https://claude.com/docs/third-party/claude-desktop/configuration#releasechannel)**.

---

## Desktop extensions

Desktop extensions transform how you connect Claude to your desktop applications and data. Similar to browser extensions, these secure, installable packages let you:

- **Connect Claude to your desktop apps with one click**: Install extensions that integrate with your local files, calendars, emails, and messaging apps.

- **Access a curated directory of extensions**: Browse verified extensions directly within Claude Desktop, including options like filesystem access and iMessage.

- **Enjoy enterprise-ready security**: Extensions use code signing, encrypted storage for sensitive data like API keys, and enterprise policy controls.

To explore desktop extensions, navigate to **Settings > Desktop app** and select "Manage" next to **Extensions** (or **Settings > Extensions** in the older Settings layout) within the Claude Desktop app after installation.

**Note:** If you’re a developer who wants to list a desktop extension (a local MCP server for Claude Desktop) in the directory, submit it through the **[desktop extension submission form](https://clau.de/desktop-extention-submission)**. To submit a plugin or a remote connector instead, use the **[developer portal](https://claude.ai/directory/manage)**. See **[Submitting your plugin](https://claude.com/docs/plugins/submit)** for what each route accepts.

Read more about desktop extensions in our **[Getting Started with Local MCP Servers on Claude Desktop](https://support.claude.com/en/articles/10949351-getting-started-with-local-mcp-servers-on-claude-desktop)** article.

---

## Claude Cowork

Claude Cowork is available for all paid plans (Pro, Max, Ultra, Team, Enterprise) using the Claude Desktop app on macOS, Windows, and Linux (beta).

Users on paid Claude plans can access Cowork in Claude Desktop. Cowork brings Claude Code's agentic capabilities to a visual interface, allowing you to hand off complex, multi-step tasks without using a terminal.

**Note:** If your message box doesn’t show "Chat" and "Cowork" options, you have the new Claude experience. What Cowork does is available from any conversation, and tasks run in the cloud. Tasks that use files or apps on your computer need Claude Desktop open. Learn more in **[Claude Cowork and chat are one Claude](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude)**.

With Cowork, Claude can:

- Access your local files directly without manual uploads.

- Work on long-running tasks like research synthesis, file organization, and document generation.

- Coordinate parallel workstreams for complex projects.

- Deliver professional outputs like spreadsheets with working formulas and formatted presentations.

When Cowork runs code on your computer, it uses an isolated virtual machine. File reads and writes are limited to folders you connect, and network access follows your egress settings.

To learn more, see **[Get started with Cowork](https://support.claude.com/en/articles/13345190-get-started-with-cowork)**.

**Setup requirements for Claude Cowork and Unified Claude on Linux**

Cowork and Unified Claude on Linux has its own setup requirements. Before it can start, your machine needs:

- **About 25 GB of free disk space for the workspace image, and at least 8 GB of RAM.** The workspace uses 4 GB while it's running.

- **Virtualization (optional)**. With unified Claude, tasks run in the cloud, so virtualization isn't mandatory. It's only needed for Claude to run commands on your computer. To understand what runs on the local virtual machine, see this Trust Center article: **[Claude Cowork desktop security architecture overview](https://trust.anthropic.com/resources?s=2a7bbzo1lyymvdt551q7kl&name=claude-cowork-desktop-security-architecture-overview)**.

  - **Hardware virtualization (KVM).** Most computers support this, but it's sometimes turned off in firmware. If Cowork says virtualization isn't available, enable it in your BIOS or UEFI settings and restart.

  - **Permission to use virtualization.** Add yourself to the KVM group, then log out and back in: `sudo usermod -aG kvm $USER`

  - **QEMU and supporting packages.** Installing Claude with apt install pulls these in automatically.

    - If you installed the .deb file directly on x64, run `sudo apt install qemu-system-x86 ovmf virtiofsd`

    - On arm64, run `qemu-system-arm qemu-efi-aarch64 virtiofsd` instead