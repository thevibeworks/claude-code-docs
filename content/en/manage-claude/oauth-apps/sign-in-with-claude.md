---
title: Let people sign in with Claude
url: https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude
description: Let your users sign up for or sign in to your application with Claude, from your connector or your homepage.
---

<Warning>
  Signing in with Claude is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.
</Warning>

Add Claude as a sign-in option so that Claude users can become your users. They sign up or sign in with their Claude account, from your connector in Claude or from your app or website. You receive the name and email address that they approve, never their Claude credentials.

## Why add Claude as a sign-in option

Signing in with Claude helps you do the following:

* **Acquire new users:** People sign up from inside Claude when they add a connector with a [Verified listing](https://claude.com/docs/connectors/verification#list-your-own-connector).
* **Reduce drop-off at sign-up:** New users sign up with their Claude account instead of creating a separate login.
* **Offer one login everywhere:** The same account works from your connector and from your app or website.

To let customers pay for the Claude usage in your product, use [Linked billing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing), a separate feature.

## How signing in with Claude works

You register one OAuth app, and both your connector and your product use it. A sign-in works like this:

1. Your user chooses Claude, from your connector or from your login page, and signs in to Claude.
2. Claude’s approval page displays your app’s name and what it asks for: an identifier for the user’s account and, if you request them, their email address and name.
3. The user approves the request, and the browser returns to your server.
4. Your app receives a signed ID token with those details.

For a sign-in that asks only for those details, the user [doesn’t need a Claude organization](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#scopes) unless the app is limited to your organization. Approving the sign-in doesn’t let your app use Claude on the user’s behalf or bill them.

Signing in with Claude uses [Claude Platform OAuth](https://platform.claude.com/docs/en/manage-claude/oauth-apps/overview). Each sign-in is an OpenID Connect (OIDC) authorization code flow with Proof Key for Code Exchange (PKCE), and Anthropic is the OpenID provider.

<Card title="Set up your sign-in app" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup">
  Register your product as an OAuth app and get its client ID
</Card>

## Let people sign up from your connector

When someone adds your connector from its listing or from a suggestion in a chat, a dialog box in Claude offers **Continue with Claude**. Your connector’s authorization server, which handles its login, then signs the person in with Claude and creates their account. They return to Claude with the connector connected.

The dialog box stays off for your listing until you [ask Anthropic to turn it on](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#turn-on-the-dialog-box).

For the benefits and what your users see, read [Add Claude as a sign-in option for your connector](https://claude.com/docs/connectors/building/sign-in-with-claude). To build the flow, follow [Let people sign up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector).

## Let people sign in from your product

Add a [Claude sign-in button](https://platform.claude.com/docs/en/manage-claude/oauth-apps/buttons#sign-in-with-claude) to your login page. For each click, your app sends the user to Claude, exchanges the returned code for an ID token, and finds or creates their account. For the steps and code samples, follow [How to sign users in](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow).

To get new ID tokens later, such as to check that the user’s access hasn’t ended, ask for [offline access](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#refresh-token). A sign-in with offline access makes a [sign-in connection](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-connections), which you or the user can end.

## Open your app to any Claude user

A new app starts in testing, where only its test users can sign in. To let other people sign in, you publish the app and Anthropic reviews it. See [Publish the app for review](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#publish-the-app).

## Considerations

Check these points before you build:

* **Your organization:** You need a Claude Console organization on the first-party Claude API (`api.anthropic.com`). See the [setup requirements](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#prerequisites).
* **Your users:** Some people in Claude Enterprise organizations [can’t sign in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#errors), even if they signed up that way earlier. Give every account another way to log in.
* **Your connector’s reach:** Some people [never see the dialog box](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#when-claude-doesnt-send-the-parameter), such as members of Claude Enterprise organizations and people on the Claude mobile apps.
* **Your apps:** If a desktop, mobile, or CLI app [waits for the sign-in’s result](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#if-an-app-starts-the-sign-in), don’t let it get the result from your back end, such as by polling. Someone else could sign in as your user.

## Reference

<CardGroup cols={2}>
  <Card title="Sign-in scopes, tokens, and claims" icon="book" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims">
    The values that sign-in requests and ID tokens use
  </Card>

  <Card title="OAuth endpoints and parameters" icon="book" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters">
    Endpoints, client authentication, and errors
  </Card>
</CardGroup>
