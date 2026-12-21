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

If you offer end customers zero data retention (ZDR), [plan how to separate traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic) with your Anthropic account team before you link anything.

## If you use Amazon Bedrock

* **Where you create user profiles:** In an organization on the Claude API, unless you [create them on Claude Platform on AWS instead](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#if-you-create-profiles-on-claude-platform-on-aws).
* **What you link first:** Each AWS account that sends user profile IDs to Amazon Bedrock. Link each one to the organization that creates your user profiles. If you want [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) or ZDR for an account, always start its link from AWS. Ask your Anthropic account team how. For ZDR, see [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention?cloud=aws_bedrock#set-up-zdr). For any other account, [link it from the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#link-an-aws-account-or-google-cloud-project). Then, tell your account team which accounts you linked.
* **Where the ID goes:** [In the request body](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#send-the-id-on-amazon-bedrock), on the [requests that can carry it](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock-models).

### Requests that can carry a user profile ID

User profiles work on [Claude in Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock). On [Claude on Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy), they work with the Messages API, `InvokeModel`, and `Converse`, including streaming.

Every model accepts a user profile ID except Claude Opus 4.1. Leave the ID out of requests for that model, because a request that carries it can fail with a `400`. Leave it out of batch inference jobs as well. Requests without the ID aren’t attributed to an end customer.

### Send the ID in the request body

Amazon Bedrock doesn’t read the `anthropic-user-profile-id` header, so a request that carries the ID only in the header isn’t attributed. Don’t rely on an error to catch this. The SDK client for the Claude API puts the ID in the header, so don’t use that client here.

Send the ID in a top-level `user_profile_id` field. The [latest SDK client for `bedrock-mantle`](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#install-an-sdk) puts it there for you:

<CodeGroup exclude="shell:CLI">
  ```bash cURL
  curl https://bedrock-mantle.us-east-1.api.aws/anthropic/v1/messages \
    --aws-sigv4 "aws:amz:us-east-1:bedrock-mantle" \
    -u "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
    -H "content-type: application/json" \
    -H "anthropic-version: 2026-10-21" \
    -d '{
      "model": "anthropic.claude-opus-5-5",
      "max_tokens": 1024,
      "user_profile_id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      "messages": [{"role": "user", "content": "Hello, Claude"}]
    }'
  ```

  <CodeGroupItem language="CLI">
    The `ant` CLI doesn’t sign requests for the `bedrock-mantle` endpoint. Use cURL or the SDK.
  </CodeGroupItem>

  ```python Python
  from anthropic import AnthropicBedrockMantle

  client = AnthropicBedrockMantle(aws_region="us-east-1")

  message = client.messages.create(
      model="anthropic.claude-opus-5-5",
      max_tokens=1024,
      messages=[{"role": "user", "content": "Hello, Claude"}],
      user_profile_id="uprof_011CZkZCu8hGbp5mYRQgUmz9",
  )

  print(message)
  ```

  ```typescript TypeScript
  import { AnthropicBedrockMantle } from "@anthropic-ai/bedrock-sdk";

  const client = new AnthropicBedrockMantle({ awsRegion: "us-east-1" });

  const message = await client.messages.create({
    model: "anthropic.claude-opus-5-5",
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    user_profile_id: "uprof_011CZkZCu8hGbp5mYRQgUmz9"
  });

  console.log(message);
  ```

  ```csharp C#
  using Anthropic.Bedrock;
  using Anthropic.Models.Messages;

  var client = new AnthropicBedrockMantleClient(new() { AwsRegion = "us-east-1" });

  var message = await client.Messages.Create(new()
  {
      Model = "anthropic.claude-opus-5-5",
      MaxTokens = 1024,
      Messages = [new UserMessageParam { Content = "Hello, Claude" }],
      UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  });

  Console.WriteLine(message);
  ```

  ```go Go
  import (
  	"context"
  	"fmt"
  	"log"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  	"github.com/anthropics/anthropic-sdk-go/v2/bedrock"
  )

  func main() {
  	client, err := bedrock.NewMantleClient(
  		context.Background(),
  		bedrock.MantleClientConfig{AWSRegion: "us-east-1"},
  	)
  	if err != nil {
  		log.Fatal(err)
  	}

  	message, err := client.Messages.New(context.Background(), anthropic.MessageNewParams{
  		Model:     "anthropic.claude-opus-5-5",
  		MaxTokens: 1024,
  		Messages: []anthropic.MessageParam{
  			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello, Claude")),
  		},
  		UserProfileID: anthropic.String("uprof_011CZkZCu8hGbp5mYRQgUmz9"),
  	})
  	if err != nil {
  		log.Fatal(err)
  	}

  	fmt.Println(message.RawJSON())
  }
  ```

  ```java Java
  import com.anthropic.bedrock.backends.BedrockMantleBackend;
  import com.anthropic.client.AnthropicClient;
  import com.anthropic.client.okhttp.AnthropicOkHttpClient;
  import com.anthropic.models.messages.MessageCreateParams;
  import software.amazon.awssdk.regions.Region;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.builder()
          .backend(BedrockMantleBackend.builder()
              .region(Region.US_EAST_1)
              .fromEnv()
              .build())
          .build();

      var params = MessageCreateParams.builder()
          .model("anthropic.claude-opus-5-5")
          .maxTokens(1024L)
          .addUserMessage("Hello, Claude")
          .userProfileId("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .build();
      var message = client.messages().create(params);

      IO.println(message);
  }
  ```

  ```php PHP
  use Anthropic\Bedrock\MantleClient;

  $client = new MantleClient(awsRegion: 'us-east-1');

  $message = $client->messages->create(
      model: 'anthropic.claude-opus-5-5',
      maxTokens: 1024,
      messages: [['role' => 'user', 'content' => 'Hello, Claude']],
      userProfileID: 'uprof_011CZkZCu8hGbp5mYRQgUmz9',
  );

  echo json_encode($message, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::BedrockMantleClient.new(aws_region: "us-east-1")

  message = client.messages.create(
    model: "anthropic.claude-opus-5-5",
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    user_profile_id: "uprof_011CZkZCu8hGbp5mYRQgUmz9"
  )

  puts message
  ```

  ```rust Rust
  use anthropic::{
      platforms::bedrock_mantle,
      types::messages::{MessageCreateParams, MessageParam},
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = bedrock_mantle::ClientBuilder::from_env()
          .region("us-east-1")
          .build()?;

      let question = MessageParam::user("Hello, Claude");
      let params = MessageCreateParams::builder()
          .model("anthropic.claude-opus-5-5")
          .max_tokens(1024)
          .messages([question])
          .user_profile_id("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .build();
      let message = client.messages().create(&params).await?;

      println!("{message:#?}");
      Ok(())
  }
  ```
</CodeGroup>

If you call Amazon Bedrock another way, send the ID as follows:

* **The SDK client for `bedrock-runtime`:** The latest version of `AnthropicBedrock` (csharp: `AnthropicBedrockClient`; go: `bedrock.WithLoadDefaultConfig()`; java: `BedrockBackend`; php: `Bedrock\Client`; ruby: `Anthropic::BedrockClient`; rust: `bedrock::Client`), from the same [SDK package for Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#install-an-sdk), takes the ID the same way. Before you upgrade, check [which models need an earlier SDK version](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy). An earlier version leaves the request unattributed unless you [add the ID yourself](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#if-you-use-an-earlier-sdk-on-bedrock-runtime).
* **`InvokeModel`:** Put `user_profile_id` at the top level of the body.
* **`Converse`:** Put `user_profile_id` in the body’s `additionalModelRequestFields` object.

## If you use Claude Platform on AWS

* **Where you create user profiles:** In your organization on [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), using that platform’s base URL and authentication. The calling principal needs the [user profile IAM actions](https://platform.claude.com/docs/en/api/claude-platform-on-aws-iam-actions#user-profiles).
* **What you link first:** Nothing, if you create the user profiles in this organization. If another organization created them, see [If a request returns a `400`](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-request-returns-a-400).
* **Where the ID goes:** In the `anthropic-user-profile-id` header, which the SDK’s [user profile argument](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request) sets.
* **Restrictions and bans:** The enforcement fields don’t always report them. For what these fields show, see [Manage user profiles on Claude Platform on AWS](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#if-you-use-claude-platform-on-aws).
* **ZDR for end customers:** You accept the **Platform Zero Data Retention terms** in the Verification Portal. See [how to open the portal on your platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms).

## If you use Claude Models on Google Cloud (Anthropic managed)

* **Where you create user profiles:** In your organization on [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed). Authenticate with Google Cloud credentials, not an API key. Use the latest version of the [SDK client for Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#install-an-sdk) or the [organization-level base URL](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#making-requests).
* **What you link first:** Nothing, if you create the user profiles in this organization. If another organization created them, see [If a request returns a `400`](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-request-returns-a-400).
* **Where the ID goes:** In the `anthropic-user-profile-id` header, which the SDK’s [user profile argument](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request) sets.
* **ZDR for end customers:** You accept the **Platform Zero Data Retention terms** in the Verification Portal. See [how to open the portal on your platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms).

## If you use Claude Models on Google Cloud (Google managed)

* **Where you create user profiles:** In an organization on the Claude API, unless you [create them on Claude Platform on AWS instead](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#if-you-create-profiles-on-claude-platform-on-aws).
* **What you link first:** Each Google Cloud project that sends user profile IDs to Claude Models on Google Cloud (Google managed). If you offer ZDR, see [Keep ZDR off a Google Cloud project](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#keep-zdr-off-a-google-cloud-project) before you link a project for end customers who aren’t eligible. [Link each project](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#link-an-aws-account-or-google-cloud-project) to the organization that creates your user profiles. Then, tell your Anthropic account team which projects you linked.
* **Where the ID goes:** In the `anthropic-user-profile-id` header, not in the request body.

With an SDK, use the latest version of the [SDK client for Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed#install-an-sdk-for-accessing-vertex-ai), which you create with `AnthropicVertex` (csharp: `AnthropicVertexClient`; go: `vertex.WithGoogleAuth()`; java: `VertexBackend`; php: `Anthropic\Vertex\Client`; ruby: `Anthropic::VertexClient`; rust: `vertex::Client`). Pass the ID in its [user profile argument](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request), and the client sends the header.

A new user profile can take a minute or more to reach Claude Models on Google Cloud (Google managed), so create it when the end customer signs up rather than right before their first request.

## If you use Microsoft Foundry

The following details are for deployments of [Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry) that are [hosted on Anthropic](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options). If your deployment is hosted on Azure, contact your Anthropic account team before you send user profile IDs.

* **Where you create user profiles:** In an organization on the Claude API. The `/v1/user_profiles` endpoints are not available on Microsoft Foundry.
* **What you link first:** The organization that holds your Foundry resource. To link it, send your Anthropic account team your Foundry resource’s Azure tenant ID and the ID of the organization that creates your user profiles. Then, wait for them to confirm the link.
* **Where the ID goes:** In the `anthropic-user-profile-id` header once the link exists. Until then, a request that carries the ID of a user profile from your Claude API organization returns a `400`.

## Rules and special cases

### If you create user profiles on Claude Platform on AWS for another platform

On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, you can create your user profiles in an organization on Claude Platform on AWS instead of an organization on the Claude API. However, user profiles on Claude Platform on AWS [don’t always report restrictions or bans](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#claude-platform-on-aws).

### If you use an earlier SDK on `bedrock-runtime`

If you used the commands in [Install an SDK for accessing Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#install-an-sdk-for-accessing-bedrock), you might have an earlier version. With that version, add `user_profile_id` to the request body yourself, using `extra_body` (ruby: `request_options: {extra_body: {...}}`; typescript: `body`; php: `extraBodyParams`; java: `.putAdditionalBodyProperty()`; go: `option.WithJSONSet()`; csharp: `MessageCreateParams.FromRawUnchecked()`; rust: `.extra_field()`). Leave the rest of the body as it is, because the SDK builds the URL from the body’s `model` and, if you stream, `stream: true`. In the TypeScript and C# SDKs, that option replaces the whole body, so include every field of the request along with `user_profile_id`.

### If you need to move or add a link

The Verification Portal refuses an account or project that’s already linked to another organization, and it limits how many you can link. To move one or link more, contact your Anthropic account team.

### How each platform checks the ID

Some platforms check the ID on every request. For which ones, and what they return, see [If a request returns a `400`](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-request-returns-a-400).

Claude Models on Google Cloud (Google managed) rejects a malformed ID with a `400`. So does Amazon Bedrock on the [requests that can carry a user profile ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock-models). Both platforms can refuse requests for a user profile that has an open [restriction or ban](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#check-whether-anthropic-has-restricted-or-banned-a-profile). On these two platforms, a successful response doesn’t confirm that the ID matches one of your user profiles. Send only the IDs of user profiles you created, and send them only from accounts and projects you linked.
