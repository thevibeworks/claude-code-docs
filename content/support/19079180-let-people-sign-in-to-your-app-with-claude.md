# Let people sign in to your app with Claude

You can let people sign up for and sign in to your app with their Claude account. This article gives developers an overview of how it works and how to set it up.

Signing in with Claude is in beta.

## How it works

Claude acts as an OpenID Connect provider. Your app gets an ID that's unique to your app, and it can ask for the person's name and email address. It doesn't get access to their Claude data, plan, or billing.

## Set it up

You need the Admin role in a Claude Console organization. Organizations managed through a cloud provider can't create an app.

1. Create an OAuth app in the Claude Console.

2. Under **What the app can do**, select "Sign in with Claude for individuals."

3. Accept the terms when you're prompted.

4. Add your redirect URIs and set up client authentication.

5. Add a sign-in button to your app's login page.

6. Test the app with up to 10 test users.

7. Verify your app's domain.

8. Publish the app for review.

Anthropic reviews the app before everyone can use it, and we don't have a set review time. You can skip domain verification and review if your organization has invoiced billing or the app is limited to your own organization.

For the full steps, see the **[Claude Platform Docs](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude)**.

## Let people sign up from your connector

If you manage a Verified connector, people can create an account with you while they connect it to Claude. To link the connector and test sign-up, open your OAuth app in the Console and navigate to **Settings > Connectors**.

Learn more about **[letting people sign up from your connector](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector)**.

## Plan for account changes

- Don't rely on us to notify you when someone unlinks your app or deletes their Claude account.

- People who sign up with Claude don't have a password with you, so give them a way to recover their account.

- You decide how to match and merge accounts. Only treat an email address as verified if Claude marks it as verified.

To bill customers' Claude usage to their own organization, learn more about **[offering linked billing in your platform](https://support.claude.com/en/articles/18467110)**.