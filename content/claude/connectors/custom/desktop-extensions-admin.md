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

# Manage desktop extensions for your organization

> Upload desktop extensions for a Team or Enterprise organization, choose which extensions members can install, or block desktop extensions on their computers.

Desktop extensions run on your members' computers and can use files and tools there. Unless you limit them, members choose which extensions to install, so decide which ones you want to allow. On [Team and Enterprise plans](https://claude.com/pricing), you can give members the extensions your organization builds, limit them to a list, or turn extensions off. Each control has limits, so read [what happens to extensions members already have](#what-happens-to-extensions-members-already-have) before you rely on a list.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Installing an extension on your own computer**: see [Install a local connector in the desktop app](https://claude.com/docs/connectors/custom/add-unlisted.md#install-a-local-connector-in-the-desktop-app)
> * **Building an extension**: see [Build a desktop extension with MCPB](https://claude.com/docs/connectors/building/mcpb.md)
> * **Running Claude Desktop on your own model provider**: see [MCP, plugins, skills, and hooks](https://claude.com/docs/third-party/claude-desktop/extensions.md)

## How you control desktop extensions

A desktop extension is a local [MCP](https://claude.com/docs/connectors/building/mcp.md) server, packaged as an `.mcpb` file, that a member installs in Claude Desktop. You can use these controls together:

| Control | What it does for you | Who sets it |
| - | - | - |
| [Upload](#upload-an-extension-for-your-organization) | Members can install your extension from the directory in Claude Desktop | An Owner, or on Enterprise plans a member whose custom role sets **Libraries** to **Can manage** |
| [Allowlist](#limit-which-extensions-members-can-install) | Members can install the extensions on your list | An Owner, or on Enterprise plans a member whose custom role has **Owner access**, turns it on |
| [Block all](#block-all-desktop-extensions) (Enterprise, beta) | Extensions stop working for accounts in your organization | An Owner, or a member whose custom role has **Owner access** |
| [Device keys](#set-device-keys-for-desktop-extensions) | Extensions or the directory are off on a computer, or members can't install unsigned extensions there | An IT administrator |

For example, your company builds an extension that looks up orders in an internal database, and you don't want members to install any other extension. You upload yours, add it to the allowlist, and turn on the allowlist. Members then install it from the directory.

## Upload an extension for your organization

When you upload an extension, Claude adds it to your organization's connectors. Members then install it themselves. An extension you upload is only for your organization, and the `name` in its `manifest.json` needs to be unique. To upload an extension:

**1. Open organization connectors**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors) or **Organization settings > Plugins > Connectors**.

**2. Start the upload**

If the **Allowed extensions** row has **Upload desktop extension** beside **Add desktop extensions**, select it. Otherwise, select **Add**, then **Custom**, and then **Desktop**.

**3. Choose the file**

Select the `.mcpb` or `.dxt` file. Claude shows **Extension uploaded.**

While the [allowlist](#limit-which-extensions-members-can-install) is off, members can find your extension in the directory. If the allowlist is on, add your extension to it:

**1. Open the extension's details**

In [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors), open the three-dot menu on the extension's row and select **See details**.

**2. Add it to the allowlist**

Select **Add to your team**. Claude shows **Extension added to allowlist.**

Send members the steps in [Get a desktop extension from your organization](https://claude.com/docs/connectors/custom/add-unlisted.md#get-a-desktop-extension-from-your-organization).

### Update or delete your extension

In [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors), open the three-dot menu on the extension's row and choose one of these:

* **Upload new version**: choose a file whose `manifest.json` has a higher `version` and the same `name`. For members who installed it from the directory, Claude Desktop downloads the update and asks whether they want it when they next open the app
* **Delete**: remove the extension from your organization, and then confirm. Copies that members installed stay on their computers and keep running while the allowlist is off

## Limit which extensions members can install

With the allowlist on, members can install the extensions on your list from the directory. They can't install other extensions from the directory, or any extension from an `.mcpb` file, so upload the ones your organization builds. Build your list before you turn on the allowlist, so that members keep the extensions they need.

The allowlist is off by default, unless your organization's configuration turns it on. To build your list and turn on the allowlist:

**1. Find the allowlist**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors) and find **Allowed extensions**. It's under **Desktop extension allowlist** or, on some Enterprise plans, **Claude Desktop**.

**2. Build the list**

Select **Add desktop extensions**, select an extension, and then select **Add to your team**. Repeat for each extension you want to allow, including the ones you uploaded.

**3. Turn on the allowlist**

Turn on the **Limit the desktop extensions that your team can install on their desktop.** toggle. Claude shows **Allowlist enabled.**

On Enterprise plans, a member whose custom role sets **Libraries** to **Can manage** can change the list but not the toggle.

To undo either choice, do one of these in [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors):

* **Take an extension off your list**: open the three-dot menu on its row and select **Remove from allowlist**. For an extension you uploaded, select **See details** first
* **Let members install any extension again**: turn off the **Limit the desktop extensions that your team can install on their desktop.** toggle

### What happens to extensions members already have

With the allowlist on, Claude Desktop checks installed extensions against your list:

* **On your list, installed from the directory**: they keep working while Claude Desktop can check them with claude.ai
* **Installed from the directory and not on your list, or installed from an `.mcpb` file**: Claude Desktop turns them off. The member sees an **Extensions Disabled** dialog, and the extension shows **Disabled** and **Not allowed in your current organization.**

If you add an extension to your list later, members can use it from the directory. For extensions that members already have:

* **Installed from the directory**: if Claude Desktop turned off the extension, it turns back on the next time Claude Desktop checks the allowlist, and the member doesn't need to reinstall it
* **Installed from an `.mcpb` file**: the member needs to install it again from the directory

> [!NOTE]
>
> Don't rely on the allowlist alone to control what runs on a computer. To turn extensions off on a computer, [set a device key](#set-device-keys-for-desktop-extensions).

Note that the allowlist does not guard against individuals tampering with local MCP file contents after installation.

## Block all desktop extensions

On Enterprise plans, you can turn off extensions for your members, including the ones on your list. This control is in beta and needs Claude Desktop 4.29.0 or later. To block all extensions:

**1. Turn on the allowlist**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors) and turn on the **Limit the desktop extensions that your team can install on their desktop.** toggle. Extensions that members installed from the directory and that aren't on your list, and any they installed from an `.mcpb` file, turn off the next time Claude Desktop checks the list.

**2. Block all extensions**

Select **Block all desktop extensions**. In the **Block all desktop extensions?** dialog, select **Block all**.

When Claude Desktop next gets this setting, installed extensions stop working and the extension directory is hidden.

> [!NOTE]
>
> This choice follows the account, so someone who signs in with a personal account on the same computer isn't blocked. To block extensions for every account on a computer, [set a device key](#set-device-keys-for-desktop-extensions). If you already set `isDesktopExtensionEnabled` there, that key decides whether extensions work, even when its value is `true`. The directory stays hidden unless you also set `isDesktopExtensionDirectoryEnabled` to `true`.

To allow extensions again, do one of these in [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors):

* **The ones on your list**: select **Allow only the extensions on the list**
* **Any extension**: turn off the **Limit the desktop extensions that your team can install on their desktop.** toggle and, in the **Allow any desktop extension?** dialog, select **Allow any extension**

## Set device keys for desktop extensions

A device key is a setting that your device management tool installs on a computer, in a configuration profile on macOS or under `HKEY_LOCAL_MACHINE` in the registry on Windows. It applies on that computer whichever account signs in. A key that turns off extensions or the directory takes priority over your organization settings. You can set these keys:

| Key | Value | What members see |
| :- | :- | :- |
| `isDesktopExtensionEnabled` | `false` | Installed extensions stop loading, and members can't install new ones |
| `isDesktopExtensionDirectoryEnabled` | `false` | Members can't install from the directory, including the extensions you uploaded, and the ones they installed from it stop getting updates. While the allowlist is off, they can install an `.mcpb` file they have |
| `isDesktopExtensionSignatureRequired` | `true` | Members can't install an unsigned extension, and see "This extension isn't signed. Ask your administrator to allow it or install a signed version." Unsigned extensions they already have keep working |
| [`developerModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#developermodeenabled) | `false` | The app’s developer tools and the option to install an unpacked extension are unavailable. Unpacked extensions that are already installed keep working |

While none of these keys is set on a computer that signs in to claude.ai, your organization settings decide what members can install there, and unsigned extensions are allowed. For members to install what you upload, don't set either of the first two keys to `false`, and sign your extension if you set the third key to `true`.

Check [Deploy the Claude Desktop policy](https://claude.com/docs/cowork/hipaa-setup.md#deploy-the-claude-desktop-policy) for a sample profile, copying only the extension key, and [Enterprise configuration](https://support.claude.com/en/articles/12622667-enterprise-configuration) for how to deliver keys with your device management tool.

### Confirm that extensions are off on a computer

After you set `isDesktopExtensionEnabled` to `false`, check a managed computer. If your organization [blocks all extensions](#block-all-desktop-extensions), you see the same message with or without the key, so [generate a diagnostic report](https://claude.com/docs/cowork/hipaa-setup.md#confirm-the-claude-desktop-policy-loaded) instead. To check:

**1. Restart Claude Desktop**

Quit Claude Desktop on that computer and open it again.

**2. Open the Extensions page**

In a browser on that computer, open the [**Extensions** page in **Settings**](https://claude.ai/desktop/settings/desktop/extensions). Claude Desktop shows "Extensions are disabled on this device".

## Next steps

* [Build a desktop extension with MCPB](https://claude.com/docs/connectors/building/mcpb.md): package a local MCP server as an `.mcpb` file
* [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md): control the plugins members can install
