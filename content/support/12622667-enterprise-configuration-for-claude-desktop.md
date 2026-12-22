# Enterprise configuration for Claude Desktop

Administrators on Team or Enterprise plans can control Claude Desktop through system policies.

On the Enterprise plan, owners can set several of these controls in Organization settings (beta), with no MDM tool. See **[Manage Claude Desktop from Organization settings](#h_21135034c8)**.

**Note:** Enterprise policy controls at the user-machine level will override the in-app **[allowlist](https://support.claude.com/en/articles/12592343-enabling-and-using-the-desktop-extension-allowlist)**. If you want to use the allowlist, ensure `isDesktopExtensionEnabled` and `isDesktopExtensionDirectoryEnabled` are not set to "false" so the allowlist can populate the available registry.

---

## macOS enterprise configuration

Deploy configuration settings through your MDM solution using configuration profiles. Claude Desktop reads preferences from the domain `com.anthropic.claudefordesktop`. Use your MDM tool (Jamf Pro, Kandji, Microsoft Intune) to deploy configuration profiles to target machines or user groups. Configuration profiles allow you to manage Claude Desktop settings centrally without user intervention.

In Claude Duet for Mac, only computer use and folders follow this profile's computer use, folder, and organization limits. To limit who can sign in to the Mac app, deploy a separate profile. Learn more about **[managing Claude Duet for Mac](https://support.claude.com/en/articles/18942477#h_94c4e5f2cd)**.

**Configuration profile tools:**

- Built-in MDM profile editors (Jamf Pro, Kandji, Intune)

- **[ProfileCreator](https://github.com/profileCreator/ProfileCreator/)** - Profile management

- **[iMazing Profile Editor](https://imazing.com/profile-editor)** - Configuration profiles

---

## Windows enterprise configuration

Deploy configuration settings through your enterprise management solution using **[Group Policy](https://learn.microsoft.com/en-us/previous-versions/windows/desktop/policy/group-policy-objects)** or Intune policies. Settings can be configured at machine-wide (HKLM) or per-user (HKCU) level. If any setting is configured at the machine level, Claude Desktop ignores all user-level settings, including ones that aren't set at the machine level.

```
# Set machine-wide settings (recommended)
if (-not (Test-Path "HKLM:\SOFTWARE\Policies\Claude")) { New-Item -Path "HKLM:\SOFTWARE\Policies\Claude" -Force }
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Claude" -Name "disableAutoUpdates" -Value 0 -Type DWord
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Claude" -Name "autoUpdaterEnforcementHours" -Value 72 -Type DWord
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Claude" -Name "isDesktopExtensionEnabled" -Value 1 -Type DWord
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Claude" -Name "isDesktopExtensionDirectoryEnabled" -Value 1 -Type DWord
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Claude" -Name "isLocalDevMcpEnabled" -Value 1 -Type DWord
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Claude" -Name "isClaudeCodeForDesktopEnabled" -Value 1 -Type DWord
```

---

## Enterprise policy options

| **Key**                              | **Type**        | **Default**  | **Description**                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| ------------------------------------ | --------------- | ------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `allowedWorkspaceFolders`            | string[] (JSON) | Unrestricted | Filepath or filepaths the user can mount to Cowork<br>Enterprise plan: also available in Organization settings.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| `autoUpdaterEnforcementHours`        | Integer (1-72)  | 72           | Hours before forcefully restarting Claude to apply a prepared update<br>Enterprise plan: also available in Organization settings.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| `disableAutoUpdates`                 | Boolean         | false        | Disable automatic updates. Set this when your MDM manages Claude Desktop versions; leave unset to let the app self-update after a one-time provisioned install. See **[Deploy Claude Desktop for Windows](https://support.claude.com/en/articles/12622703-deploy-claude-desktop-for-windows)**.<br>Enterprise plan: also available in Organization settings.                                                                                                                                                                                                                                                                                                                                   |
| `disableConnectorSignInInApp`        | Boolean         | false        | When true, a connector sign-in started in Claude Desktop finishes in the browser. When false, Claude Desktop can finish it in the app. This setting does not cover a sign-in that a local Code session or Cowork task runs for its own MCP server. A misspelled value counts as true. Quit and reopen Claude Desktop after a change. Requires Claude Desktop 2.26454.0 or later.                                                                                                                                                                                                                                                                                                               |
| `effortLevel`                        | string          | null         | Sets the default effort level (`low`, `medium`, `high`, `xhigh`, or `max`) for Claude Code sessions in Claude Desktop. The managed value applies fresh at the start of every session, even if someone changed the effort level from the picker in an earlier session. Requires Claude Desktop version 1.25927.0 or later. Doesn't apply to Cowork sessions in Claude Desktop.                                                                                                                                                                                                                                                                                                                  |
| `forceLoginOrgUUID`                  | string / array  | null         | Require login to belong to a specific organization. Accepts a single UUID string, which also pre-selects that organization during login, or an array of UUIDs where any listed organization is accepted without pre-selection. Login fails if the authenticated account does not belong to a listed organization. To list more than one organization, see **[Set forceLoginOrgUUID for multiple organizations](#h_403de560dd)** below.                                                                                                                                                                                                                                                         |
| `isClaudeCodeForDesktopEnabled`      | Boolean         | true         | Enable Claude Code access in desktop                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| `isDesktopExtensionEnabled`          | Boolean         | true         | Enable/disable extensions<br>Enterprise plan: also available in Organization settings.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| `isDesktopExtensionDirectoryEnabled` | Boolean         | true         | Enable extension directory access<br>Enterprise plan: also available in Organization settings.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| `isLocalDevMcpEnabled`               | Boolean         | true         | Enable local MCP servers<br>Enterprise plan: also available in Organization settings.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| `secureVmFeaturesEnabled`            | Boolean         | true         | Enable **[Cowork](https://support.claude.com/en/articles/13345190-getting-started-with-cowork)** tasks that run on the user's computer. Tasks that run in the cloud aren't affected. To turn those off, owners use Organization settings, such as the Cowork in the cloud setting and the Chat and Cowork unified setting.                                                                                                                                                                                                                                                                                                                                                                     |
| `coworkEDRIntegration`               | string          | Not set      | Full path of your EDR vendor's signed sensor package on the user's computer (beta). If it isn't set, no package is installed. On Windows, set this under `HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Claude`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| `coworkEDRIntegrationVendor`         | string          | Not set      | Your EDR vendor's ID, in lowercase. On Windows, set this under `HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Claude`. Learn more about **[running your EDR sensor in Claude Cowork](https://support.claude.com/en/articles/17828685-run-your-endpoint-detection-and-response-edr-sensor-in-claude-cowork)**.                                                                                                                                                                                                                                                                                                                                                                                           |
| `computerUseEnabled`                 | Boolean         | Not set      | Set to false to turn off computer use on this computer, for every account. This doesn't turn off folders in Claude Duet for Mac. True doesn't turn it on. Requires Claude Desktop version 5.1231.0 or later. On Windows, set it as a `DWORD` value of `0` under `HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Claude`. While `HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Claude` holds any value, Claude Desktop doesn't read `HKEY_CURRENT_USER\SOFTWARE\Policies\Claude`. Before you deploy it, see **Keep computer use off on a computer** in **[Set up computer use for Team and Enterprise plans](https://support.claude.com/en/articles/18483812-set-up-computer-use-for-team-and-enterprise-plans)**. |
| `quickWriteEnabled`                  | Boolean         | Not set      | Set to true to allow quick write on this computer, or false to turn it off. True doesn't turn it on for anyone. If the computer has any Claude Desktop device policy and this key isn't set, quick write is off. See **[Control quick write](#h_4097e36d61)** below. Requires Claude Desktop 19.28495.0 or later.                                                                                                                                                                                                                                                                                                                                                                              |

Setting any Claude Desktop policy key hides the **Release channel** setting, and that device follows Stable. A device already on Latest keeps its version until a newer Stable version comes out. Learn more about **[choosing a release channel](https://support.claude.com/en/articles/10065433-install-claude-desktop#h_ac219b3bde)**.

**Note:** If your policy template doesn't list `disableConnectorSignInInApp`, add the key by hand. If your MDM profile holds only app-behavior keys like this one, a user's or bootstrap server's value for another one (such as `disableAutoUpdates`) is ignored. Put all the keys you use in the profile.

---

## Control quick write (beta)

Quick write lets people on Free, Pro, Max, and Ultra plans hold a key to dictate in almost any app, or ask Claude to write for them. This policy covers people who use a personal Free, Pro, Max, or Ultra account on a managed computer.

On a computer with a Claude Desktop device policy, quick write is off unless that policy sets quickWriteEnabled to true. On other computers, it's available to people on the Free, Pro, Max, and Ultra plans. A value of false from any source turns it off. Setting true doesn't turn it on for anyone, and doesn't make it available on the Team or Enterprise plans.

- **macOS:** Add `quickWriteEnabled` as a Boolean in a configuration profile for `com.anthropic.claudefordesktop`.

- **Windows:** Set `quickWriteEnabled` as a `REG_DWORD` (`1` for true, `0` for false) under `HKLM\SOFTWARE\Policies\Claude`.

- **Linux:** Set `quickWriteEnabled` in `/etc/claude-desktop/managed-settings.json`.

The change takes effect the next time Claude Desktop starts. A policy that Claude Desktop can't read also leaves quick write off.

When quick write is off, its section in Settings is hidden, the keys stop working, and no requests are sent. Other voice features in Claude Desktop are unaffected. Nothing saved is deleted. If the policy later allows quick write, the person's **Dictate anywhere** setting and "Always" answers apply again without a new prompt.

---

## Manage Claude Desktop from Organization settings (beta)

On the Enterprise plan, owners can set these Claude Desktop controls in Organization settings (beta), with no MDM tool needed, unless you need what an MDM key adds.

- **Turn off “Auto-updates” in [Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities):** Claude Desktop stops checking for and downloading updates. Users can still update from the app menu, and a downloaded update still installs.

- **Allow workspace folders in [Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities):** Choose “Allow only the folders on the list,” or turn it off to allow none. Mark a folder “Read only” and Claude’s file tools can’t change files there.

  - **Limitations:** “Read only” covers Claude’s file tools only. In the Code tab, commands, MCP servers, and hooks can still change those folders and reach others, and it’s ignored on folders holding Claude Desktop’s own data, such as a home folder. It doesn’t apply over SSH to Windows. Each computer uses its own OS list, and SSH sessions use the list of the computer they start from. WSL and localhost SSH are blocked when folders are limited. Missing folders aren’t created.

- **Turn off “Allow local MCP servers” ([Organization settings > Plugins > Connectors](https://claude.ai/admin-settings/connectors)):** Local MCP servers that users add don’t start. Desktop extensions can still run local servers, so also choose “Block all desktop extensions” to stop those.

- **Choose “Block all desktop extensions” ([Organization settings > Plugins > Connectors](https://claude.ai/admin-settings/connectors)):** Installed extensions stop working and none can be installed.

If a policy on the computer sets the matching key, the policy wins on that computer, even if it’s less strict. For Auto-updates, `autoUpdaterEnforcementHours` counts too. Folder, local MCP server, and extension settings apply only while a member is working in your organization. The auto-update setting applies across every organization they belong to. None of these settings apply to a personal account. These settings need Claude Desktop 4.29.0 or later.

To limit Claude Desktop to accounts in your organization, set `forceLoginOrgUUID` through MDM or use tenant restrictions. Learn more about **[tenant restrictions](https://support.claude.com/en/articles/13198485-enforce-network-level-access-control-with-tenant-restrictions)**.

---

## Set `forceLoginOrgUUID` for multiple organizations

To accept more than one organization, set `forceLoginOrgUUID` to a JSON array of organization UUIDs, saved as a single string value.

**Windows**

Use a string value (REG_SZ) whose data is the JSON text. Don’t use a multi-string value (REG_MULTI_SZ).

```
if (-not (Test-Path "HKLM:\SOFTWARE\Policies\Claude")) { New-Item -Path "HKLM:\SOFTWARE\Policies\Claude" -Force }
New-ItemProperty -Path 'HKLM:\SOFTWARE\Policies\Claude' -Name forceLoginOrgUUID -PropertyType String -Value '["<uuid-1>","<uuid-2>"]' -Force
```

**macOS**

In your configuration profile for the `com.anthropic.claudefordesktop` domain, set the key as a string that contains the JSON text:

```
<key>forceLoginOrgUUID</key>
<string>["<uuid-1>","<uuid-2>"]</string>
```

Claude Desktop reads this setting when it launches. After you change it, quit and reopen Claude Desktop. To check the value the app read, go to **Help > Troubleshooting > Generate Diagnostic Report**.