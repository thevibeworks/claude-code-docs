---
title: Test and turn on sign-up from your connector
url: https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test
description: Test sign-up from your connector, turn it on for your users, and fix common problems.
---

<Warning>
  Signing in with Claude is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.
</Warning>

With [sign-up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector), a dialog box in Claude offers **Continue with Claude** to people who add your connector. It stays off for your listing until you ask Anthropic to turn it on. On this page, the app is the OAuth app that your live server uses, not your test app.

## Before you begin

First, [set up sign-up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector) and check the result on your test server.

To find the connector in the Claude Console and request its review, you need one Claude account with two roles:

* **In the Console organization:** The Admin role.
* **In the claude.ai organization that owns your listing:** A role that manages the listing. On a Team or Enterprise plan, use an Owner or Primary owner. The claude.ai Admin role can’t manage listings, and a custom role might not work.

## Test your connector

Your connector’s test page on claude.ai displays the dialog box at each click of **Connect** or **Test again**. Use it first because you can’t limit the dialog box to testers after Anthropic turns it on. Testing doesn’t start a review.

For the test itself, you need all of the following:

* A Claude account that can add connectors. If you can, use one on a Free, Pro, Max, or Ultra plan. On a Team or Enterprise plan, the test might be blocked or add the connector for the whole organization.
* No account in your product with that Claude account’s email address, so that the test creates a new account.
* A browser that isn’t logged in to your product.

If **Who can link** on the app’s **Settings** tab reads **Test users only**, do these things before you deploy:

* Add that account’s email address to the **Test users** list.
* Show the sign-in button only to your test users, for example, by checking a cookie. Otherwise, everyone who visits your login page sees a button that fails for them.
* Make sure that your login page recognizes the browser as a tester’s.

To run the test, follow these steps:

<Steps>
  <Step title="Deploy your changes">
    Deploy to the authorization server that your listing uses.
  </Step>

  <Step title="Open the test page">
    On the app’s **Settings** tab in the Console, find your connector under **Connectors**. Open the test page as the account that you chose for the test:

    * **The account that you use in the Console:** On the connector’s row, click **Test sign-in**.
    * **Another account:** Select **Copy test link** from the row’s menu, and open the link as that account.
  </Step>

  <Step title="Sign up as a new user">
    On the test page, click **Connect**. In Claude’s dialog box, click **Continue with Claude**, and then complete the connection. You should see the same pages as on your test server.
  </Step>

  <Step title="Sign back in">
    Log out of your product and return to the test page. Click **Test again**, click **Continue with Claude**, and complete the connection. You should reach the same account as before.
  </Step>

  <Step title="Sign in from your login page">
    Log out of your product again and return to the test page. Click **Test again**, and then click **Use a different login**. You should see your login page. Click your Claude sign-in button and complete the connection. You should reach the same account as before.
  </Step>

  <Step title="Clean up">
    Remove the connector from Claude, delete the account that the test created in your product, and log out.
  </Step>
</Steps>

