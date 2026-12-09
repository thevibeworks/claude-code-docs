---
title: Use user profiles on a cloud platform
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms
description: Where to create user profiles, what to link first, and how to send a user profile ID on each cloud platform that offers Claude.
---

If you use Claude through a cloud platform, setting up user profiles depends on that platform. The platform determines which organization holds your user profiles, what you link to that organization first, and where each request carries a user profile’s ID. For what user profiles do and whether you need them, see [How user profiles work](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work). For who gets a user profile and how to create one, see [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests).

To have Claude Code add user profiles to your code, see the `/claude-api user-profiles` subcommand in [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests). The code it writes puts each user profile ID where this page says, but the subcommand doesn’t link accounts, projects, or organizations for you.

## Which organization holds your user profiles

On Amazon Bedrock, Claude Models on Google Cloud (Google managed), and Microsoft Foundry, you create user profiles in an Anthropic organization on another platform. This is usually the Claude API. That organization’s credentials are only for managing user profiles, and your requests to Claude still use your cloud platform’s credentials. Each platform’s section says which organizations work.

On these three platforms, if you also serve end customers on the Claude API, create every user profile in the organization that serves them there. Don’t create user profiles in a new organization for each platform. If you have a separate organization for your own usage, don’t create them there either. Each end customer then has one user profile and one ID across the Claude API and these platforms.

