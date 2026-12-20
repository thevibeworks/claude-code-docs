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

# Add Claude as a sign-in option for your connector

> Let new users sign up for your application with their Claude account while they add your MCP connector in Claude.

Add Claude as a sign-in option so that Claude users can become your users. When they add your connector, they can create an account or link an existing one with their Claude account, and use it to sign back in later.

This page is for developers whose remote connector has a [Verified listing](https://claude.com/docs/connectors/verification.md#list-your-own-connector) in the directory. The sign-in option is in beta. You set it up with an [OAuth app in the Claude Console](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude).

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Listing your connector first**: see [Submit a connector](https://claude.com/docs/connectors/building/submission.md)
> * **Adding the sign-in option only to your app or website**: see [Let people sign in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude)
> * **Connecting an organization's users automatically**: see [Enterprise Managed Auth](https://claude.com/docs/connectors/building/enterprise-managed-auth.md)

To start building, go to [Requirements for signing in with Claude](#requirements-for-signing-in-with-claude).

## Why add Claude as a sign-in option

Signing up and connecting happen in one flow that ends back in Claude, which helps you do the following:

* **Acquire new users**: Claude users become your users by signing up from inside Claude
* **Reduce drop-off at sign-up**: new users sign up with their Claude account instead of creating a separate login
* **Reach Claude users where they already work**: people find and add connectors from inside Claude, such as from the directory or a suggestion in a chat
* **Offer one login everywhere**: the same option works in your app or website

## What people see during sign-in

On the [plans and apps that offer the option](#where-claude-offers-the-sign-in-option), a person who adds your connector first sees a dialog box that asks **How do you want to sign in?**

![Dialog box in Claude titled Connect Example that asks How do you want to sign in? The first option is Continue with Claude, with the line Sign up or sign back in as user@example.com. The second option is Use a different login, with the line Another email, Google, or work sign-in.](https://mintcdn.com/claude-ai/-Fz32rmn65gVTKk1/images/connectors/sign-in-with-claude-dialog.png?fit=max\&auto=format\&n=-Fz32rmn65gVTKk1\&q=85\&s=14c09134c7373a4e401cfbad32b21b97)

**Use a different login** opens your usual login page. A new user who selects **Continue with Claude** goes through these pages:

1. Claude's approval page, which shows your OAuth app's name and the details that the app asks for
2. Your sign-up steps, including your [privacy policy and terms](#requirements-for-signing-in-with-claude)
3. Your permission screen, where the person allows Claude to access their account with you

The person then returns to Claude with your connector connected. If you want people to see your site first, you can [show your own page](#add-the-claude-buttons) before Claude's approval page.

### Where Claude offers the sign-in option

Claude shows the **How do you want to sign in?** dialog box on claude.ai, including in a phone's browser, and in Claude Desktop. It appears when a person adds your connector from places such as these:

* Your listing in the [Connectors Directory](https://claude.com/docs/connectors/directory.md)
* A [connector suggestion](https://claude.com/docs/connectors/building/directory-vs-custom.md#suggested-connectors) in a chat, in Cowork, or on the **Code** tab
* A plugin that includes your listing's server address

Claude shows the dialog box on some plans and apps:

* **Free, Pro, Max, and Ultra plans**: the dialog box appears when the person adds your connector, and again when they retry an unfinished first sign-in
* **Team plan**: the dialog box appears when a member first connects your connector, and again when they retry an unfinished first sign-in. It doesn't appear when an Owner adds the connector for the organization
* **Enterprise plan**: the dialog box appears only on your connector's [test page](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#test-your-connector). To reach Enterprise organizations, support [auto-connect](https://claude.com/docs/connectors/building/enterprise-managed-auth.md) too
* **Claude mobile apps**: the dialog box doesn't appear, on any plan

Without the dialog box, people connect through your login page as usual. See [more cases with no dialog box](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#when-claude-doesnt-send-the-parameter).

## How signing in with Claude works

Signing in with Claude uses OpenID Connect (OIDC). Anthropic is the OpenID provider, and your authorization server is the client. The sign-in runs inside the [OAuth flow that connects Claude to your server](https://claude.com/docs/connectors/building/authentication.md), so there are two requests:

* **Claude's request** goes to your authorization server and asks for access to the person's account. If the person selects **Continue with Claude** in [Claude's dialog box](#what-people-see-during-sign-in), the request has one more parameter, `idp_hint=claude`
* **Your sign-in request** goes to `auth.claude.com` and asks who the person is. It's an authorization code flow with PKCE that ends with a signed ID token

With the ID token, your authorization server finds or creates the person's account. After the person allows access, it completes Claude's request as usual. For the full flow, see [Let people sign up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector) and [How to sign users in](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow) in the Claude Platform docs.

![Sequence diagram with three participants: Claude, your authorization server, and auth.claude.com. 1, Claude sends its authorization request to your authorization server with idp\_hint=claude. 2, your authorization server can show a Continue with Claude page, which is optional. 3, it sends its own sign-in request to auth.claude.com. 4, the person approves the request there. 5, your authorization server exchanges the returned code for an ID token. 6, it finds or creates the account and shows your permission screen. 7, it returns your authorization code to Claude. Steps 3 to 5 are the OpenID Connect sign-in, which runs inside the request from Claude. Requests are solid arrows and responses are dashed arrows.](https://mintcdn.com/claude-ai/-Fz32rmn65gVTKk1/images/connectors/sign-in-with-claude-flow.svg?fit=max\&auto=format\&n=-Fz32rmn65gVTKk1\&q=85\&s=00f0c8ba97968d60986a0acbc0bb5e25)

### What your product receives from Claude

The ID token from `auth.claude.com` holds the details that the person approved:

* **User identifier**: the `sub` claim, which stays the same each time the person signs in through your OAuth app. Use it to find their account
* **Email address**: sent when you request the `email` scope. Use it with the [`email_verified` claim](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#email-verified) to [match an existing account](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#map-the-user-to-your-own-account-data-model)
* **Name**: sent when you request the `profile` scope, if the account has a name

Your product never receives the credentials that the person uses to sign in to Claude. Approving a sign-in that asks only for these details doesn't let your OAuth app use Claude on the person's behalf or bill them. For the full reference, see [Sign-in scopes, tokens, and claims](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims).

## Requirements for signing in with Claude

The Claude Platform docs have the full lists of [requirements for your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector#before-you-begin) and [requirements for your OAuth app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#prerequisites). To offer the sign-in option, you need each of these:

* **A published, Verified listing**: the connector is remote and has one server address, and its [**Authentication requirement**](https://claude.com/docs/connectors/building/authentication.md#enter-your-oauth-client-in-the-developer-portal) is **Always required**. It shows no form in Claude before it connects, such as a region picker. [Anthropic decides which listings are Verified](https://claude.com/docs/connectors/verification.md#list-your-own-connector)
* **A Claude Platform account**: a [Claude Console](https://platform.claude.com) organization on the Claude API, where you have the Admin role. If you use Claude only through a cloud platform, [create a separate organization](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#prerequisites)
* **An OAuth app**: you create it in that organization. Your server authenticates as the app with a client secret or a signed JWT. Use one app for your product and your connector. Each app gives a person a different identifier (`sub`), so two apps can lead to two accounts
* **One Claude account that manages both the app and the listing**: your connector appears in the app's settings only for an Admin of the Console organization who also manages the listing on claude.ai. On a Team or Enterprise plan, use an Owner or Primary Owner
* **Control of your authorization server**: you can change its authorization endpoint, login page, and permission screen, even if a vendor hosts them
* **A privacy policy and terms**: under Section 2 of the [Linked Identity Terms](https://www.anthropic.com/legal/linked-identity-terms), you must present both to the person before creating an account for them. The section also says when you must delete Sign-In Data, such as name and email address

To build and publish, you also need items such as a test server and a domain of your own.

> [!NOTE]
>
> Signing in with Claude is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.

## Set up signing in with Claude

These steps are a summary. For the full instructions, see [Set up and publish your sign-in app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup) and [Test and turn on sign-up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test) in the Claude Platform docs.

Anthropic reviews both your OAuth app and the sign-in option. These steps submit the option after the app is live. If the Claude Console offers it, you can [submit both together](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#include-connectors).

**1. Create the OAuth app**

In the Claude Console, go to [**OAuth apps**](https://platform.claude.com/customers/oauth-apps) and [create a sign-in app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup), or open the one that your product already uses. Then [set it up for your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector#set-up-your-oauth-app). A new app starts in testing, where only its test users can sign in.

**2. Write the sign-in code**

On your authorization server, [add a Claude button](#add-the-claude-buttons) and [handle Claude's request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector#handle-claudes-request). Then [try the flow on a test server](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector#test-on-your-test-server).

**3. Test your connector**

Deploy your changes to the authorization server that your listing uses. While the app is in testing, show the login page's button only to your test users. In the Claude Console, open the app from **OAuth apps**. On its **Settings** tab, find your connector under **Connectors** and click **Test sign-in** to [test with the **How do you want to sign in?** dialog box](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#test-your-connector).

**4. Publish the app for review**

If you haven't yet, [publish the app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#publish-the-app) so that any Claude user can sign in. Continue when its status is **Active**.

**5. Submit the sign-in option for review**

Show the login page's button to everyone, and switch to your organization's default workspace in the Claude Console. Open the app from **OAuth apps**. On its **Settings** tab, under **Connectors**, click **Submit for review** and select the connectors whose servers use this app. [Check the connector's status](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#turn-on-the-dialog-box) there. After it reads **Live**, the **How do you want to sign in?** dialog box reaches your users within about 2 hours.

## Add the Claude buttons

Your authorization server can show a Claude button in two places:

* **Your login page (required)**: add a Claude button next to your other options. People who signed up with Claude have no password with you, so they need this button when they come back
* **A page for requests with `idp_hint=claude` (optional)**: Claude [sends this parameter](#how-signing-in-with-claude-works) when a person chooses to sign in with Claude. You can redirect them straight to Claude's approval page. If you want them to see your site first, show a page with one Claude button and your product's name

Either button can use any of these phrases:

* Sign in with Claude
* Sign up with Claude
* Continue with Claude
* Log in with Claude
* Link your Claude account
* Link your Claude identity

![The Continue with Claude and Sign in with Claude buttons, each in a light and a dark version, with the Claude logo before the words.](https://mintcdn.com/claude-ai/-Fz32rmn65gVTKk1/images/connectors/sign-in-with-claude-buttons.svg?fit=max\&auto=format\&n=-Fz32rmn65gVTKk1\&q=85\&s=ab19fa9fe3296ac8533a1ccf3ab4f6d6)

Use the light or the dark button. Copy its HTML and CSS from [Claude buttons](https://platform.claude.com/docs/en/manage-claude/oauth-apps/buttons#sign-in-with-claude), which also has the colors and the logo file.

## Next steps

* [Let people sign up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector): build the flow on your authorization server
* [Set up and publish your sign-in app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup): create, test, and publish the OAuth app
* [How to sign users in](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow): see code samples for each sign-in step
