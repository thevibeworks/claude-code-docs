> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Video walkthroughs for administrators

> Watch short narrated walkthroughs of setting up and running Claude for Government for your agency.

> **Who this is for:** Tenant administrators, organization owners, and IT administrators who set up and run Claude for Government. If you use Claude Desktop but don't administer it, see [Video walkthroughs for Claude Desktop](https://claude.com/docs/government/desktop/video-walkthroughs.md) instead.

Each video is one to three minutes long and narrated, with on-screen captions.

## Admin series

The videos follow the order of a first setup.

### Finding your way around

How a tenant, its organizations, and their users fit together, how administrators sign in to the web portal, and how to move between the admin, tenant, and account views. The portal's links call the account view the user view. Read more: [The three views](https://claude.com/docs/government/overview.md#the-three-views).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/jKHhheTr_Wjmxqtm/images/government/videos/admin-01-finding-your-way-around-v5.mp4?fit=max&auto=format&n=jKHhheTr_Wjmxqtm&q=85&s=778799c0b46040c73dc677047944bfeb" aria-label="Video walkthrough: Finding your way around" />

Video: Finding your way around (1 min 39 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> Your tenant is your agency's deployment. It holds your organizations, and each organization holds users. Tenant administrators manage the tenant, and owners manage their organization.
>
> This video shows the web portal, which you open in a browser. It is separate from Claude Desktop and the other Claude apps, where members use Claude.
>
> In a browser, open your agency's Claude for Government address followed by /gateway, and enter your work email.
>
> Select Continue, and your agency's usual sign-in page opens.
>
> After you sign in, acknowledge the system-use notification.
>
> This is the admin view, where owners manage their organization.
>
> Under People, Users lists each member's role and seat tier.
>
> Under Settings, Readiness shows what is blocking members from using Claude.
>
> The links in the footer switch between views. Select Switch to user view.
>
> The user view shows your own account, usage, and sessions.
>
> Switch to admin view takes you back.
>
> Tenant administrators also get Switch to tenant view.
>
> The tenant view covers every organization. Select an organization's name to open its admin view.
>
> In the tenant view, Readiness shows what is blocking each organization, and where to fix it.
>
> Admins, under Settings, lists the tenant administrators. Keep at least two.

### Verify your domain and connect single sign-on

Claiming and verifying your agency's email domain, then connecting your identity provider with OIDC or SAML in the setup wizard. Read more: [Step 2: Domains](https://claude.com/docs/government/tenant-admin/setup-wizard.md#step-2-domains) and [Single sign-on](https://claude.com/docs/government/tenant-admin/identity-and-access.md#single-sign-on).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/8K2LDRlfzMhS-sR8/images/government/videos/admin-02-verify-your-domain-and-connect-single-sign-on-v3.mp4?fit=max&auto=format&n=8K2LDRlfzMhS-sR8&q=85&s=c4d061a76aa5c51e7622b7fb0f1e2286" aria-label="Video walkthrough: Verify your domain and connect single sign-on" />

Video: Verify your domain and connect single sign-on (1 min 44 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> Before your members can sign in, your tenant needs a verified email domain and a connection to your identity provider.
>
> Until single sign-on is connected, tenant administrators sign in with a link sent by email.
>
> Enter your email, select Email me a sign-in link, and open the link from your inbox.
>
> In the tenant view, select Resume setup to open the setup wizard.
>
> On the Domains step, start with the agency domain in your own email address. If it isn't verified yet, enter it and select Claim. The page shows a DNS record to publish.
>
> Your DNS administrator publishes the record. Once it is live, select Verify now.
>
> Next is the Single sign-on step. It shows values for your identity provider. Create an application in your provider, and paste in the ones that apply.
>
> For OIDC, enter your provider's details and select Connect. The connection applies to everyone right away, including you, so select Test sign-in before you sign out.
>
> Administrators keep the emailed link as a fallback. It works for addresses at a verified domain.
>
> If your provider uses SAML instead, paste its metadata XML on the SAML tab.
>
> Sign-in has to start from a Claude app or the web portal, which then sends people to your provider.
>
> New people cannot sign in until a routing rule places them in an organization. That is the wizard's Routing step.

### Organizations, seats, and routing rules

Adding a sign-in routing rule that places new people in the right organization, adding an organization, and giving it seats. Read more: [Routing rules](https://claude.com/docs/government/tenant-admin/identity-and-access.md#routing-rules).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/ALIiYrHK3K6PXot5/images/government/videos/admin-03-organizations-seats-and-routing-rules-v5.mp4?fit=max&auto=format&n=ALIiYrHK3K6PXot5&q=85&s=485d6c0e7ba5aa161b8448cc5a7fe75a" aria-label="Video walkthrough: Organizations, seats, and routing rules" />

Video: Organizations, seats, and routing rules (1 min 37 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> Routing rules decide which organization people land in. Organizations hold users, seats, and settings.
>
> Marcus, a tenant administrator, signs in and opens the tenant view from the footer.
>
> A new colleague, Rosa, tries to sign in. No routing rule covers Rosa yet, so the page says Almost there.
>
> On Identity and access, the attempt is listed under Rejected sign-ins. Select Test in preview. The preview shows that no rule matches Rosa yet.
>
> Under Sign-in routing, add the first rule. Choose who it covers and which organization they go to, then select Add rule. Rules run top to bottom, and the first match wins.
>
> Run the preview again. The new rule for Operations Bureau now matches.
>
> Rosa signs in again and lands in Operations Bureau.
>
> On Organizations, expand Add organization. Fill in the form, here for Research Office, and choose its billing account. Then select Add.
>
> On Seats, Marcus gives Research Office seats from the billing account's pool, then selects Save.
>
> Research Office also needs a routing rule. To route people by group, use directory sync, which has its own video.

### Directory sync (SCIM) and group mappings

Connecting SCIM provisioning, routing directory groups to organizations, and mapping groups to seat tiers and roles. Read more: [SCIM provisioning](https://claude.com/docs/government/tenant-admin/identity-and-access.md#scim-provisioning) and [Group mappings](https://claude.com/docs/government/org-admin/provisioning.md).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/w4cMG7kNeZrNlcGF/images/government/videos/admin-04-directory-sync-scim-and-group-mappings-v3.mp4?fit=max&auto=format&n=w4cMG7kNeZrNlcGF&q=85&s=ebe769f5280f92d9a250d503221447ca" aria-label="Video walkthrough: Directory sync (SCIM) and group mappings" />

Video: Directory sync (SCIM) and group mappings (2 min 3 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> Directory sync is optional, and without it accounts are created at first sign-in. With it, your identity provider pushes users and groups, provisioning rules place them in organizations, and each organization maps groups to seat tiers and roles.
>
> On Identity and access, open SCIM provisioning. Copy the SCIM base URL, which your provider may call the Tenant URL, and select Generate token.
>
> The token is shown once. Copy it for your provider's secret token field, then select Done. You can revoke a token here at any time.
>
> In your provider's provisioning settings, paste both values, assign the groups you want to sync, and turn provisioning on.
>
> After the first sync, your groups appear under Directory groups with member counts, and people not yet placed wait under Synced, not routed.
>
> Under Provisioning rules, route groups to organizations. Send research-staff to Research Office, and claude-users to Operations Bureau. The first match wins, so add the narrower group first or drag it to the top.
>
> As people are placed in organizations, they leave the waiting list.
>
> In the organization's admin view, People now includes Group mappings. Map claude-users to a seat tier, here Standard, and claude-owners to the Owner role.
>
> On Users, the provisioned members now hold their mapped seat tier and role.
>
> While sync is connected, your directory is the source of truth. To change someone's role or seat tier, change their groups in your provider.

### Users, seat tiers, and Readiness for organization owners

Checking the **Readiness** page, assigning seat tiers and roles on the **Users** page, and reviewing the **Tiers** page. Read more: [Organization administration](https://claude.com/docs/government/org-admin/overview.md).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/w4cMG7kNeZrNlcGF/images/government/videos/admin-05-organization-owners-users-seat-tiers-and-readiness-v4.mp4?fit=max&auto=format&n=w4cMG7kNeZrNlcGF&q=85&s=eaa1f241dd0cf6af241cd807a2362a42" aria-label="Video walkthrough: Organization owners: users, seat tiers, and Readiness" />

Video: Organization owners: users, seat tiers, and Readiness (1 min 48 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> In an organization, a member's role decides what they can manage, and their seat tier decides which models they can use and how much. Readiness shows what still blocks your members.
>
> Marcus, a Primary Owner, signs in and lands on the organization admin view.
>
> Under Settings, Readiness lists what blocks members. Every required step is done, but one optional item remains, Assign seat tiers to members. Select Open Users.
>
> Users lists every member with their role, seat tier, usage against the five-hour and seven-day limits, and last login.
>
> Wen is Unassigned. Wen can sign in, but Claude Desktop offers no models. Choose a tier from the Seat tier dropdown. The change applies at once, and the models appear the next time Wen starts Claude Desktop.
>
> Roles are User, Owner, and Primary Owner. Keep at least two Primary Owners, so one can always promote a replacement. From Priya's Role dropdown, Marcus chooses Primary Owner.
>
> Tiers lists the seat tiers available to your organization, and your tenant can let you create your own.
>
> Model access comes from the seat tier, never from the role. Tenant administrator is separate from these roles. If directory groups set roles or tiers, change the group in your provider.

### Config essentials

Editing settings on the **Config** page for an organization or for one directory group, turning on web search, reviewing the session idle timeout, and locking a value for every organization from the tenant. Read more: [How Config works](https://claude.com/docs/government/config/overview.md).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/YQUHuj-56F30sIiP/images/government/videos/admin-06-config-essentials-v6.mp4?fit=max&auto=format&n=YQUHuj-56F30sIiP&q=85&s=ae7694288fd024d5c5842a1dd827f420" aria-label="Video walkthrough: Config essentials" />

Video: Config essentials (1 min 44 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> Config sets product behavior for the people you manage. The tenant and each organization have the same page, and each level starts from the one above it.
>
> In the admin view, open Config under Settings. The scope bar at the top shows which level you are editing.
>
> Product availability decides which products and features members get. Here the organization turns Code in Claude Desktop off and saves.
>
> To treat one directory group differently, choose it in the scope bar. Here the organization turns Code in Claude Desktop back on for that group and saves. Then choose the organization again in the scope bar.
>
> Under Integrations, Web search is off by default. Turn it on and save, then acknowledge how search works. Require approval for each search stays on, so members approve every search.
>
> Under Sessions and access, Session idle timeout signs out inactive members. Lower levels can only shorten it.
>
> A tenant administrator can lock a value for everyone. In the tenant view, open Config. Under Appearance, turn on the Claude Desktop banner and enter its text. Choose Must use this value, then save.
>
> Back in the organization's Config, the banner is locked and cannot be changed there.
>
> You do not need to push anything. Claude Desktop checks for changes at launch and while it runs, and asks members to restart when a change needs it.

### Connectors and plugins

Setting up the Microsoft 365 connector, adding a connector of your own with a tool policy, and adding a plugin. Read more: [Connectors](https://claude.com/docs/government/connectors/overview.md) and [Manage plugins and connectors](https://claude.com/docs/government/config/plugins-and-connectors.md).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/gD-HYL0vu0KeXwJ7/images/government/videos/admin-07-connectors-and-plugins-v2.mp4?fit=max&auto=format&n=gD-HYL0vu0KeXwJ7&q=85&s=866ea1837528556e88cc16614105dc19" aria-label="Video walkthrough: Connectors and plugins" />

Video: Connectors and plugins (2 min 8 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> A connector lets Claude reach another service, such as Microsoft 365 or a system of your own. A plugin packages skills and commands for Claude Desktop.
>
> Microsoft 365 setup starts in Microsoft Entra. An Entra administrator registers an application, approves its Microsoft Graph permissions, and sends you two values, the tenant ID and the client ID.
>
> On Config, under Integrations, expand Microsoft 365. Paste the Tenant ID and the Client ID, keep Azure cloud on Commercial unless your Microsoft tenant is in GCC High or DoD. Check that Access matches what Entra approved, and save.
>
> Members then connect Microsoft 365 in Claude Desktop with their own work account, and Claude reaches only what each member can already open.
>
> For a system of your own, open Add connector on the Connectors card. Name it, enter the server's address, and choose how Claude authenticates, for example a shared secret or member sign-in. Select Next.
>
> Discover tools asks the server which tools it offers. If the server cannot be reached from your browser, add tool names by hand on the next step.
>
> Under Apply to, choose the products that receive it, here Claude Desktop only. Under Tool policy, switch off any tool you do not want, then save the connector. Members are still asked before Claude uses an allowed tool.
>
> On the Plugins card, select Add plugins and drop a zip file. The preview shows its name and version. Choose Auto-install for everyone, or Members choose, then add it.
>
> You do not need to push anything. Claude Desktop picks up the connector and the plugin when it next checks for changes. Members find plugins under Customize, Plugins.

### Pilot Claude Desktop on one machine

Connecting one copy of Claude Desktop to Claude for Government with the bootstrap address, signing in, and exporting the configuration for your fleet. Read more: [Configure a single machine](https://claude.com/docs/government/deploy-desktop/configure.md#configure-a-single-machine).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/f0r7JXkdrdWXuNu4/images/government/videos/admin-08-pilot-claude-desktop-on-one-machine-v2.mp4?fit=max&auto=format&n=f0r7JXkdrdWXuNu4&q=85&s=ea3b436b903baf714ef2cb0a7279c8ca" aria-label="Video walkthrough: Pilot Claude Desktop on one machine" />

Video: Pilot Claude Desktop on one machine (1 min 34 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> A fresh install connects to claude.ai. One setting, the bootstrap address on your Claude for Government host, points it at Claude for Government. Everything else arrives at sign-in.
>
> First confirm your test account has a seat tier, the device and browser can reach your host and identity provider, and you have administrator rights.
>
> Open the app and stay on the sign-in screen. Enable Developer Mode from Help, Troubleshooting, then open Developer, Configure Third-Party Inference.
>
> The window opens on Connection. Change nothing there. In Source, enter the bootstrap address, leave Trust bootstrap-delivered settings off, and select Apply Changes.
>
> After the relaunch, choose Sign in with your organization. The app shows a pairing code, and you finish sign-in in your browser.
>
> Then a small window, Apply settings from your organization, lists a Gateway base URL. Confirm it is on your host and select Allow.
>
> For your fleet, keep the trust switch off, and use Export for the macOS, Jamf, Intune, or Group Policy files.
>
> One end-to-end check is a short Claude Desktop banner on the Config page. If it appears in the app after sign-in, per-user delivery works.

### Deploy to your fleet

Delivering the bootstrap address and the settings that keep the app on Claude for Government as device policy, installing the Windows package, enabling the **Virtual Machine Platform** feature that Cowork needs, allowing network access, and deciding on automatic updates. Read more: [Deploy to your fleet](https://claude.com/docs/government/deploy-desktop/configure.md#deploy-to-your-fleet).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/KoTvDoB4EQ3eCbkB/images/government/videos/admin-09-deploy-to-your-fleet-v2.mp4?fit=max&auto=format&n=KoTvDoB4EQ3eCbkB&q=85&s=e82e0d3f6ee54735ef5e7a3d4b0f3b43" aria-label="Video walkthrough: Deploy to your fleet" />

Video: Deploy to your fleet (1 min 32 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> Push these values as device policy: the bootstrap address, the setting that hides the claude.ai sign-in option, and the deployment mode. On macOS they live in a configuration profile, on Windows in machine policy. Deliver them before the app, and note they carry no secrets.
>
> On Windows, deploy the MSIX package machine-wide. Anthropic publishes Intune install and detection scripts, and an offline installer for networks that cannot reach downloads.claude.ai.
>
> Cowork needs the Virtual Machine Platform feature, enabled with a restart before rollout. Run the Cowork readiness check on one device per hardware model.
>
> Allow the app to reach your host, and browsers to reach the host, its sign-in service, and your identity provider.
>
> Decide on updates. If your agency distributes app updates itself, turn on Block automatic updates on the Config page, lock it, and add the disableAutoUpdates value to the profile. Otherwise, leave updates on.
>
> With the configuration delivered first, users land directly on the organization sign-in screen, and the configuration window becomes read-only. After a profile change, fully quit and reopen the app.

### Verify a managed device and spot common failures

What a correctly managed device shows, and the usual causes of an empty model picker, a missing organization sign-in, a repeated settings prompt, a blocked Microsoft sign-in, and an expired session. Read more: [Confirm it worked](https://claude.com/docs/government/deploy-desktop/configure.md#confirm-it-worked) and [Troubleshooting](https://claude.com/docs/government/deploy-desktop/configure.md#troubleshooting).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/ALIiYrHK3K6PXot5/images/government/videos/admin-10-verify-a-managed-device-and-spot-common-failures-v3.mp4?fit=max&auto=format&n=ALIiYrHK3K6PXot5&q=85&s=0171bb3842c6b6760f7553fb757b4420" aria-label="Video walkthrough: Verify a managed device and spot common failures" />

Video: Verify a managed device and spot common failures (1 min 35 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> On a managed device, check that the sign-in screen offers Sign in with your organization and hides the claude.ai option. A diagnostic report, from the Help menu, shows the configuration that the app loaded.
>
> Sign in as a test user with a seat tier. Send a message. Claude should reply, the model picker should list that user's models, and any banner you set on the Config page should appear.
>
> If the picker is empty, nothing is wrong with the device's configuration. Have an organization owner check the user's seat tier and its models. Then restart Claude Desktop.
>
> If Sign in with your organization is missing, the configuration did not reach the app. Confirm delivery in your management console, check the diagnostic report, fix what you find, then fully quit and reopen the app.
>
> If the app asks to apply settings at every launch, have the user check the Gateway base URL and select Allow only if it is on your Claude for Government host. To stop the prompt across your fleet, deliver the bootstrap address machine-wide.
>
> If sign-in stops at a Microsoft page titled You cannot access this right now, a Conditional Access policy blocked it. Your identity team resolves that. Nothing in the app or the portal changes it.
>
> If the app says Your session has expired, that is expected after the idle timeout your tenant sets. Signing in again reconnects the app.

## Optional features

This video covers a feature that is off until you turn it on.

### Export and import between computers

Turning on the setting that lets members move their Claude Desktop data to another computer, who can turn it on, what members then see, and what to know first. Read more: [Turn on export and import between computers](https://claude.com/docs/government/config/settings.md#turn-on-export-and-import-between-computers) and [Move your data to another computer](https://claude.com/docs/government/desktop/import.md#move-your-data-to-another-computer).

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/RX1lCTztp1MNSuoW/images/government/videos/admin-11-export-and-import-between-computers.mp4?fit=max&auto=format&n=RX1lCTztp1MNSuoW&q=85&s=f7e375df707deb884e7da241c4c282d7" aria-label="Video walkthrough: Export and import between computers" />

Video: Export and import between computers (1 min 31 s). Narrated with an AI-generated voice, with on-screen captions.

> [accordion] Transcript
>
> You can let members move their Claude Desktop data to a new computer. They export a zip file, then import it there. The file holds data such as chats, Cowork tasks, files, projects, and memory. The setting is off by default.
>
> Open the admin portal in your web browser, not in Claude Desktop, and go to Settings, then Config, then Product availability. Open the setting named Export and import between computers. Turn the switch on, and select Save changes.
>
> A tenant administrator can set it for the whole tenant, and can lock it. An organization owner can set it for their own organization. Either one can set it for a single directory group.
>
> In a member's Claude Desktop, the Import and export page has no Export button while the setting is off. With it on, the button appears.
>
> You do not need to push anything to devices. Claude Desktop checks for changes at launch and while it runs.
>
> Before you turn it on, know that the zip file is not encrypted, and members choose where to save it. The file carries your tenant's ID as a label, and the import checks it against the tenant that the member is signed in to.
>
> Both computers need an up-to-date Claude Desktop and the same operating system. The zip file does not pass through the Claude for Government service.
