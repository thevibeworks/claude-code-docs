# Google Workspace SSO setup

This guide helps you configure Claude to use Google Workspace as your identity provider for SSO and automated user provisioning. It applies to Team plans, Enterprise plans, and Console organizations.

## Prerequisites

- A Claude Team plan, Enterprise plan, or Console organization with a parent organization (see **[Important considerations before enabling SSO](https://support.claude.com/en/articles/10276682)** for Console parent org requirements)

- Owner or Primary Owner role (Team and Enterprise) or Admin role (Console)

- Google Workspace Super Admin access

- Your domain verified in your organization's settings—see **[Set up single sign-on](https://support.claude.com/en/articles/13132885)** for the full setup path including domain verification

## Where to find your configuration values

The ACS URL, Entity ID, and SCIM credentials referenced below are provided in the WorkOS setup flow within your organization's settings—not by contacting Support.

- **Team and Enterprise plans:** go to **[claude.ai/admin-settings/identity](https://claude.ai/admin-settings/identity)**

- **Console organizations:** go to **[platform.claude.com/settings/security](https://platform.claude.com/settings/security)**

Start the SSO setup flow there and keep it open alongside the Google Admin console as you work through the steps below.

---

## Step 1 — Add a custom SAML app in Google Admin

1. In the **Google Admin console**, go to **Apps → Web and mobile apps → Add app → Add custom SAML app**.

2. Name it "Claude" and click "Next."

3. Download the **IdP metadata** XML. You'll upload this in the WorkOS setup flow when prompted.

4. Click "Next."

## Step 2 — Enter service provider details

1. Enter the values from the WorkOS setup flow: **ACS URL** and **Entity ID**.

2. Set **Name ID format** to **EMAIL** and **Name ID** to **Basic Information > Primary email**.

3. Click "Next."

## Step 3 — Configure attribute mapping

1. In the **Attribute mapping** step, add: Google Directory attribute: **Primary email** → App attribute: email.

2. Click "Finish."

## Step 4 — Enable auto-provisioning (SCIM)

**Note:** SCIM provisioning is available on Enterprise plans and eligible Console organizations only. If you're on a Team plan, skip this step—you can use JIT provisioning instead. See **[Set up JIT or SCIM provisioning](https://support.claude.com/en/articles/13133195)**.

1. In the app's settings, go to the **Autoprovisioning** section and click "Configure autoprovisioning" (may require enabling in Google Workspace admin settings).

2. Enter the **Endpoint URL** and **Access token** from the WorkOS setup flow.

3. Map the primaryEmail attribute to the Claude email field.

4. Enable provisioning and save.

**Critical:** Both SAML and SCIM must use primaryEmail. If someone has aliases, ensure their primary Google email matches what SCIM sends. For troubleshooting, see **[Google Workspace SSO/SCIM email mismatch](https://support.claude.com/en/articles/13917817)**.

## Step 5 — Assign the app to people or OUs

1. In the app settings, click "User access."

2. Enable the app for the relevant Organizational Units or groups.

3. Click "Save."

## Step 6 — Verify

1. If you enabled SCIM, check that provisioned people appear in your organization's member list.

2. Have a test user log in via SSO and confirm they land in your organization's workspace.

---

## Change your email domain

When someone signs in with SSO, Google sends the email address from your Claude SAML app's email attribute, and that address determines which Claude account they land in. You can't change the email address on an existing Claude account, so if Google starts sending new addresses, users land in new, empty accounts.

To keep users on their existing accounts, set up Google to keep sending Claude their current addresses.

**Important:** This doesn't work with Google directory sync (SCIM), which always sends the primary email. If you use directory sync, keep the old domain as the primary email for Claude users and add the new domain as an alias.

1. Verify your new domain in Claude, and keep your old domain verified.

2. In Google Workspace, create a custom user attribute and fill it in for everyone assigned to the Claude app. Enter the email address on their Claude account, or their own address if they don't have an account yet. Anyone left blank may not be able to sign in.

3. In your Claude SAML app, change both of these from **Primary email** to your custom attribute: the source of the email attribute (under **Attribute mapping**) and **Name ID** (under **Service provider details**). Both values need to stay the same for each user when their primary email changes.

4. Change the primary email for two or three test users. Have them sign in with SSO and confirm their chats are there.

5. Turn on **Require SSO** for both domains. Without it, users who sign in another way with their new address land in a new, empty account.

6. Change the primary email for everyone else, and keep their old addresses as aliases. Claude still sends account emails, such as data export codes, to the old address.

Keep both settings in place, and fill in the attribute for each new user you assign to the app. For help with custom attributes, contact Google Workspace support.

---

## Need help?

See **[Set up single sign-on](https://support.claude.com/en/articles/13132885)** for the full end-to-end flow including domain verification and choosing a provisioning approach. If you run into issues, contact **[our Support team](https://support.claude.com/en/articles/9015913)** with your organization's domain and a screenshot of your SAML configuration.