On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, either [access type](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#decide-who-gets-a-profile) works: `application` or `passthrough`.

Pick the organization carefully before you link anything to it, because you can’t unlink an account or project yourself. For the limits on links, see [If you need to move or add a link](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#if-you-need-to-move-or-add-a-link).

## If you use Amazon Bedrock

* **Where you create user profiles:** In an organization on the Claude API, unless you [create them on Claude Platform on AWS instead](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#if-you-create-profiles-on-claude-platform-on-aws).
* **What you link first:** Each AWS account that sends requests with user profile IDs to Amazon Bedrock. Link each one to the organization that creates your user profiles before you send user profile IDs from it. For the steps, see [Link an AWS account or Google Cloud project](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#link-an-aws-account-or-google-cloud-project). Then, tell your account team which accounts you linked. You don’t need to link an account you use only for your own usage.
* **Where the ID goes:** In the `user_profile_id` field at the top level of the request body, not in the `anthropic-user-profile-id` header. Send it only on the [requests that can carry a user profile ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock-models). See [How each platform checks the ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#how-each-platform-checks-the-id).

### Requests that can carry a user profile ID

User profiles work on [Claude in Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock) and with `InvokeModel` on [Claude on Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy), including streaming with `InvokeModelWithResponseStream`. Send a user profile ID only on requests for these models, though not every one of them is on both endpoints:

* Claude 4.7 and later models
* Claude Sonnet 4.6
* Claude Haiku 4.5

Leave the ID out of requests for any other model, because a request that carries it can fail with a `400`. If an SDK client sets the ID on every request it sends, send requests for other models through a second client that doesn’t. Leave it out of Amazon Bedrock batch inference jobs as well.

Requests without the ID aren’t attributed to an end customer.

User profiles are not available with the `Converse` API. Use `InvokeModel` or the `bedrock-mantle` endpoint instead.

### Send the ID in the request body

Amazon Bedrock doesn’t read the `anthropic-user-profile-id` header, so a request that carries the ID only in the header isn’t attributed. Don’t rely on an error to catch this.

Here’s where the ID goes in a `bedrock-mantle` body. For a `bedrock-runtime` body, see the last two items in the following list.

```json
{
  "model": "anthropic.claude-opus-5-5",
  "max_tokens": 1024,
  "user_profile_id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  "messages": [{ "role": "user", "content": "Hello, Claude" }]
}
```

How the ID gets into the body depends on how you call Amazon Bedrock:

* **The SDK client for the Claude API:** Don’t send a user profile ID to Amazon Bedrock through this client. It puts the ID in the header, whatever base URL you give it.
* **The SDK client for `bedrock-mantle`:** Use the latest version of [the `bedrock-mantle` client](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#install-an-sdk), which you create with `AnthropicBedrockMantle` (csharp: `AnthropicBedrockMantleClient`; go: `bedrock.NewMantleClient()`; java: `BedrockMantleBackend`; php: `MantleClient`; ruby: `Anthropic::BedrockMantleClient`). Pass the ID in the SDK’s [user profile argument](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request), and the client puts it in the body.
* **The SDK client for `bedrock-runtime`:** If you call `InvokeModel` through `AnthropicBedrock` (csharp: `AnthropicBedrockClient`; go: `bedrock.WithLoadDefaultConfig()`; java: `BedrockBackend`; php: `Bedrock\Client`; ruby: `Anthropic::BedrockClient`), the [latest version of the SDK](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#latest-versions) puts the [user profile argument](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request) in the request body for you. An earlier version doesn’t, so unless you add the ID yourself, the request isn’t attributed. In TypeScript and C#, the version that counts is the Bedrock package’s, `@anthropic-ai/bedrock-sdk` or `Anthropic.Bedrock`. For models numbered 4.6 or lower, or to add the ID with an earlier version, see [If you use an earlier SDK on `bedrock-runtime`](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#if-you-use-an-earlier-sdk-on-bedrock-runtime).
* **`InvokeModel` called directly:** Put the model ID in the request’s URL (`modelId` in an AWS SDK) rather than the body. The body also needs an `anthropic_version` field, such as `"anthropic_version": "bedrock-2023-05-31"`.

If you start from an example in [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#making-requests), change its model to one that [accepts a user profile ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock-models).

## If you use Claude Platform on AWS

* **Where you create user profiles:** In your organization on [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), using that platform’s base URL and authentication. The calling principal needs the [user profile IAM actions](https://platform.claude.com/docs/en/api/claude-platform-on-aws-iam-actions#user-profiles).
* **What you link first:** Nothing, if you create the user profiles in this organization. If another organization created them, see [If a request returns a `400`](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-request-returns-a-400).
* **Where the ID goes:** In the `anthropic-user-profile-id` header, which the SDK’s [user profile argument](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request) sets.
* **Restrictions and bans:** The enforcement fields don’t always report them. For what these fields show, see [Manage user profiles on Claude Platform on AWS](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#if-you-use-claude-platform-on-aws).

## If you use Claude Models on Google Cloud (Anthropic managed)

* **Where you create user profiles:** In your organization on [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed), where you can create, retrieve, list, and update them. Authenticate with Google Cloud credentials, not an API key, and use the latest version of [the SDK client for Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#install-an-sdk) or the [organization-level base URL](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#making-requests).
* **What you link first:** Nothing, if you create the user profiles in this organization. If another organization created them, see [If a request returns a `400`](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-request-returns-a-400).
* **Where the ID goes:** In the `anthropic-user-profile-id` header, which the SDK’s [user profile argument](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request) sets.

## If you use Claude Models on Google Cloud (Google managed)

* **Where you create user profiles:** In an organization on the Claude API, unless you [create them on Claude Platform on AWS instead](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#if-you-create-profiles-on-claude-platform-on-aws).
* **What you link first:** Each Google Cloud project that sends requests with user profile IDs to [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed). Link each one to the organization that creates your user profiles before you send user profile IDs from it. For the steps, see [Link an AWS account or Google Cloud project](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#link-an-aws-account-or-google-cloud-project). Then, tell your account team which projects you linked. You don’t need to link a project you use only for your own usage.
* **Where the ID goes:** In the `anthropic-user-profile-id` header, not in the request body. See [How each platform checks the ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#how-each-platform-checks-the-id).

With an SDK, use the latest version of [the SDK client for Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed#install-an-sdk-for-accessing-vertex-ai), which you create with `AnthropicVertex` (csharp: `AnthropicVertexClient`; go: `vertex.WithGoogleAuth()`; java: `VertexBackend`; php: `Anthropic\Vertex\Client`; ruby: `Anthropic::VertexClient`). Pass the ID in its [user profile argument](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request), and the client sends the header.

A new user profile can take a minute or more to reach Claude Models on Google Cloud (Google managed), so create it when the end customer signs up rather than right before their first request.

## If you use Microsoft Foundry

The following details are for deployments of [Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry) [hosted on Anthropic](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options). If your deployment is hosted on Azure, contact your account team before you send user profile IDs.

* **Where you create user profiles:** In an organization on the Claude API. The `/v1/user_profiles` endpoints are not available on Microsoft Foundry.
* **What you link first:** The organization that holds your Foundry resource. It has to be linked to the organization that creates your user profiles. To request the link, contact your account team. Give them the ID of the organization that creates your user profiles and the Azure tenant ID of your Foundry resource. Then, wait for them to confirm the link.
* **Where the ID goes:** In the `anthropic-user-profile-id` header once the link exists. Until then, a request that carries the ID of a user profile from your Claude API organization returns a `400`.

## Rules and special cases

### If you create user profiles on Claude Platform on AWS for another platform

On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, you can create your user profiles in an organization on Claude Platform on AWS instead of an organization on the Claude API. However, user profiles on Claude Platform on AWS [don’t always report restrictions or bans](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#claude-platform-on-aws).

### If you use an earlier SDK on `bedrock-runtime`

On the API version that the latest SDK sends, `InvokeModel` requests can fail with a `400` for some models. These are the models numbered 4.6 or lower in the model table of [Claude on Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy). For these models, stay on the previous major version of the SDK. To install it, use the commands in [Install an SDK for accessing Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#install-an-sdk-for-accessing-bedrock).

With an earlier version, add `user_profile_id` to the body of requests for [models that accept it](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock-models), using `extra_body` (ruby: `request_options: {extra_body: {...}}`; typescript: `body`; php: `extraBodyParams`; java: `.putAdditionalBodyProperty()`; go: `option.WithJSONSet()`; csharp: `MessageCreateParams.FromRawUnchecked()`). Leave the rest of the body as it is, because the SDK builds the URL from the body’s `model` and, if you stream, `stream: true`. In the TypeScript and C# SDKs, that option replaces the whole body, so include every field of the request along with `user_profile_id`.

### If you need to move or add a link

Linking happens in Anthropic’s [Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#link-an-aws-account-or-google-cloud-project), which refuses an account or project that’s already linked to another organization and limits how many you can link. To move one or link more, contact your account team.

### How each platform checks the ID

Some platforms check the ID on every request. For which ones, and what they return, see [If a request returns a `400`](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-request-returns-a-400).

Claude Models on Google Cloud (Google managed) rejects a malformed ID with a `400`. So does Amazon Bedrock on the [requests that can carry a user profile ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock-models). Both platforms can refuse requests for a user profile that has an open [restriction or ban](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#check-whether-anthropic-has-restricted-or-banned-a-profile). On these two platforms, a successful response doesn’t confirm that the ID matches one of your user profiles. Send only the IDs of user profiles you created, and send them only from accounts and projects you linked.
