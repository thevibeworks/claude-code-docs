---
title: Claude in Microsoft Foundry
url: https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry
description: Access Claude models through Microsoft Foundry with Azure-native endpoints and authentication.
---

This guide shows you how to set up Claude in Microsoft Foundry and make API calls to it. You can use one of Anthropic’s client SDKs or direct HTTP requests. When you access Claude in Microsoft Foundry, you pay for Claude usage through the Azure Marketplace. [API model IDs and deployments](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#api-model-ids-and-deployments) lists the available models. Features such as the [1M-token context window](https://platform.claude.com/docs/en/build-with-claude/context-windows) are also available. You manage costs through your Azure subscription.

Claude is available in Global Standard and US Data Zone Standard deployment types in Foundry resources, billed in Claude Consumption Units through the Azure Marketplace. Visit [Claude in Microsoft Foundry pricing](https://platform.claude.com/docs/en/about-claude/pricing#claude-in-microsoft-foundry-pricing) for details.

## Hosting options

Claude models in Microsoft Foundry are available in two hosting options. You choose the hosting option when you configure the deployment.

|  | Hosted on Azure | Hosted on Anthropic |
| ----- | ----- | ----- |
| Where inference runs | Anthropic-operated service running on Azure infrastructure | Anthropic-operated service running on Anthropic infrastructure |
| Model availability | [Some Opus, Sonnet, and Haiku models](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#api-model-ids-and-deployments) | [All Claude models available on Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#api-model-ids-and-deployments) |
| Deployment types | Global Standard, US Data Zone Standard | Global Standard |
| Recommended for | Most workloads | Workloads that need [models hosted only on Anthropic](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#api-model-ids-and-deployments) or [features available only when hosted on Anthropic](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#additional-features-not-supported-when-hosted-on-azure) |

For deployments hosted on Azure, Anthropic processes prompts and completions on Azure infrastructure and stores retained content there. Retained content includes content flagged by Anthropic’s safety systems for Anthropic to review. Operational data that contains no prompts or completions is stored on Anthropic’s systems outside Azure. Examples include safety classifier scores, identifiers, and usage and billing data.

<Note>
  Anthropic acts as an independent processor for Microsoft. Customers using Claude through Microsoft Foundry are subject to Anthropic’s [data use terms](https://www.anthropic.com/legal). Anthropic provides its safety and data commitments.
</Note>

If you have data retention or HIPAA requirements, see [Data handling on Claude in Microsoft Foundry](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling) before you send data.

## Prerequisites

Before you start, ensure you have:

* An active Azure subscription
* Access to the [Foundry portal](https://ai.azure.com/)
* An Azure role-based access control (RBAC) role, such as **Foundry User** or **Cognitive Services User**, for the Foundry resource that you create in [Provisioning](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#provisioning)
* Optional: the [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) to get [Microsoft Entra ID](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#microsoft-entra-authentication) tokens with `az account get-access-token`

## Install an SDK

Anthropic’s [client SDKs](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) support Foundry through a platform-specific package or client class. The examples on this page also show requests with cURL and the `ant` CLI. To set up the CLI, see [CLI quickstart](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart).

<Tabs>
  <Tab title="Python">
    ```bash
    pip install -U "anthropic"

    # For Entra ID authentication, also install the Azure Identity library
    pip install azure-identity
    ```
  </Tab>

  <Tab title="TypeScript">
    ```bash
    npm install @anthropic-ai/foundry-sdk

    # For Entra ID authentication, also install the Azure Identity library
    npm install @azure/identity
    ```
  </Tab>

  <Tab title="C#">
    ```bash
    dotnet add package Anthropic.Foundry
    ```
  </Tab>

  <Tab title="Go">
    ```bash
    go get github.com/anthropics/anthropic-sdk-go/v2/foundry

    # For Entra ID authentication, also install the Azure Identity library
    go get github.com/Azure/azure-sdk-for-go/sdk/azidentity
    ```
  </Tab>

  <Tab title="Java">
    <Tabs>
      <Tab title="Gradle">
        ```kotlin
        implementation("com.anthropic:anthropic-java:3.26.0")
        implementation("com.anthropic:anthropic-java-foundry:3.26.0")
        ```
      </Tab>

      <Tab title="Maven">
        ```xml
        <dependency>
            <groupId>com.anthropic</groupId>
            <artifactId>anthropic-java</artifactId>
            <version>3.26.0</version>
        </dependency>
        <dependency>
            <groupId>com.anthropic</groupId>
            <artifactId>anthropic-java-foundry</artifactId>
            <version>3.26.0</version>
        </dependency>
        ```
      </Tab>
    </Tabs>

    For Entra ID authentication, also add the Azure Identity library (`com.azure:azure-identity`) to your build, at the latest version on [Maven Central](https://central.sonatype.com/artifact/com.azure/azure-identity).
  </Tab>

  <Tab title="PHP">
    ```bash
    composer require "anthropic-ai/sdk" "guzzlehttp/guzzle:^7"
    ```
  </Tab>

  <Tab title="Ruby">
    ```bash
    bundle add anthropic
    ```

    For Entra ID authentication, you pass the client a token provider. The provider in [Microsoft Entra authentication](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#microsoft-entra-authentication) gets its tokens from the [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli), so install the Azure CLI to use that provider.
  </Tab>

  <Tab title="Rust">
    ```bash
    cargo add anthropic --features foundry
    cargo add tokio --features macros,rt-multi-thread

    # For Entra ID authentication, also install the Azure Identity library and anyhow
    cargo add anyhow azure_core azure_identity
    ```
  </Tab>
</Tabs>

## Provisioning

Foundry uses a two-level hierarchy: **resources** contain your security and billing configuration, whereas **deployments** are the model instances you call through the API. You’ll first create a Foundry resource, then create one or more Claude deployments within it.

### Provisioning Foundry resources

To provision your resource:

1. Navigate to the [Foundry portal](https://ai.azure.com/).
2. Create or select a Foundry resource in an [Azure region where your model is available](https://learn.microsoft.com/en-us/azure/foundry/foundry-models/how-to/use-foundry-models-claude). You can follow Microsoft’s [instructions for creating a Foundry resource](https://learn.microsoft.com/en-us/azure/ai-services/multi-service-resource?pivots=azportal) or [create a Foundry project](https://learn.microsoft.com/en-us/azure/foundry/how-to/create-projects), which creates a resource for you.
3. Note your resource name, which is `{resource}` in API endpoints such as `https://{resource}.services.ai.azure.com/anthropic/v1/*`.

To restrict network access, you can [add your resource to a private network](https://learn.microsoft.com/en-us/azure/foundry/how-to/configure-private-link) (Azure Virtual Network).

### Creating Foundry deployments

After creating your resource, deploy a Claude model to make it available for API calls.

Before you deploy Claude Opus 5.6 for this page’s examples, check its [data retention requirement](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#models-that-require-data-retention). That model is [hosted on Anthropic](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options) only. If you need Azure hosting or a US Data Zone deployment, choose a [model hosted on Azure](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#api-model-ids-and-deployments).

To deploy a model in the new Foundry portal (the **New Foundry** toggle is on), follow these steps:

1. Sign in to the Foundry portal. From the portal homepage, select **Discover** in the upper-right navigation, then **Models** in the left pane to open the model catalog.

2. Search for and select a Claude model (for example, `claude-opus-5-6`). Each model appears once in the catalog regardless of how many hosting options it supports.

3. On the model card, select **Deploy**, then **Custom settings** to open the deployment settings pane. If you select **Default settings** instead, the deployment is automatically configured as Hosted on Azure for models available in both hosting options.

4. On your first Claude deployment, review the Azure Marketplace terms, select an industry, and select **Agree and Proceed** to accept the terms and subscribe to the Azure Marketplace offer.

5. Configure the deployment:

   * **Deployment name:** Defaults to the model ID, but you can customize it (for example, `my-claude-deployment`). The deployment name cannot be changed after creation.
   * **Model version:** This setting determines the [hosting option](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options). Expand **Model version settings**, open the **Model version** dropdown menu, and select the version labeled with the hosting option that you want.
   * **Region scope:** Select **Global**, or **Data Zone** if the deployment is hosted on Azure. **Data Zone** creates a US Data Zone Standard deployment, which keeps inference within the United States. For pricing, see [Inference geography](https://platform.claude.com/docs/en/about-claude/pricing#foundry-inference-geography).

6. Select **Deploy** and wait for provisioning to complete.

7. Once deployed, select **Build** in the upper-right navigation, then **Models** in the left pane, and open your deployment. The **Details** tab shows the **Target URI** (your endpoint URL) and **Key** (your API key).

If the **New Foundry** toggle is off, you are in the classic portal layout. There, open **Model catalog** in the left pane to find and deploy a model, and open **Models + endpoints** (under **My assets**) to view your deployments and their endpoint details.

<Note>
  The deployment name you choose becomes the value you pass in the `model` parameter of your API requests. You can create multiple deployments of the same model with different names to manage separate configurations or rate limits.
</Note>

## Authentication

Claude in Microsoft Foundry supports two authentication methods: API keys and Entra ID tokens. Both methods use endpoints in the format `https://{resource}.services.ai.azure.com/anthropic/v1/*`. For [Claude Mythos models](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#api-model-ids-and-deployments), use [Entra ID tokens](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#microsoft-entra-authentication).

### API key authentication

After provisioning your Foundry Claude resource, you can obtain an API key from the Foundry portal:

1. In the Foundry portal, select **Build** in the upper-right navigation, then **Models** in the left pane.
2. Open your Claude deployment and select the **Details** tab.
3. Copy the **Key** value (and note the **Target URI** for your endpoint).
4. Use either the `api-key` or `x-api-key` header in your requests, or provide it to the SDK.

The SDK’s Foundry client requires an API key and either a resource name or base URL, and automatically reads them from the following environment variables if they are defined:

* `ANTHROPIC_FOUNDRY_API_KEY` - Your API key
* `ANTHROPIC_FOUNDRY_RESOURCE` - Your resource name (for example, `example-resource`)
* `ANTHROPIC_FOUNDRY_BASE_URL` - Alternative to resource name in every SDK except C#: the full base URL (for example, `https://example-resource.services.ai.azure.com/anthropic/`)

<Note>
  The `resource` and `base_url` parameters are mutually exclusive. Provide either the resource name (which the SDK uses to construct the URL as `https://{resource}.services.ai.azure.com/anthropic/`) or the full base URL directly.
</Note>

The following example authenticates with an API key. Replace any `{resource}` or `example-resource` with your resource name. If you chose a custom deployment name, use it in place of the model ID.

<CodeGroup>
  ```bash cURL
  curl https://{resource}.services.ai.azure.com/anthropic/v1/messages \
    -H "content-type: application/json" \
    -H "api-key: YOUR_AZURE_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 1024,
      "messages": [
        {"role": "user", "content": "Hello!"}
      ]
    }'
  ```

  ```bash CLI
  # ant reads ANTHROPIC_API_KEY
  export ANTHROPIC_API_KEY="YOUR_AZURE_API_KEY"

  ant messages create \
    --base-url https://example-resource.services.ai.azure.com/anthropic \
    --model claude-opus-5-6 \
    --max-tokens 1024 \
    --message '{role: user, content: "Hello!"}'
  ```

  ```python Python
  import os
  from anthropic import AnthropicFoundry

  client = AnthropicFoundry(
      api_key=os.environ.get("ANTHROPIC_FOUNDRY_API_KEY"),
      resource="example-resource",  # your resource name
  )

  message = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[{"role": "user", "content": "Hello!"}],
  )
  print(message.content)
  ```

  ```typescript TypeScript
  import AnthropicFoundry from "@anthropic-ai/foundry-sdk";

  const client = new AnthropicFoundry({
    apiKey: process.env.ANTHROPIC_FOUNDRY_API_KEY,
    resource: "example-resource" // your resource name
  });

  const message = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello!" }]
  });
  console.log(message.content);
  ```

  ```csharp C#
  using Anthropic.Foundry;
  using Anthropic.Models.Messages;

  // The C# client always builds the base URL from the resource name.
  // It does not read ANTHROPIC_FOUNDRY_BASE_URL.
  var client = new AnthropicFoundryClient(
      new AnthropicFoundryApiKeyCredentials(
          Environment.GetEnvironmentVariable("ANTHROPIC_FOUNDRY_API_KEY")!,
          "example-resource"
      )
  );

  var response = await client.Messages.Create(new MessageCreateParams
  {
      Model = "claude-opus-5-6",
      MaxTokens = 1024,
      Messages = [new UserMessageParam { Content = "Hello!" }],
  });

  Console.WriteLine(
      string.Join("", response.Content
          .Select(block => block.Value)
          .OfType<TextBlock>()
          .Select(textBlock => textBlock.Text)));
  ```

  ```go Go
  package main

  import (
  	"context"
  	"fmt"
  	"os"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  	"github.com/anthropics/anthropic-sdk-go/v2/foundry"
  )

  func main() {
  	client, err := foundry.NewClient(foundry.ClientConfig{
  		APIKey:   os.Getenv("ANTHROPIC_FOUNDRY_API_KEY"),
  		Resource: "example-resource", // your resource name
  	})
  	if err != nil {
  		panic(err)
  	}

  	message, err := client.Messages.New(context.Background(), anthropic.MessageNewParams{
  		Model:     "claude-opus-5-6",
  		MaxTokens: 1024,
  		Messages: []anthropic.MessageParam{
  			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello!")),
  		},
  	})
  	if err != nil {
  		panic(err)
  	}
  	fmt.Println(message.Content)
  }
  ```

  ```java Java
  import com.anthropic.client.AnthropicClient;
  import com.anthropic.client.okhttp.AnthropicOkHttpClient;
  import com.anthropic.foundry.backends.FoundryBackend;
  import com.anthropic.models.messages.MessageCreateParams;

  void main() {
      // Requires env vars: ANTHROPIC_FOUNDRY_API_KEY, ANTHROPIC_FOUNDRY_RESOURCE
      AnthropicClient client = AnthropicOkHttpClient.builder()
          .backend(FoundryBackend.fromEnv())
          .build();

      MessageCreateParams params = MessageCreateParams.builder()
          .model("claude-opus-5-6")
          .maxTokens(1024)
          .addUserMessage("Hello!")
          .build();

      client.messages().create(params).content().stream()
          .flatMap(block -> block.text().stream())
          .forEach(textBlock -> IO.println(textBlock.text()));
  }
  ```

  ```php PHP
  use Anthropic\Foundry;

  $client = Foundry\Client::withCredentials(
      apiKey: getenv('ANTHROPIC_FOUNDRY_API_KEY'),
      baseUrl: 'https://example-resource.services.ai.azure.com/anthropic',
  );

  $message = $client->messages->create(
      maxTokens: 1024,
      messages: [
          ['role' => 'user', 'content' => 'Hello!']
      ],
      model: 'claude-opus-5-6',
  );
  echo array_find($message->content, fn ($block) => $block->type === 'text')->text;
  ```

  ```ruby Ruby
  require "anthropic"

  client = Anthropic::FoundryClient.new(
    api_key: ENV.fetch("ANTHROPIC_FOUNDRY_API_KEY"),
    resource: "example-resource" # your resource name
  )

  message = client.messages.create(
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [{role: "user", content: "Hello!"}]
  )

  message.content.grep(Anthropic::Models::TextBlock).each { |block| puts block.text }
  ```

  ```rust Rust
  use anthropic::{
      platforms::foundry,
      types::messages::{MessageCreateParams, MessageParam},
  };

  // Reads the API key from ANTHROPIC_FOUNDRY_API_KEY
  let client = foundry::ClientBuilder::from_env()
      .resource("example-resource") // your resource name
      .build()?;

  let question = MessageParam::user("Hello!");
  let params = MessageCreateParams::new("claude-opus-5-6", [question], 1024);
  let message = client.messages().create(params).await?;
  println!("{}", message.text());
  ```
</CodeGroup>

<Warning>
  Keep your API keys secure. Never commit them to version control or share them publicly. Anyone with access to your API key can make requests to Claude through your Foundry resource.
</Warning>

### Microsoft Entra authentication

Entra ID authentication lets you manage access with Azure RBAC, integrate with your organization’s identity management, and avoid handling API keys manually. To use Entra ID tokens:

1. Enable [Microsoft Entra ID authentication](https://learn.microsoft.com/en-us/azure/ai-foundry/model-inference/how-to/configure-entra-id) for your Foundry resource.
2. Obtain an access token from Entra ID.
3. Use the token in the `Authorization: Bearer {TOKEN}` header.

The following example authenticates with an Entra ID token. Replace any `{resource}` or `example-resource` with your resource name. If you chose a custom deployment name, use it in place of the model ID.

<CodeGroup>
  ```bash cURL
  # Make a request with a Microsoft Entra ID token. Replace {resource} with your resource name
  curl https://{resource}.services.ai.azure.com/anthropic/v1/messages \
    -H "content-type: application/json" \
    -H "Authorization: Bearer $(az account get-access-token --resource https://ai.azure.com --query accessToken -o tsv)" \
    -H "anthropic-version: 2026-10-21" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 1024,
      "messages": [
        {"role": "user", "content": "Hello!"}
      ]
    }'
  ```

  ```bash CLI
  # Make a request with a Microsoft Entra ID token. Replace {resource} with your resource name
  # env -u unsets ANTHROPIC_API_KEY, which the CLI would send instead of the token
  env -u ANTHROPIC_API_KEY \
    ANTHROPIC_AUTH_TOKEN="$(az account get-access-token --resource https://ai.azure.com --query accessToken -o tsv)" \
    ant messages create \
      --base-url https://{resource}.services.ai.azure.com/anthropic \
      --model claude-opus-5-6 \
      --max-tokens 1024 \
      --message '{role: user, content: "Hello!"}'
  ```

  ```python Python
  from anthropic import AnthropicFoundry
  from azure.identity import DefaultAzureCredential, get_bearer_token_provider

  # Get Microsoft Entra ID token using token provider pattern
  token_provider = get_bearer_token_provider(
      DefaultAzureCredential(), "https://ai.azure.com/.default"
  )

  # Create client with Entra ID authentication
  client = AnthropicFoundry(
      resource="example-resource",  # your resource name
      azure_ad_token_provider=token_provider,  # Use token provider for Entra ID auth
  )

  # Make request
  message = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[{"role": "user", "content": "Hello!"}],
  )
  print(message.content)
  ```

  ```typescript TypeScript
  import AnthropicFoundry from "@anthropic-ai/foundry-sdk";
  import { DefaultAzureCredential, getBearerTokenProvider } from "@azure/identity";

  // Get Entra ID token using token provider pattern
  const credential = new DefaultAzureCredential();
  const tokenProvider = getBearerTokenProvider(credential, "https://ai.azure.com/.default");

  // Create client with Entra ID authentication
  const client = new AnthropicFoundry({
    resource: "example-resource", // your resource name
    azureADTokenProvider: tokenProvider // Use token provider for Entra ID auth
  });

  // Make request
  const message = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello!" }]
  });
  console.log(message.content);
  ```

  ```csharp C#
  using Anthropic.Foundry;
  using Anthropic.Models.Messages;
  using Azure.Identity;

  var client = new AnthropicFoundryClient(
      new AnthropicFoundryIdentityTokenCredentials(
          new DefaultAzureCredential(),
          "example-resource"
      )
  );

  var response = await client.Messages.Create(new MessageCreateParams
  {
      Model = "claude-opus-5-6",
      MaxTokens = 1024,
      Messages = [new UserMessageParam { Content = "Hello!" }],
  });

  Console.WriteLine(
      string.Join("", response.Content
          .Select(block => block.Value)
          .OfType<TextBlock>()
          .Select(textBlock => textBlock.Text)));
  ```

  ```go Go
  package main

  import (
  	"context"
  	"fmt"

  	"github.com/Azure/azure-sdk-for-go/sdk/azcore/policy"
  	"github.com/Azure/azure-sdk-for-go/sdk/azidentity"
  	"github.com/anthropics/anthropic-sdk-go/v2"
  	"github.com/anthropics/anthropic-sdk-go/v2/foundry"
  )

  func main() {
  	credential, err := azidentity.NewDefaultAzureCredential(nil)
  	if err != nil {
  		panic(err)
  	}

  	tokenProvider := func(ctx context.Context) (string, error) {
  		token, err := credential.GetToken(ctx, policy.TokenRequestOptions{
  			Scopes: []string{foundry.EntraIDScope},
  		})
  		return token.Token, err
  	}

  	client, err := foundry.NewClient(foundry.ClientConfig{
  		Resource:             "example-resource", // your resource name
  		AzureADTokenProvider: tokenProvider,
  	})
  	if err != nil {
  		panic(err)
  	}

  	message, err := client.Messages.New(context.Background(), anthropic.MessageNewParams{
  		Model:     "claude-opus-5-6",
  		MaxTokens: 1024,
  		Messages: []anthropic.MessageParam{
  			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello!")),
  		},
  	})
  	if err != nil {
  		panic(err)
  	}
  	fmt.Println(message.Content)
  }
  ```

  ```java Java
  import com.anthropic.client.AnthropicClient;
  import com.anthropic.client.okhttp.AnthropicOkHttpClient;
  import com.anthropic.foundry.backends.FoundryBackend;
  import com.anthropic.models.messages.MessageCreateParams;
  import com.azure.identity.AuthenticationUtil;
  import com.azure.identity.DefaultAzureCredentialBuilder;
  import java.util.function.Supplier;

  void main() {
      Supplier<String> bearerTokenSupplier = AuthenticationUtil.getBearerTokenSupplier(
          new DefaultAzureCredentialBuilder().build(),
          "https://ai.azure.com/.default"
      );

      AnthropicClient client = AnthropicOkHttpClient.builder()
          .backend(FoundryBackend.builder()
              .bearerTokenSupplier(bearerTokenSupplier)
              .resource("example-resource")
              .build())
          .build();

      MessageCreateParams params = MessageCreateParams.builder()
          .model("claude-opus-5-6")
          .maxTokens(1024)
          .addUserMessage("Hello!")
          .build();

      client.messages().create(params).content().stream()
          .flatMap(block -> block.text().stream())
          .forEach(textBlock -> IO.println(textBlock.text()));
  }
  ```

  ```php PHP
  use Anthropic\Foundry;

  // Obtain an Entra ID access token, for example using the Azure CLI:
  //   az account get-access-token --resource https://ai.azure.com \
  //     --query accessToken -o tsv
  $token = getenv('AZURE_ACCESS_TOKEN');

  $client = Foundry\Client::withCredentials(
      authToken: $token,
      baseUrl: 'https://example-resource.services.ai.azure.com/anthropic',
  );

  $message = $client->messages->create(
      maxTokens: 1024,
      messages: [
          ['role' => 'user', 'content' => 'Hello!']
      ],
      model: 'claude-opus-5-6',
  );
  echo array_find($message->content, fn ($block) => $block->type === 'text')->text;
  ```

  ```ruby Ruby
  require "anthropic"

  # Get a Microsoft Entra ID token from the Azure CLI. The client calls this
  # lambda for every request and retry, so in production, cache the token
  # until it is close to expiry.
  token_provider = lambda do
    `az account get-access-token --resource https://ai.azure.com --query accessToken -o tsv`
  end

  client = Anthropic::FoundryClient.new(
    resource: "example-resource", # your resource name
    azure_ad_token_provider: token_provider
  )

  message = client.messages.create(
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [{role: "user", content: "Hello!"}]
  )

  message.content.grep(Anthropic::Models::TextBlock).each { |block| puts block.text }
  ```

  ```rust Rust
  #[tokio::main]
  async fn main() -> anyhow::Result<()> {
      use anthropic::{
          platforms::foundry::{self, Auth, ENTRA_ID_SCOPE},
          types::messages::{MessageCreateParams, MessageParam},
      };
      use azure_core::credentials::TokenCredential;
      use azure_identity::DeveloperToolsCredential;

      // Get a Microsoft Entra ID token from the Azure CLI. The client calls this
      // provider for every request and retry, so in production, use a credential
      // that caches tokens, such as ManagedIdentityCredential.
      let credential = DeveloperToolsCredential::new(None)?;
      let token_provider = Auth::token_provider(|| async move {
          let result = credential.get_token(&[ENTRA_ID_SCOPE], None).await;
          result.map(|access| access.token.secret().to_owned())
      });

      let client = foundry::Client::builder()
          .resource("example-resource") // your resource name
          .auth(token_provider)
          .build()?;

      let question = MessageParam::user("Hello!");
      let params = MessageCreateParams::new("claude-opus-5-6", [question], 1024);
      let message = client.messages().create(params).await?;
      println!("{}", message.text());
      Ok(())
  }
  ```
</CodeGroup>

## Correlation request IDs

Foundry includes request identifiers in HTTP response headers for debugging and tracing. When contacting support, provide both the `request-id` and `apim-request-id` (Azure API Management) values to help teams quickly locate and investigate your request across both Anthropic and Azure systems.

## Feature support

Claude in Microsoft Foundry supports most Claude features. [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview) lists Claude’s features, and the **Availability** section of a feature’s page shows whether Foundry supports it and with which hosting option.

### Context window

On Microsoft Foundry, all [available models](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#api-model-ids-and-deployments) have a [1M-token context window](https://platform.claude.com/docs/en/build-with-claude/context-windows) except the models in the following list. These models have a 200k-token context window:

* Claude Opus 4.5 (deprecated)
* Claude Haiku 4.5

### Claude features not supported for Claude in Microsoft Foundry

* Admin API
* Advisor tool
* Claude Managed Agents
* Compliance API
* Models API
* Message Batches API
* Server-side fallback (the [`fallbacks` parameter](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback); use the [client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) pattern instead)
* [Signing in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude) (create your app in an organization on the first-party Claude API instead)
* User profile endpoints (`/v1/user_profiles`; [create profiles on the Claude API](https://platform.claude.com/docs/en/manage-claude/user-profiles#before-you-begin) instead)

### Additional features not supported when hosted on Azure

The following features are available for deployments hosted on Anthropic but are not supported for deployments hosted on Azure:

* [Code execution](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool)
* [Web search](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool) and [web fetch](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-fetch-tool) tool versions later than `web_search_20250305` and `web_fetch_20250910`. Deployments hosted on Azure support only these basic versions, so dynamic filtering, response inclusion, and cache bypass are not available.
* [Agent Skills](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)
* [Programmatic tool calling](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling)
* [Files API](https://platform.claude.com/docs/en/build-with-claude/files)

Requests that use these features against a deployment hosted on Azure return a `400 Bad Request` error by design. Claude Code detects deployments hosted on Azure and automatically adapts its feature set.

Deployments hosted on Azure also replace [images from MCP tools](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector#mcp-tool-images) with text, without an error.

## Legacy zero data retention and HIPAA readiness

You can request two data handling arrangements under either [hosting option](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options):

* **[Legacy zero data retention (Legacy ZDR)](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling#legacy-zero-data-retention):** Available to eligible customers, on request and subject to Anthropic’s approval.
* **[HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling#hipaa-readiness):** Use this arrangement if your organization handles protected health information (PHI). Claude in Microsoft Foundry is an eligible service if you meet the requirements.

For the requirements and whom to ask, see [Data handling on Claude in Microsoft Foundry](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling).

### Models that require data retention

[Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), including Claude Opus 5.6, require 30-day data retention unless you qualify to use them with zero data retention. If you need zero data retention, ask your account team whether you qualify.

To use these models from an Azure subscription that has Legacy ZDR, see [Legacy zero data retention on Foundry](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling#legacy-zero-data-retention).

## API responses

API responses from Claude in Microsoft Foundry follow the standard [Claude API response format](https://platform.claude.com/docs/en/api/messages/create), including the `usage` object.

For details on response headers specific to Foundry, see [Correlation request IDs](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#correlation-request-ids).

## API model IDs and deployments

Lifecycle terms (Deprecated, Retired) are defined in [Model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations). Microsoft Foundry follows the Claude API lifecycle schedule.

The following Claude models are available through Foundry:

| Model | Default deployment name | Hosted on Azure | Hosted on Anthropic |
| :---- | :---- | :---: | :---: |
| Claude Fable 5.2 | `claude-fable-5-2` |  | ✓ |
| Claude Mythos 5.2 ([limited availability](https://support.claude.com/articles/14604842)) | `claude-mythos-5-2` |  | ✓ |
| Claude Fable 5.1 | `claude-fable-5-1` |  | ✓ |
| Claude Mythos 5.1 ([limited availability](https://support.claude.com/articles/14604842)) | `claude-mythos-5-1` |  | ✓ |
| Claude Fable 5 | `claude-fable-5` |  | ✓ |
| Claude Mythos 5 ([limited availability](https://support.claude.com/articles/14604842)) | `claude-mythos-5` |  | ✓ |
| Claude Opus 5.6 | `claude-opus-5-6` |  | ✓ |
| Claude Opus 5.5 | `claude-opus-5-5` | ✓ | ✓ |
| Claude Opus 5 | `claude-opus-5` | ✓ | ✓ |
| Claude Opus 4.8 | `claude-opus-4-8` | ✓ | ✓ |
| Claude Opus 4.7 | `claude-opus-4-7` |  | ✓ |
| Claude Opus 4.6 | `claude-opus-4-6` |  | ✓ |
| Claude Opus 4.5 ([deprecated](https://platform.claude.com/docs/en/about-claude/model-deprecations)) | `claude-opus-4-5` |  | ✓ |
| Claude Sonnet 5.6 | `claude-sonnet-5-6` | ✓ | ✓ |
| Claude Sonnet 5.5 | `claude-sonnet-5-5` | ✓ | ✓ |
| Claude Sonnet 5 | `claude-sonnet-5` | ✓ | ✓ |
| Claude Sonnet 4.6 | `claude-sonnet-4-6` |  | ✓ |
| Claude Haiku 5.5 | `claude-haiku-5-5` | ✓ | ✓ |
| Claude Haiku 4.5 | `claude-haiku-4-5` | ✓ | ✓ |

By default, deployment names match the model IDs shown in the preceding table. However, you can create custom deployments with different names in the Foundry portal to manage different configurations, versions, or rate limits. Use the deployment name (not necessarily the model ID) in your API requests.

<Info>
  [Claude Mythos Preview](https://anthropic.com/glasswing) is a research preview available to invited customers on Microsoft Foundry.
</Info>

Let Claude Code migrate your code to a newer model

```text
/claude-api migrate this project to the latest Claude Opus model
```

## Billing

Claude in Microsoft Foundry bills through the [Azure Marketplace](https://azuremarketplace.microsoft.com/). Usage is denominated in Claude Consumption Units (CCUs), metered hourly, and invoiced monthly in arrears on your Azure bill. CCUs are not prepaid credits. There is no CCU balance or commitment.

For the CCU price, conversion mechanics, and per-model token rates, see [Claude in Microsoft Foundry pricing](https://platform.claude.com/docs/en/about-claude/pricing#claude-in-microsoft-foundry-pricing).

## Migrating between hosting options

To move an existing deployment from one hosting option to the other:

1. Create a new deployment of the model’s other hosting version (Hosted on Azure or Hosted on Anthropic). This can be in the same Foundry resource, or a new one.
2. Update your application to pass the new deployment name in the `model` parameter.
3. Delete the old deployment once traffic has moved.

If the new deployment is in the same Foundry resource, your endpoint URL and authentication are unchanged. If you created a new resource, update your application’s endpoint and credentials to point to it.

## Monitoring and logging

Azure provides monitoring and logging for your Claude usage through standard Azure patterns:

* **Azure Monitor:** Track API usage, latency, and error rates
* **Azure Log Analytics:** Query and analyze request/response logs
* **Cost Management:** Monitor and forecast costs associated with Claude usage

Anthropic recommends logging your activity on at least a 30-day rolling basis to understand usage patterns and investigate any potential issues.

<Note>
  Azure’s logging services are configured within your Azure subscription. Enabling logging does not provide Microsoft or Anthropic access to your content beyond what’s necessary for billing and service operation.
</Note>

## Troubleshooting

### Authentication errors

**Error:** `401 Unauthorized` or `Invalid API key`

* **Solution:** Verify your API key is correct. You can find it in the Foundry portal on your deployment’s **Details** tab (under **Build** > **Models**).
* **Solution:** If using Microsoft Entra ID, ensure your access token is valid and hasn’t expired. Tokens typically expire after 1 hour.

**Error:** `403 Forbidden`

**Cause:** Your Azure account might lack the necessary permissions.

* **Solution:** Ensure you have the appropriate Azure RBAC role assigned (for example, **Foundry User** or **Cognitive Services User**).

### Rate limiting

**Error:** `429 Too Many Requests`

* **Solution:** You’ve exceeded your rate limit. Implement exponential backoff and retry logic in your application.
* **Solution:** Consider requesting rate limit increases through the Azure portal or Azure support.

#### Rate limit headers

Foundry does not include Anthropic’s standard rate limit headers (`anthropic-ratelimit-tokens-limit`, `anthropic-ratelimit-tokens-remaining`, `anthropic-ratelimit-tokens-reset`, `anthropic-ratelimit-input-tokens-limit`, `anthropic-ratelimit-input-tokens-remaining`, `anthropic-ratelimit-input-tokens-reset`, `anthropic-ratelimit-output-tokens-limit`, `anthropic-ratelimit-output-tokens-remaining`, and `anthropic-ratelimit-output-tokens-reset`) in responses. Manage rate limiting through Azure’s monitoring tools instead.

### Model and deployment errors

**Error:** `Model not found` or `Deployment not found`

* **Solution:** Check that you’ve [deployed the model](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#creating-foundry-deployments) and that `model` (csharp, go: `Model`) is your deployment name. The default name is the model ID (for example, `claude-opus-5-6`).
* **Solution:** Check that the model or deployment is available in your Azure region.

**Error:** `Invalid model parameter`

* **Solution:** Set `model` (csharp, go: `Model`) to your deployment name. In the Foundry portal, check that the deployment exists and is configured correctly.

## Next steps

<CardGroup cols={2}>
  <Card title="Features overview" icon="stack" href="https://platform.claude.com/docs/en/build-with-claude/overview">
    Explore Claude’s advanced features and capabilities.
  </Card>

  <Card title="Pricing" icon="chart" href="https://platform.claude.com/docs/en/about-claude/pricing#claude-in-microsoft-foundry-pricing">
    Learn about Anthropic’s pricing structure for models and features.
  </Card>

  <Card title="Model deprecations" icon="arrow-clockwise" href="https://platform.claude.com/docs/en/about-claude/model-deprecations">
    As safer and more capable models launch, Anthropic regularly retires older ones. See all API deprecations, along with recommended replacements.
  </Card>
</CardGroup>

## Additional resources

<CardGroup cols={2}>
  <Card title="Foundry model catalog" icon="grid" href="https://ai.azure.com/catalog/publishers/anthropic">
    Browse Anthropic models in the Foundry catalog.
  </Card>

  <Card title="Microsoft Foundry pricing" icon="calculator" href="https://azure.microsoft.com/en-us/pricing/details/ai-foundry/#pricing">
    View Microsoft’s pricing details for Microsoft Foundry.
  </Card>

  <Card title="Model pricing" icon="table" href="https://platform.claude.com/docs/en/about-claude/pricing#model-pricing">
    View Anthropic’s per-model pricing details.
  </Card>

  <Card title="Azure portal" icon="cloud" href="https://portal.azure.com/">
    Manage your Azure resources.
  </Card>
</CardGroup>
