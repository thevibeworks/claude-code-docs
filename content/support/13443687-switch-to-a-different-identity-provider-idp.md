# Switch to a different Identity Provider \(IdP\)

If your parent organization is enrolled in Centralized Management, parent Owners and Admins manage identity providers, SSO certificates, and verified domains at **admin.claude.com** instead. Learn more about **[getting started with Centralized Management](https://support.claude.com/en/articles/18232924)**.

This guide walks you through the process of migrating your Claude or Console organization from one identity provider to another while preserving user access and avoiding disruption.

**Note:** This process applies to organizations that already have SSO configured. If you're setting up SSO for the first time, see **[Setting up single sign-on (SSO)](https://support.claude.com/en/articles/13132885-setting-up-single-sign-on-sso)**.

## Before you begin

- Confirm you have the required role:

  - **For Team or Enterprise plans:** You must be an Owner or Primary Owner.

  - **For Claude Console:** You must be an Admin.

- Notify your users in advance that they will be temporarily signed out during the migration.

- Schedule the switch during a low-disruption period.

- Ensure that the SSO and SCIM email attribute for all users in your new IdP exactly matches what was used with your previous IdP. If these email addresses don't match exactly, users will be provisioned with duplicate accounts.

## Steps to switch your IdP

1. **Disable SCIM pushes from your current IdP** (if applicable): Stop Create/Update events on your current IdP's side to prevent any sync signals from being sent during the migration.

  1. For more information about SCIM, see **[Setting up JIT or SCIM provisioning](https://support.claude.com/en/articles/13133195-setting-up-jit-or-scim-provisioning)**.

2. **Switch provisioning mode to "Invite only"** (if applicable): Wait approximately one hour after disabling SCIM pushes, then navigate to the "Organization and access" page on **all** connected Claude organizations (claude.ai/admin-settings/organization) and the "Security" page on **all** connected Console organizations (platform.claude.com/settings/security). Under **Global SSO Configuration**, set the provisioning mode to "Invite only."

  1. This stops SCIM from automatically managing users—users remain in the organization but are no longer subject to SCIM events.

3. **Delete the SCIM directory** (if applicable): Click "Manage SCIM" > "Delete Directory." When in invite only mode, deleting the directory will not trigger directory sync events, including user deprovisioning.

4. **Delete the SSO connection**: Turn off **Require SSO for Claude** and **Require SSO for Console** if they're on. Otherwise, people can be blocked from signing in until the change takes effect. Then click "Manage SSO," select "Delete connection" under **Danger zone**, and type DELETE CONNECTION to confirm.

  1. **Important:** This can't be undone. It will sign out everyone with an email address on your verified domains. They will be able to **[sign in via email link](https://support.claude.com/en/articles/13189465-logging-in-to-your-claude-account#h_869b162f56)** until you turn Require SSO back on.

5. **Verify the deletion**: Refresh the page and confirm that the button state has changed from "Manage SSO" to "Setup SSO."

6. **Set up your new IdP for SSO and provisioning**: Follow the **[SSO setup steps](https://support.claude.com/en/articles/13132885-setting-up-single-sign-on-sso)** and **[configure JIT or SCIM](https://support.claude.com/en/articles/13133195-setting-up-jit-or-scim-provisioning)** with group mappings enabled (if needed) to ensure all users are assigned in the new IdP with the correct groups for all your connected Claude and/or Console organizations. If applicable, after setup you can click "Manage SCIM" to verify which users have synced to the directory and confirm they're associated with the correct groups. If you required SSO before the switch, turn it back on after you test the new connection. It stays off until you do.

7. **Re-enable provisioning** (if applicable): Select "Approve automatically (JIT)" or "Sync with SCIM" to switch the provisioning mode and click "Save Changes" to apply.