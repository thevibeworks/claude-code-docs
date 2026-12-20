---
title: Claude Platform OAuth
url: https://platform.claude.com/docs/en/manage-claude/oauth-apps/overview
description: Let your users sign in or pay for usage with their Claude account.
---

<Warning>
  Claude Platform OAuth is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.
</Warning>

If your users already use Claude, you might want them to sign up without a new password or to pay for usage through their own organization. With Claude Platform OAuth, people use their Claude account to approve what your product asks for. It powers features such as these:

* [Signing in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude) lets your users sign up for and log in to your product with their Claude account.
* [Linked billing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing) lets your customers pay for the Claude usage in your product through their own Claude organization.

To call Claude for your own product with your organization’s credentials, you don’t need an OAuth app: see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication).

The rest of this page, up to [Choose your path](https://platform.claude.com/docs/en/manage-claude/oauth-apps/overview#choose-your-path), uses Linked billing to explain OAuth apps. For the sign-in flow, see [How signing in with Claude works](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude#how-it-works).

To offer Linked billing, you need an OAuth app and an [identity provider](https://platform.claude.com/docs/en/manage-claude/oauth-apps/overview#no-client-secret) that issues tokens to your back end. Your customers need a Claude organization that pays Anthropic directly: see [Eligible customers](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing#eligible-customers).

## How it works

A customer approves your app once. That creates a connection, which ties their Claude organization to your app until they or you end it.

A user at your customer’s company clicks the [Link your Claude organization button](https://platform.claude.com/docs/en/manage-claude/oauth-apps/buttons#linked-billing) in your product. Your back end sends them to Claude’s approval page on `auth.claude.com`. If they have the Admin or Billing role in the customer’s organization, they approve your app, and the browser comes back with a one-time code. Your back end exchanges the code for the connection’s ID and OAuth tokens. After that, Anthropic can bill the customer’s organization for requests that your back end makes for them.

<Frame>
  ![Sequence diagram: the person approves your app at auth.claude.com, then your back end exchanges the one-time code](https://platform.claude.com/docs/images/linked-billing-round-trip.svg)

  Three participants side by side: the customer's browser, your back end, and auth.claude.com, with time running down. The person clicks the link button, and the browser sends the click to your back end. Your back end redirects the browser to Claude's approval page. In the browser, the person signs in to auth.claude.com and approves your app. Then, auth.claude.com redirects the browser back with a one-time code, and the browser delivers the code to your back end. Your back end sends the code to auth.claude.com in the code exchange and gets back the connection ID and OAuth tokens.
</Frame>

Someone without either role can’t approve: see [What your customers see](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/what-your-customers-see#approving-the-link). If you know OAuth, this is the authorization code flow with PKCE.

### Your OAuth app

Your OAuth app is your product’s registration with Anthropic. An Admin of your Claude organization creates it in the Claude Console, and it gives your product a client ID. On the approval page, customers see its name, its logo, and what it asks for.

### An identity provider for your back end

Your back end can authenticate its requests to `auth.claude.com` with a token from your identity provider, through [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation). Any OpenID Connect issuer works, and there are [guides for common identity providers](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#identity-providers).

## Choose your path

Start with the task you have now. To build a Linked billing integration, [set up your app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/set-up-your-app), [link and bill a test customer](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/link-and-bill-a-customer), and then [test and publish your app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/test-and-publish). Until your app is live, only its test users can link it, so first [add your test customer’s approver](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/test-and-publish#add-test-users).

To support signing in with Claude, [set up your app for sign-in](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup), and then let people [sign up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector) or [sign in from your product](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow). To open the app to any Claude user, [publish it for review](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#publish-the-app).

<CardGroup cols={2}>
  <Card title="Linked billing" icon="coins" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing">
    Decide whether Linked billing fits your product and your customers
  </Card>

  <Card title="Set up your app for Linked billing" icon="settings" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/set-up-your-app">
    Register your app, then go on to link and bill a customer
  </Card>

  <Card title="Manage linked customers" icon="list" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/manage-customers">
    Support a linked customer, check whether they’re still linked, or link them again
  </Card>

  <Card title="Linked billing errors" icon="triangle-alert" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/errors">
    Fix an error that linking or billing returns
  </Card>

  <Card title="What your customers see" icon="browser" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/what-your-customers-see">
    For product and support teams: the approval page, spend caps, and emails that your customers see
  </Card>

  <Card title="OAuth endpoints and parameters" icon="book" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters">
    Look up an exact endpoint, parameter, scope, OAuth token field, or error
  </Card>

  <Card title="Let people sign in with Claude" icon="fingerprint" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude">
    Decide whether sign-in with a Claude account fits your product
  </Card>

  <Card title="Add Claude as a sign-in option for your connector" icon="link" href="https://claude.com/docs/connectors/building/sign-in-with-claude">
    For connector developers: the benefits, the requirements, and what your users see
  </Card>
</CardGroup>