If a step doesn’t give the result that it describes, see [Connector troubleshooting](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#troubleshooting).

## Turn on the dialog box

Anthropic reviews the connector before it turns on the dialog box. Usually, you request that review when the app is **Active**, is open to any Claude user, and has no other review open. An earlier connector request counts as an open review.

To request the review after you [test the connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#test-your-connector), follow these steps:

<Steps>
  <Step title="Open the app to any Claude user">
    If the app’s status is **Testing**, [publish it for review](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#publish-the-app). If it’s limited to your organization, [open it to other people](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#open-an-organization-app). Continue when its status is **Active** and **Who can link** reads **Any Claude user**.
  </Step>

  <Step title="Show the sign-in button to everyone">
    People who sign up through the dialog box need the button to sign in again.
  </Step>

  <Step title="Start the request">
    Switch to your organization’s [default workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#how-workspaces-work) in the Console because a request from another workspace fails. On the app’s **Settings** tab, under **Connectors**, click **Submit for review**.
  </Step>

  <Step title="Select your connectors">
    In the **Submit connectors for review** dialog box, select up to 10 connectors whose servers use this app’s client ID. Then, click **Submit for review**.
  </Step>
</Steps>

Anthropic doesn’t email the result, so check the **Sign-up with Claude** column in the connector’s row:

| Status | What it means |
| ----- | ----- |
| **Test link only** | The dialog box appears only on the test page. |
| **In review** | Anthropic is reviewing the connector. |
| **Live** | The dialog box reaches your users within about 2 hours. As soon as the dialog box appears, [test from your listing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#test-from-your-listing). |
| **Not approved** | To find out why, contact [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support). You can request the review again. |

An approved connector reads **Test link only** until Anthropic turns on the dialog box, so don’t submit it again. To find out whether Anthropic approved yours, contact Anthropic support.

To turn off the dialog box, contact Anthropic support. Turning it off also takes about 2 hours.

The Console might let you [submit connectors with the app’s review](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#include-connectors). Some changes and data settings [block or cancel a request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#if-you-cant-request-a-review).

## Test from your listing

Use a Claude account on a Free, Pro, Max, or Ultra plan that has neither your connector nor an account in your product. Use a browser that isn’t logged in to your product.

Add the connector from your listing. In Claude’s dialog box, click **Continue with Claude** and complete the connection. You should see the same pages as on the test page.

If the test fails, ask Anthropic support to turn off the dialog box while you fix the cause.

To find the cause of an unexpected result, see [Connector troubleshooting](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#troubleshooting). To repeat the test as a new user, remove the connector from Claude, delete the test account in your product, and log out.

## Troubleshooting

For errors that `auth.claude.com` returns, see [Sign-in errors](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#errors).

### No dialog box appears

First, check that Anthropic has [turned on the dialog box](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#turn-on-the-dialog-box). If it did so less than 2 hours ago, wait and try again.

Claude displays no dialog box in cases such as these. Some depend on the person’s account:

* The person already has the connector and has completed sign-in to your product. To see the dialog box again, remove the connector and add it again.
* The person is in a Claude Enterprise organization.
* The person is adding the connector for their whole Team organization. Members see the dialog box when they first connect.
* An admin manages how members sign in to your connector.

Some depend on the connector:

* Before it connects, your connector displays a form in Claude, such as a region picker, a field for a server URL, or another required field.
* The person added your server as a custom connector.
* The connector’s button reads **Reconnect** or **Re-authorize**, for example, after a failed connection.

Some depend on where the person connects:

* The person uses Claude for iOS or Claude for Android.
* The person adds a plugin (a bundle of connectors and tools) that includes your connector along with others. The dialog box can still appear later, during the plugin’s setup.

The [test page](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#test-your-connector) is an exception: it can display the dialog box for Enterprise accounts too.

### Both options in the dialog box work the same way

To find the cause, check these in order:

1. **The browser is logged in to your product:** Your server might skip to your permission screen for both options. Log out and try again.
2. **Your authorization URL has its own `idp_hint` value:** Claude doesn’t add `idp_hint=claude`. Tell Anthropic support that your URL has its own value.
3. **Your server doesn’t read the parameter:** Check the code that handles `idp_hint`.

### Your connector is missing or has no test button

Check these causes:

* Your Claude account doesn’t have [both roles](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#before-you-begin): Console Admin and a role that manages the listing.
* The listing isn’t published, isn’t **Verified**, or has more than one server address.
* The listing’s **Authentication requirement** isn’t **Always required**, or the connector displays a form in Claude before it connects.

### Claude’s approval page reads Can’t sign in to Example

<Warning>
  If Anthropic hasn’t approved the app, members who aren’t test users lose sign-in when you open it. You can keep up to 10 as test users by adding them in the same save.
</Warning>

[Open the app to other people](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#open-an-organization-app). The result depends on the app’s approval:

* **Anthropic has approved the app:** Anyone can sign in after a few minutes.
* **Anthropic hasn’t approved the app:** Only test users can sign in until it does.

People outside your Claude Console organization see this message when **Who can link** is limited to your organization.

### A tester can’t sign in, and Who can link reads Test users only

Add the tester’s email address to the app’s **Test users** list. See [Add test users](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#manage-test-users).

### Claude’s request is gone when the person returns

If your session cookie is `SameSite=Strict`, change it to `SameSite=Lax`. If your server resets the session at login, carry the request over to the new session.

### The browser stays on your page after a form post

If your Content Security Policy has a `form-action` directive, it can block the redirect. Add `https://auth.claude.com` and the origin of Claude’s `redirect_uri` to it.

## Special cases

### Submit connectors with the app’s review

When you publish the app, the Console’s dialog box might display **Include your connectors**. Anthropic can then turn on the dialog box in Claude as soon as it approves the app. Include connectors only if you can show the sign-in button to everyone at that point. To include them, follow these steps:

<Steps>
  <Step title="Test each connector">
    Follow [Test your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#test-your-connector) for each one.
  </Step>

  <Step title="Include the connectors when you publish">
    Start to [publish the app for review](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#publish-the-app). Before you submit, under **Include your connectors**, select up to 10 connectors whose servers use this app’s client ID. The Console submits them right after the app.
  </Step>

  <Step title="Show the button to everyone">
    Do this as soon as the app’s status is **Active**.
  </Step>

  <Step title="Check each connector’s status">
    See the [connector statuses](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector-test#turn-on-the-dialog-box). Anthropic can approve the app without approving a connector.
  </Step>
</Steps>

If the app is already in review, **Submit for review** under **Connectors** on the **Settings** tab might be available. In place of step 2, use it from your default workspace to add connectors to the same review. The other steps stay the same.

### If a review request is blocked or canceled

Two cases stop or cancel a connector review request:

* **A change to the app started a review:** This cancels an open request, and its connectors return to **Test link only** or **Not approved**. Request the review again after the app’s review ends.
* **Your Console organization has a data setting such as zero data retention, HIPAA readiness, or a customer-managed encryption key:** You can’t submit connectors in the Console. Contact Anthropic support instead.
