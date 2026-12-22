---
title: Claude on Amazon Bedrock (bedrock-runtime)
url: https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy
description: Use Claude models on Amazon Bedrock's bedrock-runtime endpoint, through the InvokeModel and Converse APIs.
---

This page covers Amazon Bedrock’s `bedrock-runtime` endpoint: the `InvokeModel` and `Converse` APIs, with AWS event-stream encoding. For models available on the `bedrock-mantle` endpoint, see [Claude in Amazon Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock), which uses the Messages API at `/anthropic/v1/messages` with SSE streaming. For an Anthropic-operated alternative with AWS Marketplace billing and typically same-day feature access, see [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws). Existing Bedrock users can follow the [migration guide](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#migrating-from-amazon-bedrock).

<Warning>
  The latest version of the SDK sends API version `2026-10-21` by default, including through Amazon Bedrock. The models numbered 4.6 or lower in the model table on this page don’t support `2026-10-21` on Bedrock, and requests to them that send it can return a 400 error. If you call them through the SDK, keep the SDK on the version you use today, and pin that version where you install it so a later install doesn’t upgrade it. If you call `InvokeModel` through an AWS SDK such as Boto3, you set `anthropic_version` in the request body yourself. The Anthropic SDK’s new default doesn’t apply to those requests.

  To install an SDK for these models, use the commands in [Install an SDK for accessing Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#install-an-sdk-for-accessing-bedrock), which install the last major version before API version `2026-10-21`.
</Warning>

Calling Claude through Bedrock slightly differs from how you would call Claude on the Claude API directly. This guide walks you through completing an API call to Claude on Bedrock using one of Anthropic’s [client SDKs](https://platform.claude.com/docs/en/cli-sdks-libraries/overview).

Note that this guide assumes you have already signed up for an [AWS account](https://portal.aws.amazon.com/billing/signup) and configured programmatic access.

## Install and configure the AWS CLI

1. [Install a version of the AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-welcome.html) at or newer than version `2.13.23`.
2. Configure your AWS credentials using the AWS configure command (see [Configure the AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-configure.html)) or find your credentials by navigating to **Command line or programmatic access** within your AWS dashboard and following the directions in the modal window.
3. Verify that your credentials are working:

```bash AWS CLI
aws sts get-caller-identity
```

## Install an SDK for accessing Bedrock

Anthropic’s [client SDKs](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) support Bedrock. You can also use an AWS SDK such as `boto3` directly.

<Tabs>
  <Tab title="Python">
    ```bash
    pip install -U "anthropic[bedrock]<2"
    ```
  </Tab>

  <Tab title="TypeScript">
    ```bash
    npm install @anthropic-ai/bedrock-sdk@0
    ```

    The example in [List available models](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#list-available-models) also needs AWS’s Bedrock client. Install it with `npm install @aws-sdk/client-bedrock`.
  </Tab>

  <Tab title="C#">
    ```bash
    dotnet add package Anthropic.Bedrock --version 0.14.1
    ```

    If your project also references the `Anthropic` package, keep it below version 13.

    Set the `AWS_REGION` environment variable, because this version can’t use the region from your AWS configuration file.

    The example in [List available models](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#list-available-models) also needs AWS’s Bedrock client. Install it with `dotnet add package AWSSDK.Bedrock`.
  </Tab>

  <Tab title="Go">
    ```bash
    go get github.com/anthropics/anthropic-sdk-go/bedrock
    ```

    The example in [List available models](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#list-available-models) also needs AWS’s Bedrock client. Install it with `go get github.com/aws/aws-sdk-go-v2/service/bedrock`.
  </Tab>

  <Tab title="Java">
    <CodeGroup exclude="shell, python, typescript, csharp, go, php, ruby">
      ```groovy Gradle
      implementation("com.anthropic:anthropic-java:2.+")
      implementation("com.anthropic:anthropic-java-bedrock:2.+")
      ```

      ```xml Maven
      <dependency>
          <groupId>com.anthropic</groupId>
          <artifactId>anthropic-java</artifactId>
          <version>[2.0.0,3.0.0)</version>
      </dependency>
      <dependency>
          <groupId>com.anthropic</groupId>
          <artifactId>anthropic-java-bedrock</artifactId>
          <version>[2.0.0,3.0.0)</version>
      </dependency>
      ```

      ```java Java
      import com.anthropic.client.AnthropicClient;
      import com.anthropic.client.okhttp.AnthropicOkHttpClient;
      import com.anthropic.bedrock.backends.BedrockBackend;
      import com.anthropic.models.messages.MessageCreateParams;
      import com.anthropic.models.messages.Message;

      void main() {
          AnthropicClient client = AnthropicOkHttpClient.builder()
              .backend(BedrockBackend.fromEnv())
              .build();

          MessageCreateParams params = MessageCreateParams.builder()
              .model("global.anthropic.claude-opus-4-6-v1")
              .maxTokens(1024L)
              .addUserMessage("What is the capital of France?")
              .build();

          Message response = client.messages().create(params);
          response.content().stream()
              .flatMap(block -> block.text().stream())
              .forEach(textBlock -> IO.println(textBlock.text()));
      }
      ```
    </CodeGroup>

    The example in [List available models](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#list-available-models) also needs AWS’s Bedrock client. Add `software.amazon.awssdk:bedrock` to your build.
  </Tab>

  <Tab title="PHP">
    ```bash
    composer require "anthropic-ai/sdk:<1.0" aws/aws-sdk-php
    ```
  </Tab>

  <Tab title="Ruby">
    ```bash
    # Gemfile
    gem "anthropic", "~> 1.0"
    gem "aws-sdk-bedrockruntime"
    ```

    The example in [List available models](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#list-available-models) also needs AWS’s Bedrock client. Add `gem "aws-sdk-bedrock"` to your `Gemfile`.
  </Tab>

  <Tab title="Rust">
    ```bash
    cargo add anthropic --features bedrock
    cargo add tokio --features macros,rt-multi-thread
    ```

    The Rust SDK has no version from before API version `2026-10-21`. To call models numbered 4.6 or lower, set the client’s `anthropic-version` header to `bedrock-2023-05-31`.
  </Tab>

  <Tab title="Boto3 (Python)">
    ```bash
    pip install "boto3>=1.28.59"
    ```
  </Tab>
</Tabs>

## Accessing Bedrock

### Subscribe to Anthropic models

Go to the [AWS Console > Bedrock > Model Access](https://console.aws.amazon.com/bedrock/home?region=us-west-2#/modelaccess) and request access to Anthropic models. Note that Anthropic model availability varies by region. See the [AWS documentation on model availability by region](https://docs.aws.amazon.com/bedrock/latest/userguide/models-regions.html) for the latest information.

### Data retention

[Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), including Claude Opus 5.6, require 30-day data retention unless you qualify to use them with zero data retention. If you need zero data retention, ask your account team whether you qualify.

Unless Anthropic or AWS has confirmed that your account can use Claude Opus 5.6 with zero data retention, it runs only in a [data retention mode](https://docs.aws.amazon.com/bedrock/latest/userguide/data-retention.html) that retains prompts and responses, such as `aws_review`:

* If your account already has data retention turned on, for example to use Claude Fable, prompts and responses for Claude Opus 5.6 are retained too. That setting applies across your AWS account in each region where you set it. A project can also have its own setting.
* If it’s turned off and your account isn’t confirmed for zero data retention, Amazon Bedrock rejects requests to this model. To turn on 30-day retention, open the model’s card from AWS’s [Anthropic model cards](https://docs.aws.amazon.com/bedrock/latest/userguide/model-cards-anthropic.html) and follow its instructions.

If you’re eligible for [Enterprise Frontier Safeguards on Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-amazon-bedrock), your own use of this model can qualify for zero data retention. That doesn’t require an Amazon S3 bucket. Before you rely on it, confirm with AWS that zero data retention is on for your account. If you already have a bucket connected, ask AWS whether it receives this model’s data. The [Cyber Verification Program has its own requirements](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/cyber-verification-program#amazon-bedrock).

If you need zero data retention, stay on Claude Opus 5.5 until your AWS or Anthropic account team confirms your account.

In AWS GovCloud (US), Claude Opus 5.6 is available only with zero data retention, to customers who are eligible for [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview). You don’t set up Enterprise Frontier Safeguards to get this access. Ask your AWS account team whether your account can use the model there.

### API model IDs

To call a model, pass its inference profile ID: a prefix, a period, and the base model ID. For example, global.anthropic.claude-opus-5-6 calls Claude Opus 5.6. The prefix sets where AWS routes the request through [cross-region inference](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html) (CRIS). To learn how the prefixes affect routing and pricing, see [Global versus regional endpoints](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#global-vs-regional-endpoints).

In place of the inference profile ID, you can pass its full ARN: `arn:aws:bedrock:{region}:{account-id}:inference-profile/{inference-profile-id}`.

The following table gives each model’s base ID and the prefixes it takes:

| Model | Base Bedrock model ID | `global` | `us` | `eu` | `jp` | `au` |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| Claude Fable 5.2 | `anthropic.claude-fable-5-2` | Yes | Yes | No | No | No |
| Claude Mythos 5.2 ([limited availability](https://support.claude.com/articles/14604842)) | `anthropic.claude-mythos-5-2` | Yes | Yes | No | No | No |
| Claude Fable 5.1 | `anthropic.claude-fable-5-1` | Yes | Yes | No | No | No |
| Claude Mythos 5.1 ([limited availability](https://support.claude.com/articles/14604842)) | `anthropic.claude-mythos-5-1` | Yes | Yes | No | No | No |
| Claude Fable 5 | `anthropic.claude-fable-5` | Yes | Yes | No | No | No |
| Claude Opus 5.6 | `anthropic.claude-opus-5-6` | Yes | Yes | No | No | No |
| Claude Opus 5.5 | `anthropic.claude-opus-5-5` | Yes | Yes | Yes | Yes | Yes |
| Claude Opus 5 | `anthropic.claude-opus-5` | Yes | Yes | Yes | No | Yes |
| Claude Opus 4.8 | `anthropic.claude-opus-4-8` | Yes | Yes | Yes | Yes | Yes |
| Claude Opus 4.7 | `anthropic.claude-opus-4-7` | Yes | Yes | Yes | Yes | Yes |
| Claude Opus 4.6 | `anthropic.claude-opus-4-6-v1` | Yes | Yes | Yes | No | Yes |
| Claude Opus 4.5 ([deprecated](https://platform.claude.com/docs/en/about-claude/model-deprecations)) | `anthropic.claude-opus-4-5-20251101-v1:0` | Yes | Yes | Yes | No | No |
| Claude Opus 4.1 ([deprecated](https://platform.claude.com/docs/en/about-claude/model-deprecations)) | `anthropic.claude-opus-4-1-20250805-v1:0` | No | Yes | No | No | No |
| Claude Sonnet 5.6 | `anthropic.claude-sonnet-5-6` | Yes | Yes | No | No | No |
| Claude Sonnet 5.5 | `anthropic.claude-sonnet-5-5` | Yes | Yes | Yes | Yes | Yes |
| Claude Sonnet 5 | `anthropic.claude-sonnet-5` | Yes | Yes | Yes | No | Yes |
| Claude Sonnet 4.6 | `anthropic.claude-sonnet-4-6` | Yes | Yes | Yes | Yes | Yes |
| Claude Sonnet 4.5 ([deprecated](https://platform.claude.com/docs/en/about-claude/model-deprecations)) | `anthropic.claude-sonnet-4-5-20250929-v1:0` | Yes | Yes | Yes | Yes | Yes |
| Claude Haiku 5.5 | `anthropic.claude-haiku-5-5` | Yes | Yes | Yes | Yes | Yes |
| Claude Haiku 4.5 | `anthropic.claude-haiku-4-5-20251001-v1:0` | Yes | Yes | Yes | Yes | Yes |

In most AWS regions, a request that passes the base model ID with no prefix fails with an HTTP 400 error such as this one:

```text wrap
Invocation of model ID anthropic.claude-opus-5 with on-demand throughput isn’t supported. Retry your request with the ID or ARN of an inference profile that contains this model.
```

AWS adds prefixes over a model’s life, so the table can differ from AWS’s [Anthropic model cards](https://docs.aws.amazon.com/bedrock/latest/userguide/model-cards-anthropic.html). The cards list inference profile IDs and the regions where each one works. A card can also show regions where the base model ID works on its own.

The Claude Mythos models in the table are available only to organizations verified through Anthropic’s verification programs, such as the [Cyber Verification Program](https://support.claude.com/en/articles/14604842).

[Model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations) defines the lifecycle terms (Deprecated, Retired). On partner-operated platforms, the partner sets lifecycle dates, which can differ from the Claude API schedule. For the current retirement date of any model on Amazon Bedrock, see [Amazon Bedrock’s model lifecycle page](https://docs.aws.amazon.com/bedrock/latest/userguide/model-lifecycle.html).

### List available models

To print the inference profile IDs that you can call from a region, run `aws bedrock list-inference-profiles --region us-west-2`. Replace `us-west-2` with your region.

The following examples print the base model IDs of all the Claude models available through Bedrock:

<CodeGroup exclude="shell">
  ```bash AWS CLI
  aws bedrock list-foundation-models --region=us-west-2 --by-provider anthropic --query "modelSummaries[*].modelId"
  ```

  ```python Boto3 (Python)
  import boto3

  bedrock = boto3.client(service_name="bedrock")
  response = bedrock.list_foundation_models(byProvider="anthropic")

  for summary in response["modelSummaries"]:
      print(summary["modelId"])
  ```

  ```typescript TypeScript
  import { BedrockClient, ListFoundationModelsCommand } from "@aws-sdk/client-bedrock";

  const client = new BedrockClient({ region: "us-west-2" });

  const command = new ListFoundationModelsCommand({ byProvider: "anthropic" });
  const response = await client.send(command);

  if (response.modelSummaries) {
    for (const summary of response.modelSummaries) {
      console.log(summary.modelId);
    }
  }
  ```

  ```csharp C#
  using Amazon;
  using Amazon.Bedrock;
  using Amazon.Bedrock.Model;

  var client = new AmazonBedrockClient(RegionEndpoint.USWest2);

  var request = new ListFoundationModelsRequest
  {
      ByProvider = "anthropic"
  };

  var response = await client.ListFoundationModelsAsync(request);

  foreach (var summary in response.ModelSummaries)
  {
      Console.WriteLine(summary.ModelId);
  }
  ```

  ```go Go
  import (
  	"context"
  	"fmt"
  	"log"

  	"github.com/aws/aws-sdk-go-v2/config"
  	"github.com/aws/aws-sdk-go-v2/service/bedrock"
  )
  // ...
  	cfg, err := config.LoadDefaultConfig(context.TODO(), config.WithRegion("us-west-2"))
  	if err != nil {
  		log.Fatal(err)
  	}

  	client := bedrock.NewFromConfig(cfg)

  	byProvider := "anthropic"
  	response, err := client.ListFoundationModels(context.TODO(), &bedrock.ListFoundationModelsInput{
  		ByProvider: &byProvider,
  	})
  	if err != nil {
  		log.Fatal(err)
  	}

  	for _, summary := range response.ModelSummaries {
  		fmt.Println(*summary.ModelId)
  	}
  ```

  ```java Java
  import software.amazon.awssdk.regions.Region;
  import software.amazon.awssdk.services.bedrock.BedrockClient;
  import software.amazon.awssdk.services.bedrock.model.ListFoundationModelsRequest;
  import software.amazon.awssdk.services.bedrock.model.ListFoundationModelsResponse;
  import software.amazon.awssdk.services.bedrock.model.FoundationModelSummary;

  void main() {
      BedrockClient client = BedrockClient.builder()
          .region(Region.US_WEST_2)
          .build();

      ListFoundationModelsRequest request = ListFoundationModelsRequest.builder()
          .byProvider("anthropic")
          .build();

      ListFoundationModelsResponse response = client.listFoundationModels(request);

      for (FoundationModelSummary summary : response.modelSummaries()) {
          IO.println(summary.modelId());
      }

      client.close();
  }
  ```

  ```php PHP
  <?php

  use Aws\Bedrock\BedrockClient;

  $client = new BedrockClient([
      'region' => 'us-west-2',
      'version' => 'latest'
  ]);

  $result = $client->listFoundationModels([
      'byProvider' => 'anthropic'
  ]);

  foreach ($result['modelSummaries'] as $summary) {
      echo $summary['modelId'] . PHP_EOL;
  }
  ```

  ```ruby Ruby
  require "aws-sdk-bedrock"

  client = Aws::Bedrock::Client.new(region: "us-west-2")

  response = client.list_foundation_models({
    by_provider: "anthropic"
  })

  response.model_summaries.each do |summary|
    puts summary.model_id
  end
  ```
</CodeGroup>

### Making requests

Before you call a [Covered Model](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), such as Claude Opus 5.6, make sure that you meet its [data retention requirement](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#data-retention).

The following examples show how to generate text from Claude on Bedrock:

<Tabs>
  <Tab title="cURL">
    cURL signs the request with the AWS credentials in environment variables. For a model ID that contains a colon, use cURL 8.9.0 or later, which signs that path correctly.

    ```bash
    # Set the variables from your AWS CLI configuration
    eval "$(aws configure export-credentials --format env)"

    curl https://bedrock-runtime.us-west-2.amazonaws.com/model/global.anthropic.claude-opus-5-6/invoke \
      --aws-sigv4 "aws:amz:us-west-2:bedrock" \
      -u "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
      -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
      -H "content-type: application/json" \
      -d '{
        "anthropic_version": "bedrock-2023-05-31",
        "max_tokens": 1024,
        "messages": [{"role": "user", "content": "Hello, world"}]
      }'
    ```
  </Tab>

  <Tab title="CLI">
    The [latest version of `ant`](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart#installation) sends this request to `bedrock-runtime` when you set `ANTHROPIC_BEDROCK_REGION` or pass `--bedrock-region`. It signs the request with credentials from the default AWS credential chain, unless `AWS_BEARER_TOKEN_BEDROCK` is set.

    These settings take precedence over the region and can send the request elsewhere, so leave them unset:

    * `ANTHROPIC_API_KEY` and `ANTHROPIC_AUTH_TOKEN`
    * An `ant` profile set with `--profile` or `ANTHROPIC_PROFILE`
    * [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation) variables
    * Settings for other cloud platforms

    To check, run `ant auth status` with the same region setting, and confirm that the `Bedrock` row is marked `(active)`.

    ```bash
    ANTHROPIC_BEDROCK_REGION=us-west-2 ant messages create \
      --model global.anthropic.claude-opus-5-6 \
      --max-tokens 1024 \
      --message '{role: user, content: "Hello, world"}'
    ```

    By default, the CLI sends [API version `2026-10-21`](https://platform.claude.com/docs/en/api/versioning), which the models numbered 4.6 or lower in the [model table](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#api-model-ids) don’t support on Amazon Bedrock. To call them, set `anthropic_version` to `bedrock-2023-05-31` in a [request body on stdin](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/using#stdin), as in [Send a beta through InvokeModel](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#send-a-beta-through-invoke-model).
  </Tab>

  <Tab title="Python">
    ```python
    from anthropic import AnthropicBedrock

    client = AnthropicBedrock(
        # Authenticate by either providing the following keys or using the default AWS credential providers, such as
        # using ~/.aws/credentials or the "AWS_SECRET_ACCESS_KEY" and "AWS_ACCESS_KEY_ID" environment variables.
        aws_access_key="<access key>",
        aws_secret_key="<secret key>",
        # Temporary credentials can be used with aws_session_token.
        # Read more at https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp.html.
        aws_session_token="<session_token>",
        # aws_region changes the AWS region to which the request is made. If it is not provided, the SDK reads
        # AWS_REGION / AWS_DEFAULT_REGION, then the region configured for your boto3 session or AWS profile
        # (including ~/.aws/config), and raises ValueError if no region can be resolved.
        aws_region="us-west-2",
    )

    message = client.messages.create(
        model="global.anthropic.claude-opus-4-6-v1",
        max_tokens=256,
        messages=[{"role": "user", "content": "Hello, world"}],
    )
    print(message.content)
    ```
  </Tab>

  <Tab title="TypeScript">
    ```typescript
    import AnthropicBedrock from "@anthropic-ai/bedrock-sdk";

    const client = new AnthropicBedrock({
      // Authenticate by either providing the following keys or using
      // the default AWS credential providers, such as
      // ~/.aws/credentials or the "AWS_SECRET_ACCESS_KEY" and
      // "AWS_ACCESS_KEY_ID" environment variables.
      awsAccessKey: "<access key>",
      awsSecretKey: "<secret key>",

      // Temporary credentials can be used with awsSessionToken.
      // Read more at https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp.html.
      awsSessionToken: "<session_token>",

      // awsRegion changes the AWS region to which the request
      // is made. By default, the SDK reads AWS_REGION, and if
      // that's not present, defaults to us-east-1. Note that
      // the SDK does not read ~/.aws/config for the region.
      awsRegion: "us-west-2"
    });

    const message = await client.messages.create({
      model: "global.anthropic.claude-opus-4-6-v1",
      max_tokens: 256,
      messages: [{ role: "user", content: "Hello, world" }]
    });
    console.log(message);
    ```
  </Tab>

  <Tab title="C#">
    ```csharp
    using Anthropic.Bedrock;
    using Anthropic.Models.Messages;

    AnthropicBedrockClient client = new(
        await AnthropicBedrockCredentialsHelper.FromEnv()
        ?? throw new InvalidOperationException("AWS credentials not configured.")
    );

    var response = await client.Messages.Create(new MessageCreateParams
    {
        Model = "global.anthropic.claude-opus-4-6-v1",
        MaxTokens = 256,
        Messages = [new() { Role = Role.User, Content = "Hello, world" }],
    });

    Console.WriteLine(
        string.Join("", response.Content
            .Select(block => block.Value)
            .OfType<TextBlock>()
            .Select(textBlock => textBlock.Text)));
    ```
  </Tab>

  <Tab title="Go">
    ```go
    import (
    	"context"
    	"fmt"

    	"github.com/anthropics/anthropic-sdk-go"
    	"github.com/anthropics/anthropic-sdk-go/bedrock"
    )
    // ...
    	// Uses default AWS credential provider chain
    	client := anthropic.NewClient(
    		bedrock.WithLoadDefaultConfig(context.Background()),
    	)

    	message, err := client.Messages.New(context.Background(), anthropic.MessageNewParams{
    		Model:     "global.anthropic.claude-opus-4-6-v1",
    		MaxTokens: 256,
    		Messages: []anthropic.MessageParam{
    			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello, world")),
    		},
    	})
    	if err != nil {
    		panic(err)
    	}
    	fmt.Println(message.Content)
    ```
  </Tab>

  <Tab title="Java">
    ```java
    import com.anthropic.bedrock.backends.BedrockBackend;
    import com.anthropic.client.AnthropicClient;
    import com.anthropic.client.okhttp.AnthropicOkHttpClient;
    import com.anthropic.models.messages.Message;
    import com.anthropic.models.messages.MessageCreateParams;

    void main() {
        // Uses default AWS credential provider chain
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(BedrockBackend.fromEnv())
            .build();

        Message message = client
            .messages()
            .create(
                MessageCreateParams.builder()
                    .model("global.anthropic.claude-opus-4-6-v1")
                    .maxTokens(256)
                    .addUserMessage("Hello, world")
                    .build()
            );

        IO.println(message.content());
    }
    ```
  </Tab>

  <Tab title="PHP">
    ```php
    <?php

    use Anthropic\Bedrock;

    $client = Bedrock\Client::withCredentials(
        accessKeyId: getenv('AWS_ACCESS_KEY_ID'),
        secretAccessKey: getenv('AWS_SECRET_ACCESS_KEY'),
        region: 'us-west-2',
        securityToken: getenv('AWS_SESSION_TOKEN'),
    );

    $message = $client->messages->create(
        maxTokens: 256,
        messages: [
            ['role' => 'user', 'content' => 'Hello, world']
        ],
        model: 'global.anthropic.claude-opus-4-6-v1',
    );
    echo $message->content[0]->text;
    ```
  </Tab>

  <Tab title="Ruby">
    ```ruby
    require "anthropic"

    client = Anthropic::BedrockClient.new

    message = client.messages.create(
      model: "global.anthropic.claude-opus-4-6-v1",
      max_tokens: 256,
      messages: [{role: "user", content: "Hello, world"}]
    )

    puts message.content.first.text
    ```
  </Tab>

  <Tab title="Rust">
    ```rust
    use anthropic::{
        platforms::bedrock,
        types::messages::{MessageCreateParams, MessageParam},
    };

    #[tokio::main]
    async fn main() -> anthropic::Result<()> {
        // Uses the default AWS credential providers, such as ~/.aws/credentials or the
        // AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables.
        let client = bedrock::ClientBuilder::from_env()
            .region("us-west-2")
            // Required for models numbered 4.6 or lower
            .default_header("anthropic-version", "bedrock-2023-05-31")
            .build()?;

        let model = "global.anthropic.claude-opus-4-6-v1";
        let question = MessageParam::user("Hello, world");
        let params = MessageCreateParams::builder()
            .model(model)
            .max_tokens(256)
            .messages([question])
            .build();
        let message = client.messages().create(params).await?;
        println!("{}", message.text());
        Ok(())
    }
    ```
  </Tab>

  <Tab title="Boto3 (Python)">
    ```python
    import boto3
    import json

    bedrock = boto3.client(service_name="bedrock-runtime")
    body = json.dumps(
        {
            "max_tokens": 256,
            "messages": [{"role": "user", "content": "Hello, world"}],
            "anthropic_version": "bedrock-2023-05-31",
        }
    )

    response = bedrock.invoke_model(
        body=body, modelId="global.anthropic.claude-opus-5-6"
    )

    response_body = json.loads(response.get("body").read())
    print(response_body.get("content"))
    ```
  </Tab>
</Tabs>

For details, see [SDKs, CLI, and libraries](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) and the [Amazon Bedrock documentation](https://docs.aws.amazon.com/bedrock/).

### Send a beta through InvokeModel

The SDK and the `ant` CLI call the InvokeModel API on this endpoint. InvokeModel reads betas from the `anthropic_beta` array in the request body, not from a header.

If you use the SDK, install the version in [Install an SDK for accessing Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#install-an-sdk-for-accessing-bedrock).

This request sends the `compact-2026-09-04` beta to summarize a conversation with [compaction on demand on Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#compaction-on-demand-on-bedrock):

<CodeGroup>
  <CodeGroupItem>
    ```bash cURL
    curl https://bedrock-runtime.us-west-2.amazonaws.com/model/global.anthropic.claude-opus-5-6/invoke \
      --aws-sigv4 "aws:amz:us-west-2:bedrock" \
      -u "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
      -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
      -H "content-type: application/json" \
      -d '{
        "anthropic_version": "bedrock-2023-05-31",
        "anthropic_beta": ["compact-2026-09-04"],
        "max_tokens": 16000,
        "messages": [
          {"role": "user", "content": "Name the main entities for a recipe app."},
          {"role": "assistant", "content": "Recipe, Ingredient, and Step."},
          {"role": "user", "content": "Now suggest field names for Recipe."}
        ],
        "compaction": {"type": "summarize"}
      }'
    ```

    To set the credential variables, see [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#making-requests).
  </CodeGroupItem>

  <CodeGroupItem>
    ```bash CLI
    ANTHROPIC_BEDROCK_REGION=us-west-2 ant beta:messages create \
      --beta compact-2026-09-04 <<'YAML'
    anthropic_version: bedrock-2023-05-31
    model: global.anthropic.claude-opus-5-6
    max_tokens: 16000
    messages:
      - role: user
        content: Name the main entities for a recipe app.
      - role: assistant
        content: Recipe, Ingredient, and Step.
      - role: user
        content: Now suggest field names for Recipe.
    compaction:
      type: summarize
    YAML
    ```

    The CLI puts the beta in the request body. For the API version and the settings to leave unset, see [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#making-requests).
  </CodeGroupItem>

  ```python Python
  from anthropic import AnthropicBedrock

  client = AnthropicBedrock(aws_region="us-west-2")

  response = client.beta.messages.create(
      model="global.anthropic.claude-opus-4-6-v1",
      max_tokens=16000,
      # The SDK puts this in the request body
      betas=["compact-2026-09-04"],
      messages=[
          {"role": "user", "content": "Name the main entities for a recipe app."},
          {"role": "assistant", "content": "Recipe, Ingredient, and Step."},
          {"role": "user", "content": "Now suggest field names for Recipe."},
      ],
      compaction={"type": "summarize"},
  )
  print(f"Stop reason: {response.stop_reason}")
  ```

  ```typescript TypeScript
  import AnthropicBedrock from "@anthropic-ai/bedrock-sdk";

  const client = new AnthropicBedrock({ awsRegion: "us-west-2" });

  const response = await client.beta.messages.create({
    model: "global.anthropic.claude-opus-4-6-v1",
    max_tokens: 16000,
    // The SDK puts this in the request body
    betas: ["compact-2026-09-04"],
    messages: [
      { role: "user", content: "Name the main entities for a recipe app." },
      { role: "assistant", content: "Recipe, Ingredient, and Step." },
      { role: "user", content: "Now suggest field names for Recipe." }
    ],
    compaction: { type: "summarize" }
  });
  console.log(`Stop reason: ${response.stop_reason}`);
  ```

  ```csharp C#
  using Anthropic.Bedrock;
  using Anthropic.Models.Beta;
  using Anthropic.Models.Beta.Messages;

  AnthropicBedrockClient client = new(
      await AnthropicBedrockCredentialsHelper.FromEnv()
      ?? throw new InvalidOperationException("AWS credentials not configured.")
  );

  var response = await client.Beta.Messages.Create(new MessageCreateParams
  {
      Model = "global.anthropic.claude-opus-4-6-v1",
      MaxTokens = 16000,
      // The SDK puts this in the request body
      Betas = [AnthropicBeta.Compact2026_09_04],
      Messages =
      [
          new() { Role = Role.User, Content = "Name the main entities for a recipe app." },
          new() { Role = Role.Assistant, Content = "Recipe, Ingredient, and Step." },
          new() { Role = Role.User, Content = "Now suggest field names for Recipe." },
      ],
      Compaction = new BetaCompactionConfig(), // type defaults to "summarize"
  });

  Console.WriteLine($"Stop reason: {response.StopReason?.Raw()}");
  ```

  ```go Go
  import (
  	"context"
  	"fmt"
  	"log"

  	"github.com/anthropics/anthropic-sdk-go"
  	"github.com/anthropics/anthropic-sdk-go/bedrock"
  )
  // ...
  	ctx := context.Background()
  	client := anthropic.NewClient(bedrock.WithLoadDefaultConfig(ctx))

  	response, err := client.Beta.Messages.New(ctx, anthropic.BetaMessageNewParams{
  		Model:     "global.anthropic.claude-opus-4-6-v1",
  		MaxTokens: 16000,
  		// The SDK puts this in the request body
  		Betas: []anthropic.AnthropicBeta{anthropic.AnthropicBetaCompact2026_09_04},
  		Messages: []anthropic.BetaMessageParam{
  			anthropic.NewBetaUserMessage(
  				anthropic.NewBetaTextBlock("Name the main entities for a recipe app."),
  			),
  			{
  				Role: anthropic.BetaMessageParamRoleAssistant,
  				Content: []anthropic.BetaContentBlockParamUnion{
  					anthropic.NewBetaTextBlock("Recipe, Ingredient, and Step."),
  				},
  			},
  			anthropic.NewBetaUserMessage(
  				anthropic.NewBetaTextBlock("Now suggest field names for Recipe."),
  			),
  		},
  		Compaction: anthropic.BetaCompactionConfigUnionParam{
  			OfSummarize: &anthropic.BetaSummarizeCompactionParam{},
  		},
  	})
  	if err != nil {
  		log.Fatal(err)
  	}
  	fmt.Println("Stop reason:", response.StopReason)
  ```

  ```java Java
  import com.anthropic.bedrock.backends.BedrockBackend;
  import com.anthropic.client.okhttp.AnthropicOkHttpClient;
  import com.anthropic.models.beta.AnthropicBeta;
  import com.anthropic.models.beta.messages.BetaCompactionConfig;
  import com.anthropic.models.beta.messages.MessageCreateParams;

  void main() {
      var client = AnthropicOkHttpClient.builder()
          .backend(BedrockBackend.fromEnv())
          .build();

      var params = MessageCreateParams.builder()
          .model("global.anthropic.claude-opus-4-6-v1")
          .maxTokens(16000)
          // The SDK puts this in the request body
          .addBeta(AnthropicBeta.COMPACT_2026_09_04)
          .addUserMessage("Name the main entities for a recipe app.")
          .addAssistantMessage("Recipe, Ingredient, and Step.")
          .addUserMessage("Now suggest field names for Recipe.")
          .compaction(BetaCompactionConfig.builder().build()) // type defaults to "summarize"
          .build();

      var response = client.beta().messages().create(params);
      response.stopReason().ifPresent(reason -> IO.println("Stop reason: " + reason));
  }
  ```

  ```php PHP
  use Anthropic\Bedrock\Client;
  use Anthropic\Beta\AnthropicBeta;
  use Anthropic\Beta\Messages\BetaCompactionConfig;

  $client = Client::fromEnvironment(region: 'us-west-2');

  $response = $client->beta->messages->create(
      model: 'global.anthropic.claude-opus-4-6-v1',
      maxTokens: 16000,
      // The SDK puts this in the request body
      betas: [AnthropicBeta::COMPACT_2026_09_04],
      messages: [
          ['role' => 'user', 'content' => 'Name the main entities for a recipe app.'],
          ['role' => 'assistant', 'content' => 'Recipe, Ingredient, and Step.'],
          ['role' => 'user', 'content' => 'Now suggest field names for Recipe.'],
      ],
      compaction: BetaCompactionConfig::with(), // type defaults to 'summarize'
  );

  echo "Stop reason: {$response->stopReason}", PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::BedrockClient.new(aws_region: "us-west-2")

  response = client.beta.messages.create(
    model: "global.anthropic.claude-opus-4-6-v1",
    max_tokens: 16000,
    messages: [
      { role: "user", content: "Name the main entities for a recipe app." },
      { role: "assistant", content: "Recipe, Ingredient, and Step." },
      { role: "user", content: "Now suggest field names for Recipe." }
    ],
    compaction: { type: "summarize" },
    # This SDK version sends betas as a header, so set the body field instead
    request_options: { extra_body: { anthropic_beta: ["compact-2026-09-04"] } }
  )
  puts "Stop reason: #{response.stop_reason}"
  ```

  ```rust Rust
  use anthropic::{
      platforms::bedrock,
      types::beta::{
          AnthropicBeta,
          messages::{BetaCompactionConfig, BetaMessageParam, MessageCreateParams},
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = bedrock::ClientBuilder::from_env()
          .region("us-west-2")
          // Required for models numbered 4.6 or lower
          .default_header("anthropic-version", "bedrock-2023-05-31")
          .build()?;

      let params = MessageCreateParams::builder()
          .model("global.anthropic.claude-opus-4-6-v1")
          .max_tokens(16_000)
          // The SDK puts this in the request body
          .add_beta(AnthropicBeta::Compact2026_09_04)
          .messages([
              BetaMessageParam::user("Name the main entities for a recipe app."),
              BetaMessageParam::assistant("Recipe, Ingredient, and Step."),
              BetaMessageParam::user("Now suggest field names for Recipe."),
          ])
          .compaction(BetaCompactionConfig::summarize())
          .build();
      let response = client.beta().messages().create(params).await?;
      if let Some(stop_reason) = response.stop_reason {
          println!("Stop reason: {stop_reason}");
      }
      Ok(())
  }
  ```

  ```python Boto3 (Python)
  import json

  import boto3

  bedrock = boto3.client(service_name="bedrock-runtime", region_name="us-west-2")

  body = {
      "anthropic_version": "bedrock-2023-05-31",
      "anthropic_beta": ["compact-2026-09-04"],
      "max_tokens": 16000,
      "messages": [
          {"role": "user", "content": "Name the main entities for a recipe app."},
          {"role": "assistant", "content": "Recipe, Ingredient, and Step."},
          {"role": "user", "content": "Now suggest field names for Recipe."},
      ],
      "compaction": {"type": "summarize"},
  }

  response = bedrock.invoke_model(
      modelId="global.anthropic.claude-opus-5-6", body=json.dumps(body)
  )
  message = json.loads(response["body"].read())
  print(f"Stop reason: {message['stop_reason']}")
  ```
</CodeGroup>

To send a different beta, replace the compaction beta name and parameter with the ones for your beta.

### Bearer token authentication

You can authenticate with Bedrock using bearer tokens instead of AWS credentials. This is useful in corporate environments where teams need access to Bedrock without managing AWS credentials, IAM roles, or account-level permissions.

Set the `AWS_BEARER_TOKEN_BEDROCK` environment variable to your token. The SDK reads the variable when it resolves credentials from the environment.

You can also pass the token to an SDK client. These examples send a request with a bearer token:

<Tabs>
  <Tab title="cURL">
    This section shows how to configure a bearer token in an SDK client, which also reads the token from the `AWS_BEARER_TOKEN_BEDROCK` environment variable. To make direct HTTP requests with a bearer token, see the [Amazon Bedrock documentation](https://docs.aws.amazon.com/bedrock/).
  </Tab>

  <Tab title="CLI">
    The `ant` CLI reads the token from the `AWS_BEARER_TOKEN_BEDROCK` environment variable. For the settings to leave unset and the models that need an earlier API version, see [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#making-requests).

    ```bash
    AWS_BEARER_TOKEN_BEDROCK="your-bearer-token" \
      ANTHROPIC_BEDROCK_REGION=us-west-2 \
      ant messages create \
        --model us.anthropic.claude-opus-5-6 \
        --max-tokens 1024 \
        --message '{role: user, content: "Hello!"}'
    ```
  </Tab>

  <Tab title="Python">
    ```python
    from anthropic import AnthropicBedrock

    client = AnthropicBedrock(
        api_key="your-bearer-token",
        aws_region="us-west-2",
    )

    message = client.messages.create(
        model="us.anthropic.claude-opus-4-6-v1",
        max_tokens=1024,
        messages=[{"role": "user", "content": "Hello!"}],
    )
    print(message.content)
    ```
  </Tab>

  <Tab title="TypeScript">
    ```typescript
    import AnthropicBedrock from "@anthropic-ai/bedrock-sdk";

    const client = new AnthropicBedrock({
      apiKey: "your-bearer-token",
      awsRegion: "us-west-2"
    });

    const message = await client.messages.create({
      model: "us.anthropic.claude-opus-4-6-v1",
      max_tokens: 1024,
      messages: [{ role: "user", content: "Hello!" }]
    });
    console.log(message);
    ```
  </Tab>

  <Tab title="C#">
    ```csharp
    using Anthropic.Bedrock;
    using Anthropic.Models.Messages;

    var client = new AnthropicBedrockClient(
        new AnthropicBedrockApiTokenCredentials
        {
            BearerToken = "your-bearer-token",
            Region = "us-west-2",
        }
    );

    var response = await client.Messages.Create(new MessageCreateParams
    {
        Model = "us.anthropic.claude-opus-4-6-v1",
        MaxTokens = 1024,
        Messages = [new() { Role = Role.User, Content = "Hello!" }],
    });
    ```
  </Tab>

  <Tab title="Go">
    ```go
    import (
    	"context"
    	"fmt"

    	"github.com/anthropics/anthropic-sdk-go"
    	"github.com/anthropics/anthropic-sdk-go/bedrock"
    	"github.com/aws/aws-sdk-go-v2/aws"
    )
    // ...
    	cfg := aws.Config{
    		Region:                  "us-west-2",
    		BearerAuthTokenProvider: bedrock.NewStaticBearerTokenProvider("your-bearer-token"),
    	}
    	client := anthropic.NewClient(
    		bedrock.WithConfig(cfg),
    	)

    	message, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
    		Model:     "us.anthropic.claude-opus-4-6-v1",
    		MaxTokens: 1024,
    		Messages: []anthropic.MessageParam{
    			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello!")),
    		},
    	})
    	if err != nil {
    		panic(err)
    	}
    	fmt.Println(message.Content[0].Text)
    ```
  </Tab>

  <Tab title="Java">
    ```java
    import com.anthropic.bedrock.backends.BedrockBackend;
    import com.anthropic.client.AnthropicClient;
    import com.anthropic.client.okhttp.AnthropicOkHttpClient;
    import com.anthropic.models.messages.MessageCreateParams;
    import software.amazon.awssdk.regions.Region;

    void main() {
        // Option 1: Set AWS_BEARER_TOKEN_BEDROCK environment variable and use fromEnv()
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(BedrockBackend.fromEnv())
            .build();

        // Option 2: Provide the token programmatically
        client = AnthropicOkHttpClient.builder()
            .backend(BedrockBackend.builder()
                .apiKey("your-bearer-token")
                .region(Region.US_WEST_2)
                .build())
            .build();

        MessageCreateParams params = MessageCreateParams.builder()
            .model("us.anthropic.claude-opus-4-6-v1")
            .maxTokens(1024)
            .addUserMessage("Hello!")
            .build();

        client.messages().create(params).content().stream()
            .flatMap(block -> block.text().stream())
            .forEach(textBlock -> IO.println(textBlock.text()));
    }
    ```
  </Tab>

  <Tab title="PHP">
    ```php
    <?php

    use Anthropic\Bedrock;

    $client = Bedrock\Client::withApiKey('your-bearer-token', 'us-west-2');

    $message = $client->messages->create(
        maxTokens: 1024,
        messages: [
            ['role' => 'user', 'content' => 'Hello!']
        ],
        model: 'us.anthropic.claude-opus-4-6-v1',
    );
    echo $message->content[0]->text;
    ```
  </Tab>

  <Tab title="Ruby">
    ```ruby
    require "anthropic"

    client = Anthropic::BedrockClient.new(
      api_key: "your-bearer-token",
      aws_region: "us-west-2"
    )

    message = client.messages.create(
      model: "us.anthropic.claude-opus-4-6-v1",
      max_tokens: 1024,
      messages: [{role: "user", content: "Hello!"}]
    )
    puts message.content.first.text
    ```
  </Tab>

  <Tab title="Rust">
    ```rust
    use anthropic::{
        platforms::bedrock,
        types::messages::{MessageCreateParams, MessageParam},
    };

    #[tokio::main]
    async fn main() -> anthropic::Result<()> {
        let client = bedrock::ClientBuilder::from_env()
            .auth(bedrock::Auth::ApiKey("your-bearer-token".into()))
            .region("us-west-2")
            // Required for models numbered 4.6 or lower
            .default_header("anthropic-version", "bedrock-2023-05-31")
            .build()?;

        let model = "us.anthropic.claude-opus-4-6-v1";
        let question = MessageParam::user("Hello!");
        let params = MessageCreateParams::builder()
            .model(model)
            .max_tokens(1024)
            .messages([question])
            .build();
        let message = client.messages().create(params).await?;
        println!("{}", message.text());
        Ok(())
    }
    ```
  </Tab>
</Tabs>

## Activity logging

Bedrock provides an [invocation logging service](https://docs.aws.amazon.com/bedrock/latest/userguide/model-invocation-logging.html) that allows you to log the prompts and completions associated with your usage.

Anthropic recommends that you log your activity on at least a 30-day rolling basis to understand your activity and investigate any potential misuse.

<Note>
  Turning on this service does not give AWS or Anthropic any access to your content.
</Note>

## Feature support

To check a feature that isn’t listed here, find it in [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview) and read the Availability section on its page. That section calls this endpoint Amazon Bedrock (`bedrock-runtime`).

### Supported feature highlights

* [Messages API](https://platform.claude.com/docs/en/api/messages/create)
* [Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching)
* [Token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting) on [select models](https://platform.claude.com/docs/en/build-with-claude/token-counting#feature-availability), through Amazon Bedrock’s [`CountTokens` API](https://docs.aws.amazon.com/bedrock/latest/userguide/count-tokens.html) with an AWS SDK
* [Thinking](https://platform.claude.com/docs/en/build-with-claude/thinking)
* [Tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview), including the [Bash tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/bash-tool), [Computer use tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool), [Memory tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/memory-tool), and [Text editor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/text-editor-tool)
* [Citations](https://platform.claude.com/docs/en/build-with-claude/citations)
* [Compaction on demand on Bedrock](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#compaction-on-demand-on-bedrock), in beta on [supported models](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand#feature-availability) through the InvokeModel API
* [Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)
* [Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption), in beta, through the InvokeModel API
* [User profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles), on [models that accept a user profile ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock-models) (send the ID in the [request body](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#send-the-id-on-amazon-bedrock), not in a header)

### Features not supported

* Input sources (URL sources for images and documents, Files API)
* Server-side tools (code execution, web search, web fetch, advisor)
* Agent infrastructure (Agent Skills, MCP connector, programmatic tool calling)
* API endpoints (Message Batches, Models, Admin, Compliance, Usage and Cost)
* Claude Managed Agents
* Server-side fallback (the [`fallbacks` parameter](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback); use the [client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) pattern instead)
* Automatic prompt caching (the [top-level `cache_control` field](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#automatic-caching); use [explicit cache breakpoints](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#explicit-cache-breakpoints) instead)

### Computer use and browser use toolsets on Bedrock

The [computer use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool) and [browser use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/browser-use-tool) toolsets are available through the InvokeModel API on select models. Both toolsets work on the same models. For the list, see the entry for Amazon Bedrock (`bedrock-runtime`) in [Availability of the browser use tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/browser-use-tool#feature-availability).

To use one, add an entry of type `computer_toolset_20260801` or `browser_toolset_20260801` to the `tools` array.

### PDF support on Bedrock

[PDF support](https://platform.claude.com/docs/en/build-with-claude/pdf-support) is available on Bedrock through both the Converse API and the InvokeModel API.

### Mid-conversation system messages on Bedrock

[Mid-conversation system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages) are available through the InvokeModel API on select models. For the list, see the entry for Amazon Bedrock (`bedrock-runtime`) in [Availability of mid-conversation system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#feature-availability). This feature is not available on Claude Sonnet 5. If your model doesn’t support it, [migrate to a supported model](https://platform.claude.com/docs/en/about-claude/models/migration-guide) or use the top-level `system` field instead.

**For Converse API users:** the Converse API accepts system instructions through its top-level [`system` parameter](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html). To add system instructions mid-conversation, use the InvokeModel API.

#### Per-message effort

In an InvokeModel request, a `role: "system"` message can set `output_config.effort` to [change effort mid-conversation](https://platform.claude.com/docs/en/build-with-claude/effort-per-message). Per-message effort is in beta, and the request needs both of the following:

* The `mid-conversation-output-config-2026-07-01` beta, sent as shown in [Send a beta through InvokeModel](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#send-a-beta-through-invoke-model)
* A model listed for Amazon Bedrock (`bedrock-runtime`) in [Availability of per-message effort](https://platform.claude.com/docs/en/build-with-claude/effort-per-message#feature-availability)

If either is missing, the request can return the 400 error `messages.N.output_config: Extra inputs are not permitted`. `N` is the index of the `system` message in `messages`.

### Compaction on demand on Bedrock

[Compaction on demand](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand) is in beta. To use it, call the InvokeModel API, not the Converse API. For the supported models, see the entry for Amazon Bedrock (`bedrock-runtime`) in [Availability of compaction on demand](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand#feature-availability).

The request in [Send a beta through InvokeModel](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#send-a-beta-through-invoke-model) asks for a summary, and the response holds one `compaction` content block. Send the `compact-2026-09-04` beta the same way on every later request that includes that block. For the response and where the block goes next, see [Request a summary](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand#request-a-summary) and [Continue from the summary](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand#continue-from-the-summary) on the Compaction on demand page.

### Context window

On `bedrock-runtime`, Claude 4.6 and later models have a [1M-token context window](https://platform.claude.com/docs/en/build-with-claude/context-windows). Claude Opus 4.5, Claude Opus 4.1, Claude Sonnet 4.5, and Claude Haiku 4.5 have a 200k-token context window.

Bedrock limits request payloads to 20 MB. When sending large documents or many images, you might reach this limit before the token limit.

## Global versus regional endpoints

Bedrock offers two endpoint types:

* **Global endpoints:** Dynamic routing for maximum availability
* **Regional endpoints:** Guaranteed data routing through specific geographic regions

The table in [API model IDs](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#api-model-ids) shows which endpoint types each model offers. The `global` prefix is the global endpoint. The other prefixes are regional endpoints, each named for its geography, such as `au` for Australia and `jp` for Japan.

### When to use each option

**Global endpoints (recommended):**

* Provide maximum availability and uptime
* Dynamically route requests to regions with available capacity
* Carry no pricing premium
* Work best for applications where data residency is flexible

**Regional endpoints (CRIS):**

* Route traffic through specific geographic regions
* Are required for data residency and compliance requirements
* Carry a 10 percent [pricing premium](https://platform.claude.com/docs/en/about-claude/pricing#cloud-platform-pricing) over global endpoints on Claude 4.5 and later models outside AWS GovCloud

### Implementation

**Using global endpoints:**

To use global endpoints, add the `global.` prefix to the base model ID:

<Tabs>
  <Tab title="cURL">
    To set the credential variables, see [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#making-requests).

    ```bash
    curl https://bedrock-runtime.us-west-2.amazonaws.com/model/global.anthropic.claude-opus-5-6/invoke \
      --aws-sigv4 "aws:amz:us-west-2:bedrock" \
      -u "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
      -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
      -H "content-type: application/json" \
      -d '{
        "anthropic_version": "bedrock-2023-05-31",
        "max_tokens": 1024,
        "messages": [{"role": "user", "content": "Hello, world"}]
      }'
    ```
  </Tab>

  <Tab title="CLI">
    For the settings to leave unset and the models that need an earlier API version, see [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#making-requests).

    ```bash
    ANTHROPIC_BEDROCK_REGION=us-west-2 ant messages create \
      --model global.anthropic.claude-opus-5-6 \
      --max-tokens 1024 \
      --message '{role: user, content: "Hello, world"}'
    ```
  </Tab>

  <Tab title="Python">
    ```python
    from anthropic import AnthropicBedrock

    client = AnthropicBedrock(aws_region="us-west-2")

    message = client.messages.create(
        model="global.anthropic.claude-opus-4-6-v1",
        max_tokens=256,
        messages=[{"role": "user", "content": "Hello, world"}],
    )
    ```
  </Tab>

  <Tab title="TypeScript">
    ```typescript
    import AnthropicBedrock from "@anthropic-ai/bedrock-sdk";

    const client = new AnthropicBedrock({
      awsRegion: "us-west-2"
    });

    const message = await client.messages.create({
      model: "global.anthropic.claude-opus-4-6-v1",
      max_tokens: 256,
      messages: [{ role: "user", content: "Hello, world" }]
    });
    ```
  </Tab>

  <Tab title="C#">
    ```csharp
    using Anthropic.Bedrock;
    using Anthropic.Models.Messages;

    // C# Bedrock client uses model IDs with region prefix for global routing
    AnthropicBedrockClient client = new(
        await AnthropicBedrockCredentialsHelper.FromEnv()
        ?? throw new InvalidOperationException("AWS credentials not configured.")
    );

    var response = await client.Messages.Create(new MessageCreateParams
    {
        // Use "global." prefix for global cross-region inference
        Model = "global.anthropic.claude-opus-4-6-v1",
        MaxTokens = 256,
        Messages = [new() { Role = Role.User, Content = "Hello, world" }],
    });
    ```
  </Tab>

  <Tab title="Go">
    ```go
    import (
    	"context"

    	"github.com/anthropics/anthropic-sdk-go"
    	"github.com/anthropics/anthropic-sdk-go/bedrock"
    )
    // ...
    	// Uses default AWS credential provider chain
    	client := anthropic.NewClient(
    		bedrock.WithLoadDefaultConfig(context.Background()),
    	)

    	message, _ := client.Messages.New(context.Background(), anthropic.MessageNewParams{
    		Model:     "global.anthropic.claude-opus-4-6-v1",
    		MaxTokens: 256,
    		Messages: []anthropic.MessageParam{
    			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello, world")),
    		},
    	})
    ```
  </Tab>

  <Tab title="Java">
    ```java
    import com.anthropic.bedrock.backends.BedrockBackend;
    import com.anthropic.client.AnthropicClient;
    import com.anthropic.client.okhttp.AnthropicOkHttpClient;
    import com.anthropic.models.messages.MessageCreateParams;

    void main() {
        // Uses default AWS credential provider chain
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(BedrockBackend.fromEnv())
            .build();

        var message = client
            .messages()
            .create(
                MessageCreateParams.builder()
                    .model("global.anthropic.claude-opus-4-6-v1")
                    .maxTokens(256)
                    .addUserMessage("Hello, world")
                    .build()
            );
    }
    ```
  </Tab>

  <Tab title="PHP">
    ```php
    <?php

    use Anthropic\Bedrock;

    $client = Bedrock\Client::fromEnvironment();

    $message = $client->messages->create(
        maxTokens: 256,
        messages: [
            ['role' => 'user', 'content' => 'Hello, world']
        ],
        model: 'global.anthropic.claude-opus-4-6-v1',
    );
    ```
  </Tab>

  <Tab title="Ruby">
    ```ruby
    require "anthropic"

    # Default credentials resolve region from AWS_REGION env var
    client = Anthropic::BedrockClient.new

    message = client.messages.create(
      # Use "global." prefix for global cross-region inference
      model: "global.anthropic.claude-opus-4-6-v1",
      max_tokens: 256,
      messages: [{role: "user", content: "Hello, world"}]
    )
    ```
  </Tab>

  <Tab title="Rust">
    ```rust
    use anthropic::{
        platforms::bedrock,
        types::messages::{MessageCreateParams, MessageParam},
    };

    #[tokio::main]
    async fn main() -> anthropic::Result<()> {
        let client = bedrock::ClientBuilder::from_env()
            .region("us-west-2")
            // Required for models numbered 4.6 or lower
            .default_header("anthropic-version", "bedrock-2023-05-31")
            .build()?;

        let model = "global.anthropic.claude-opus-4-6-v1";
        let question = MessageParam::user("Hello, world");
        let params = MessageCreateParams::builder()
            .model(model)
            .max_tokens(256)
            .messages([question])
            .build();
        let message = client.messages().create(params).await?;
        Ok(())
    }
    ```
  </Tab>
</Tabs>

**Using regional endpoints (CRIS):**

To use regional endpoints, replace the `global.` prefix with a [regional prefix that your model takes](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#api-model-ids), such as `us.`. Send the request to an AWS region that the prefix covers, such as `us-west-2` for `us.` or `ap-southeast-2` for `au.`:

<Tabs>
  <Tab title="cURL">
    To set the credential variables, see [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#making-requests).

    ```bash
    curl https://bedrock-runtime.us-west-2.amazonaws.com/model/us.anthropic.claude-opus-5-6/invoke \
      --aws-sigv4 "aws:amz:us-west-2:bedrock" \
      -u "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
      -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
      -H "content-type: application/json" \
      -d '{
        "anthropic_version": "bedrock-2023-05-31",
        "max_tokens": 1024,
        "messages": [{"role": "user", "content": "Hello, world"}]
      }'
    ```
  </Tab>

  <Tab title="CLI">
    For the settings to leave unset and the models that need an earlier API version, see [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#making-requests).

    ```bash
    ANTHROPIC_BEDROCK_REGION=us-west-2 ant messages create \
      --model us.anthropic.claude-opus-5-6 \
      --max-tokens 1024 \
      --message '{role: user, content: "Hello, world"}'
    ```
  </Tab>

  <Tab title="Python">
    ```python
    from anthropic import AnthropicBedrock

    client = AnthropicBedrock(aws_region="us-west-2")

    # Using US regional endpoint (CRIS)
    message = client.messages.create(
        model="us.anthropic.claude-opus-4-6-v1",  # Regional prefix
        max_tokens=256,
        messages=[{"role": "user", "content": "Hello, world"}],
    )
    ```
  </Tab>

  <Tab title="TypeScript">
    ```typescript
    import AnthropicBedrock from "@anthropic-ai/bedrock-sdk";

    const client = new AnthropicBedrock({
      awsRegion: "us-west-2"
    });

    // Using US regional endpoint (CRIS)
    const message = await client.messages.create({
      model: "us.anthropic.claude-opus-4-6-v1", // Regional prefix
      max_tokens: 256,
      messages: [{ role: "user", content: "Hello, world" }]
    });
    ```
  </Tab>

  <Tab title="C#">
    ```csharp
    using Anthropic.Bedrock;
    using Anthropic.Models.Messages;

    // Default credentials resolve region from AWS_REGION env var
    AnthropicBedrockClient client = new(
        await AnthropicBedrockCredentialsHelper.FromEnv()
        ?? throw new InvalidOperationException("AWS credentials not configured.")
    );

    // Using US regional endpoint (CRIS)
    var response = await client.Messages.Create(new MessageCreateParams
    {
        Model = "us.anthropic.claude-opus-4-6-v1", // Regional prefix
        MaxTokens = 256,
        Messages = [new() { Role = Role.User, Content = "Hello, world" }],
    });
    ```
  </Tab>

  <Tab title="Go">
    ```go
    import (
    	"context"

    	"github.com/anthropics/anthropic-sdk-go"
    	"github.com/anthropics/anthropic-sdk-go/bedrock"
    )
    // ...
    	// Uses default AWS credential provider chain
    	client := anthropic.NewClient(
    		bedrock.WithLoadDefaultConfig(context.Background()),
    	)

    	// Using US regional endpoint (CRIS)
    	message, _ := client.Messages.New(context.Background(), anthropic.MessageNewParams{
    		Model:     "us.anthropic.claude-opus-4-6-v1", // Regional prefix
    		MaxTokens: 256,
    		Messages: []anthropic.MessageParam{
    			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello, world")),
    		},
    	})
    ```
  </Tab>

  <Tab title="Java">
    ```java
    import com.anthropic.bedrock.backends.BedrockBackend;
    import com.anthropic.client.AnthropicClient;
    import com.anthropic.client.okhttp.AnthropicOkHttpClient;
    import com.anthropic.models.messages.MessageCreateParams;

    void main() {
        // Uses default AWS credential provider chain
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(BedrockBackend.fromEnv())
            .build();

        // Using US regional endpoint (CRIS)
        var message = client
            .messages()
            .create(
                MessageCreateParams.builder()
                    .model("us.anthropic.claude-opus-4-6-v1") // Regional prefix
                    .maxTokens(256)
                    .addUserMessage("Hello, world")
                    .build()
            );
    }
    ```
  </Tab>

  <Tab title="PHP">
    ```php
    <?php

    use Anthropic\Bedrock;

    $client = Bedrock\Client::fromEnvironment();

    $message = $client->messages->create(
        maxTokens: 256,
        messages: [
            ['role' => 'user', 'content' => 'Hello, world']
        ],
        model: 'us.anthropic.claude-opus-4-6-v1',
    );
    ```
  </Tab>

  <Tab title="Ruby">
    ```ruby
    require "anthropic"

    # Using US regional endpoint (CRIS)
    client = Anthropic::BedrockClient.new(aws_region: "us-west-2")

    message = client.messages.create(
      model: "us.anthropic.claude-opus-4-6-v1", # Regional prefix
      max_tokens: 256,
      messages: [{role: "user", content: "Hello, world"}]
    )
    ```
  </Tab>

  <Tab title="Rust">
    ```rust
    use anthropic::{
        platforms::bedrock,
        types::messages::{MessageCreateParams, MessageParam},
    };

    #[tokio::main]
    async fn main() -> anthropic::Result<()> {
        let client = bedrock::ClientBuilder::from_env()
            .region("us-west-2")
            // Required for models numbered 4.6 or lower
            .default_header("anthropic-version", "bedrock-2023-05-31")
            .build()?;

        // Using US regional endpoint (CRIS)
        let model = "us.anthropic.claude-opus-4-6-v1"; // Regional prefix
        let question = MessageParam::user("Hello, world");
        let params = MessageCreateParams::builder()
            .model(model)
            .max_tokens(256)
            .messages([question])
            .build();
        let message = client.messages().create(params).await?;
        Ok(())
    }
    ```
  </Tab>
</Tabs>

## Additional resources

* **Bedrock pricing:** [Amazon Bedrock pricing page](https://aws.amazon.com/bedrock/pricing/)
* **AWS pricing documentation:** [Bedrock pricing guide](https://docs.aws.amazon.com/bedrock/latest/userguide/bedrock-pricing.html)
* **AWS blog post:** [Introducing Claude Sonnet 4.5 in Amazon Bedrock](https://aws.amazon.com/blogs/aws/introducing-claude-sonnet-4-5-in-amazon-bedrock-anthropics-most-intelligent-model-best-for-coding-and-complex-agents/)
* **Anthropic pricing details:** [Cloud platform pricing](https://platform.claude.com/docs/en/about-claude/pricing#cloud-platform-pricing)
