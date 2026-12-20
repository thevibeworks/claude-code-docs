---
title: Set up and publish your sign-in app
url: https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup
description: Create your OAuth app, test it, and open it to your users.
---

<Warning>
  Signing in with Claude is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.
</Warning>

To support [signing in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude), create an OAuth app in the Claude Console (Steps 1–3), and then [write the sign-in code](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#write-the-code) that uses it (Step 4). After that, test it (Step 5) and publish it (Step 6).

## Before you begin

You create the app in a [Claude Console](https://platform.claude.com/) organization, not in a claude.ai organization. The organization must be on the first-party Claude API (`api.anthropic.com`). If you use Claude only through a cloud platform, create a separate organization on the Claude API for the app.

You also need the following:

* The Admin role in that organization.
* For an app with a back end, a way to [authenticate as your app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#client-authentication): either a client secret that you create in the Console or a signed JWT. The JWT comes from an [identity provider](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#set-up-client-authentication) such as AWS, Google Cloud, or Kubernetes.

## Step 1: Choose a client type

The type depends on whether your app has a back end, a server that you run:

* **Your app has a back end:** Choose a confidential client. Your back end authenticates your app with a signed JWT, called a client assertion (`private_key_jwt`), or with a client secret. You set it up in Step 3. Only this type can add Linked billing.
* **Your app runs only in a browser:** Add a back end and choose a confidential client, even though the Console lists browsers under **Public client**. The token endpoint doesn’t support CORS.
* **Your desktop, mobile, or CLI app has no back end:** Choose a public client. It sends no credential, so it skips Step 3. See [Public clients](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#public-clients).

## Step 2: Create the app

<Warning>
  Each app receives a different user identifier (`sub`) for the same person, so two apps can lead to two accounts. Keep sign-in on one production app for the life of your integration.
</Warning>

To create the app, follow these steps:

<Steps>
  <Step title="Fill in the form">
    Open the [OAuth apps](https://platform.claude.com/customers/oauth-apps) page in the Claude Console and click **Create**. Enter these values:

    * **App name:** The name that your users see when they approve a sign-in.
    * **What the app can do:** Only **Sign in with Claude for individuals**.
    * **Authentication mode:** The [client type that you chose](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#choose-a-client-type).
    * **Redirect URI:** The address in your product or on your connector’s authorization server that the browser returns to after sign-in. See the [redirect URI rules](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#redirect-uri-rules).
  </Step>

  <Step title="Accept the terms">
    Select the checkbox to accept the [Linked Identity Terms](https://www.anthropic.com/legal/linked-identity-terms) (the terms for signing in with Claude) on behalf of your organization.
  </Step>

  <Step title="Complete the form">
    The last clicks depend on your client type:

    * **Confidential client:** Click **Continue** and then click **Skip for now**. You set up client authentication in Step 3.
    * **Public client:** Click **Create**.
  </Step>

  <Step title="Copy the client ID">
    It’s on the new app’s page, and it’s public.
  </Step>

  <Step title="Add your homepage and logo">
    On the **Appearance** tab, add your app’s homepage and click **Save changes**. Then, upload its logo.
  </Step>

  <Step title="Add any other redirect URI">
    If your product and your connector use different redirect URIs, add the other one on the **Settings** tab and click **Save changes**.
  </Step>
</Steps>

## Step 3: Set up client authentication

A public client skips this step. A confidential client uses one of these methods.

### Use a client secret

Click **Create client secret** on the app’s **Client authentication** tab and follow the prompts. Copy the secret because the Console displays it only once. Keep it on your back end and out of your source code.

Send it in the request body as `client_secret`, in place of the `client_assertion_type` and `client_assertion` fields. HTTP Basic authentication isn’t supported.

### Use a signed JWT

Your back end proves that a request to `auth.claude.com` comes from your app by sending a client assertion. A client assertion is a short-lived JWT that your identity provider issues to your back end. To set up client authentication, follow these steps:

<Steps>
  <Step title="Select your identity provider">
    On the app’s **Client authentication** tab, select your **Identity provider**, the issuer that signs your back end’s tokens, such as AWS, Google Cloud, or Kubernetes. To add one, click **Register a new issuer**, fill it in, and click **Register**, or see [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation).
  </Step>

  <Step title="Set which tokens match">
    Set a **Subject pattern** that your back end’s tokens match in their `sub` claim, or set claim conditions under **Advanced match options**. `auth.claude.com` accepts any token from your identity provider that matches them, so make them as narrow as your back end allows. For the pattern’s syntax, see [Rule matching semantics](https://platform.claude.com/docs/en/manage-claude/wif-reference#rule-matching-semantics).
  </Step>

  <Step title="Save the settings">
    Click **Save**. The tab then displays the **Expected audience**.
  </Step>

  <Step title="Issue client assertions">
    Have your identity provider issue your back end’s client assertions with exactly that audience in their `aud` claim. Keep their lifetime short, within your issuer’s [maximum lifetime](https://platform.claude.com/docs/en/manage-claude/wif-reference#jwt-verification), 1 hour by default: anyone who intercepts a client assertion can use it until it expires.
  </Step>
</Steps>

For every claim that a client assertion must contain, see [Client assertion claims](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#client-assertion-claims).

For how each provider issues the token, see the guides in [Identity providers](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#identity-providers). Another OpenID Connect (OIDC) provider works as a [federation issuer](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#federation-issuers) if it lets you set the JWT’s audience.

## Step 4: Write the sign-in code

Add the code that sends users to Claude and signs them in:

* **From your app or website:** Follow [How to sign users in](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow).
* **From your connector:** Follow [Let people sign up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector), which builds on those steps.

## Step 5: Add test users and test

A new app starts in testing, where only its test users can sign in. The person who created the app is already one. To add others, including colleagues, find **Test users** on the app’s **Settings** tab. Enter each person’s Claude account email address and click **Add**. Then, click **Save changes**. For the list’s limits, see [Test user rules](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#test-user-rules).

To test, sign in as one of them. Claude’s approval page should display your app’s name, and the token response should hold an `id_token`.

## Step 6: Publish the app for review

After you test sign-in, publish the app so that any Claude user can sign in. For Linked billing, organization-only apps, invoiced billing, or an EU default workspace, first see [Apps that work differently](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#other-ways-to-publish).

### Check the app first

Publishing can ask you to add a DNS record that proves you control your app’s domain. A DNS change can take up to 48 hours to take effect, so start well before you need the app to be live. To set the homepage and get the record early, use the **Prove your domain** step in the checklist on the app’s page.

Before you publish, check the homepage:

* It’s set in that step or on the **Appearance** tab.
* It’s on a domain of your own. A hosting service’s shared domain doesn’t qualify.
* You can change the DNS records of its domain, unless your organization has already proven it.

Check these things too:

* The homepage’s hostname is final, and every redirect URI that you need is registered. [Later changes](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#change-a-live-app) can start a review and limit sign-in, and a new redirect URI must then be on a [proven domain](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#domain-rules).
* A confidential client has [client authentication](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#set-up-client-authentication) set up.
* You’re in your organization’s [default workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#how-workspaces-work). The Console can’t send a review from another one.

### Send the app for review

To publish the app, follow these steps:

<Steps>
  <Step title="Start the submission">
    Save any unsaved changes on the app’s tabs because the Console doesn’t let you publish until you do. Then, click **Submit for review** on the app’s page.
  </Step>

  <Step title="Prove your domain">
    If the dialog box displays **Prove your domain**, add the TXT record that it gives you where you manage your domain’s DNS. Then, click **Check**. When the domain reads **Proven**, click **Continue**.
  </Step>

  <Step title="Choose whether to include connectors">
    If the dialog box displays **Include your connectors**, see [Submit connectors with the app’s review](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#include-connectors) before you select any.
  </Step>

  <Step title="Submit the app">
    If the dialog box displays a checkbox to accept terms, select it. Then, click **Submit for review**.
  </Step>
</Steps>

If the domain doesn’t read **Proven**, see the Linked billing section [If you can’t prove the domain](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/test-and-publish#if-you-cant-prove-the-domain), which applies to your app too.

The app’s status is then **In review**, unless Anthropic approves it at once. Your test users can still sign in. Anthropic usually emails the result to the person who published the app:

* **Active:** Any Claude user can sign in.
* **Not approved:** Only test users can sign in. To ask for another review, contact [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support).

## Change a live app

These changes save at once and send a live app back to review:

* A new name, logo, or homepage
* A new redirect URI, unless the [domain rules](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#domain-rules) exempt it

During the review, people can usually still sign in, but they see your homepage’s hostname in place of the app’s name and logo.

<Warning>
  A new homepage hostname limits sign-in to test users until Anthropic approves it.
</Warning>

Only test users can sign in if any of these occurs:

* You add, remove, or change the homepage’s hostname, including `www.` or another subdomain. Changing it back doesn’t lift the limit.
* The homepage’s hostname contains or imitates `claude` or `anthropic`.
* Anthropic declines the change or hasn’t approved it after 14 days. Another change doesn’t restart the 14 days.

## Limit the app to your organization or open it

An app for members of your Claude Console organization needs no review. On the **Settings** tab, under **Who can link**, select your organization and save. The status then reads **Active**, but nobody else can sign in.

<Warning>
  Opening the app to other people later can stop members from signing in until Anthropic approves it.
</Warning>

To open the app, select whichever of these options is available under **Who can link**:

* **Any Claude user:** Available if Anthropic has approved the app. The homepage must be on a proven domain.
* **Test users only:** Available if it hasn’t. Add up to 10 members under **Test users** before you save, and then [publish the app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#publish-the-app).

## Rules and special cases

### Apps that work differently

Publishing and changes work differently in these cases:

| Case | What differs |
| ----- | ----- |
| The app also offers Linked billing | Follow [Test and publish your app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/test-and-publish) for Linked billing. The sign-in rules on this page still apply. |
| Only your organization’s members sign in | The app [needs no review to go live](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#open-an-organization-app), and members can sign in during a change’s review. |
| Anthropic invoices your organization | The app is live as soon as you publish it, and changes need no review. See [If your organization has invoiced billing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/test-and-publish#with-invoiced-billing). |
| Your default workspace is in the EU | The Console can’t send an app or a change for review. Contact [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support). |

### Test user rules

The **Test users** list has these rules:

* It holds up to 10 people.
* An address must match the account’s address exactly, but letter case doesn’t matter. `name+test@example.com` is a different address from `name@example.com`.
* Anyone who isn’t on it sees a message that the app is in testing. If they return to your app, it receives `access_denied`.
* After you remove an address, tokens that your app holds for that person might work until they expire.

### Domain rules

A domain is a hostname without a leading `www.`, so a homepage at `https://www.example.com` has the domain `example.com`. Your app’s domain is the domain of its homepage. A proven domain covers itself and its subdomains, and it stays proven.

To publish, you prove only the homepage’s domain. A redirect URI can be on another domain, such as an authentication vendor’s. To send a change for review, you need the homepage on a proven domain, unless you only remove the homepage or logo.

After the app is live, these rules apply to redirect URI changes:

| Change | Must be on a proven domain | Starts a review of a live app |
| ----- | ----- | ----- |
| Add a URI on `localhost`, `127.0.0.1`, or `[::1]` | Nothing | No |
| Add a URI under the same proven domain as the homepage or a registered redirect URI | The new URI and the homepage | No |
| Add a URI on any other domain | The new URI and the homepage | Yes |
| Remove or reorder URIs | Nothing | No |

During a review, any redirect URI change needs the homepage on a proven domain. So does each new URI that isn’t local. Registered URIs need no proof.
