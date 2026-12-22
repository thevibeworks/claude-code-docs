---
title: Claude Models on Google Cloud (Anthropic managed)
url: https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed
description: Claude Models on Google Cloud (Anthropic managed) is the Claude API, run by Anthropic and reached through your Google Cloud project.
---

Google Cloud handles access and billing for Claude Models on Google Cloud (Anthropic managed). To compare the two Google Cloud offerings, or to check which one you use, see [Claude Models on Google Cloud](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/overview).

## Set up your account

To set up your account for Claude Models on Google Cloud (Anthropic managed), you need the following:

* Permission to purchase in Google Cloud Marketplace on your billing account
* Permission to enable services on the project
* An [IAM role that lets you open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console), which you need for step 4

These steps create a new Anthropic organization for your Google Cloud project. It’s separate from any Anthropic organization your company already has. That includes a Claude Enterprise organization. To move from an existing organization, see [Moving from an existing Anthropic organization](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#moving-from-an-existing-anthropic-organization).

If you have an existing discount, contact your Anthropic or Google Cloud account representative before you start these steps. Discounts can’t be applied to past usage.

<Steps>
  <Step title="Subscribe in Marketplace">
    1. Open [Google Cloud Marketplace](https://console.cloud.google.com/marketplace) and find the **Claude Models on Google Cloud (Anthropic managed)** listing.
    2. Click **Subscribe** and complete the purchase flow.
    3. Return to the listing and click **Manage on Console**. This opens the Claude page in the Google Cloud console.

    To return later, open the [Claude page in the Google Cloud console](https://console.cloud.google.com/agent-platform/claude-platform). Select your project. Then, select **Anthropic managed**.
  </Step>

  <Step title="Enable the services">
    Enable two services on every project that calls Claude Models on Google Cloud (Anthropic managed):

    * `claude.googleapis.com` serves the API for Claude Models on Google Cloud (Anthropic managed). This service also defines the IAM permissions. Calls fail without it.
    * `anthropic-managed-claude.cloudpartnerservices.goog` is the Marketplace service that attributes the project’s usage to your subscription.

    ```bash CLI
    gcloud services enable claude.googleapis.com \
      anthropic-managed-claude.cloudpartnerservices.goog \
      --project=my-project-id
    ```

    Replace `my-project-id` with your project ID.

    You can also enable both from the Claude page or from **APIs & Services**. Enabling is a one-time step for each project. To check that both services are enabled, run `gcloud services list --enabled --project=my-project-id` and look for both names.
  </Step>

  <Step title="Set up your Anthropic organization">
    1. On the Claude page, click **Activate**.
    2. In the Anthropic setup flow, enter a contact email address.
    3. Open the setup link sent to that address.
    4. Fill in the organization’s name, entity type, country, and intended use.
    5. Accept Anthropic’s Commercial Terms of Service and Usage Policy.

    Anthropic uses the contact address for setup and service notices. If you [enable HIPAA readiness](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#hipaa-readiness), Anthropic also records this address with your acceptance of the Business Associate Agreement (BAA). For how people open the Claude Console after setup, see [Using the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console).
  </Step>

  <Step title="Open the Claude Console">
    When your Anthropic organization is active, the button on the Claude page changes to **Open Claude Console**. Click it. Google Cloud checks your IAM access. Then it redirects your browser to `platform.claude.com`. You’re signed in to the new organization.

    If Google asks you to allow the Claude Console, see [Allow the Claude Console in Google Workspace](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#allow-the-claude-console-in-google-workspace).

    While you’re in the Claude Console, [find your workspace ID](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#find-your-workspace-id) and copy it. Everyone who calls Claude Models on Google Cloud (Anthropic managed) needs it. Pass it on to your developers.
  </Step>
</Steps>

To add another project, repeat these steps in that project, starting from step 2.

### Troubleshooting account setup

If you run into one of the following problems while you set up Claude Models on Google Cloud (Anthropic managed), apply its fix:

* **`gcloud services enable` can’t find `anthropic-managed-claude.cloudpartnerservices.goog`:** Run the command as the account that completed the Marketplace purchase, or contact your Anthropic account representative.
* **A permission error on your first API call:** Check that `claude.googleapis.com` is enabled on the project you’re calling. Check that the caller has `roles/claude.user` or `roles/claude.admin` on that project. For what each role allows, see [IAM roles](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles). A new grant or a newly enabled service can take a moment to apply.
* **“Signed in as a different account” after following the setup link:** Click **Log out and continue**. Then use the email address you entered in step 3.
* **The button says “Finish Setup” instead of “Open Claude Console”:** Your Anthropic organization exists, but its setup isn’t complete. An administrator has to finish the organization details form.
* **“Access blocked” on a Google page:** Ask your Google Workspace or Cloud Identity administrator to follow the steps in [Allow the Claude Console in Google Workspace](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#allow-the-claude-console-in-google-workspace).
* **The Usage page shows no data after your first API call:** Usage data can take a few minutes to appear in the Claude Console.

## Manage access

### IAM roles

Claude Models on Google Cloud (Anthropic managed) has three predefined IAM roles. Grant roles on the project.

| Role | Display name | What it allows |
| ----- | ----- | ----- |
| `roles/claude.viewer` | Claude Viewer | Every `get` and `list` permission on workspace resources<br />This role is read-only. |
| `roles/claude.user` | Claude User | Everything `roles/claude.viewer` allows, plus creating and changing workspace resources<br />This includes sending messages and counting tokens. It also includes managing batches, files, skills, and Claude Managed Agents resources. |
| `roles/claude.admin` | Claude Admin | Everything `roles/claude.user` allows, plus the permissions checked on your Anthropic organization<br />Organization-level routes act on your Anthropic organization as a whole, not on one workspace. |

For example, the following command lets a service account call Claude Models on Google Cloud (Anthropic managed):

```bash CLI
gcloud projects add-iam-policy-binding my-project-id \
  --member="serviceAccount:my-app@my-project-id.iam.gserviceaccount.com" \
  --role="roles/claude.user"
```

For permissions, predefined roles, and audit log types, see [IAM permissions for Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/api/claude-models-on-google-cloud-anthropic-managed-iam-permissions).

Enabling `claude.googleapis.com` creates a service agent for the project. Don’t remove its role grants. Removing them stops Claude Models on Google Cloud (Anthropic managed) from working in the project.

### Using the Claude Console

With Claude Models on Google Cloud (Anthropic managed), you can’t use an email address to sign in to your Anthropic organization. Instead, click **Open Claude Console** on the [Claude page](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#set-up-your-account) in the Google Cloud console. Google Cloud IAM controls who can open the Claude Console. Of the three predefined [IAM roles](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles), only `roles/claude.admin` on the project lets you open the Claude Console.

#### Allow the Claude Console in Google Workspace

When you open the Claude Console, Google might show a consent screen that asks you to allow it. Select the Google account you use in the Google Cloud console. If Google shows a checkbox labeled **See, create, edit, and delete your Anthropic-managed Claude Platform resources**, select it, then click **Continue**. If you don’t select it, the Claude Console can’t connect and asks you to try again.

The consent screen applies only to the Claude Console, not to API and SDK calls from your own code. If you sign in with Workforce Identity Federation, you don’t get this consent screen.

Google treats the Claude Console as a third-party app. Your Google Workspace or Cloud Identity administrator controls the **Unconfigured third-party apps** setting at **Security > Access and data control > API controls > Settings** in the Google Admin console. If that setting is anything other than **Allow users to access any third-party apps**, Google can block people instead of showing the consent screen. Blocked people can’t use the Claude Console until the administrator allows it. An administrator who restricts Google services might also need to allow it.

To allow the Claude Console, an administrator with the **Service Settings** privilege follows these steps in the Google Admin console:

1. Go to **Security > Access and data control > API controls**.

2. Click **Manage App Access**.

3. Under **Configured apps**, click **Configure new app**.

4. Enter the following client ID, then click **Search**:

   ```text wrap
   713353885684-ipfv4m15r2hpjl35kb76napu1lghk3mc.apps.googleusercontent.com
   ```

5. Click the app in the search results.

6. For **Scope**, choose one of the following, then click **Continue**:

   * To cover the people with `roles/claude.admin`, click **Select org units**, click **Include organizations**, select the checkbox for each organizational unit they’re in, then click **Select**.
   * To cover everyone, leave the top organizational unit selected.

7. For **Access to Google data**, choose one of the following, then click **Continue**:

   * **Specific Google data:** The app can request only the scopes you specify. Specify all of these scopes:

     * `openid`
     * `email` (also written `https://www.googleapis.com/auth/userinfo.email`)
     * `https://www.googleapis.com/auth/claude.api`

   * **Limited:** The app can access only unrestricted Google services. Choose this if your organization doesn’t restrict any Google services.

   * **Trusted:** The app can access all Google services, both restricted and unrestricted. Choose this only if you can’t use either of the preceding options. The Claude Console requests only the scopes listed earlier, but **Trusted** doesn’t limit it to them.

8. Review the settings, then click **Finish**.

If the app is already listed under **Configured apps**, replace steps 3–5: point to it and click **Change access**. If someone requested access to it, replace steps 2–5: click **Apps pending review**, point to the app, and click **Configure access**. Then, make the same choices as in steps 6 and 7.

Changes can take up to 24 hours to take effect. For more about these settings, see [Control which apps access Google Workspace data](https://knowledge.workspace.google.com/admin/apps/control-which-apps-access-google-workspace-data) in Google’s documentation.

Google shows a blocked person an “Access blocked” page with an error code such as `access_not_configured` or `admin_policy_enforced`. The page can show a message from the administrator or offer a way to request access. To remove the block, the administrator follows the steps in this section.

### Workspaces

In Claude Models on Google Cloud (Anthropic managed), setup creates your Anthropic organization with one workspace, the Default Workspace. To create more workspaces, [open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console) and go to **Settings > Workspaces**. On the same page, you can rename or archive any workspace except the Default Workspace. Each workspace has its own [workspace ID](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#find-your-workspace-id). Files, skills, batches, Claude Managed Agents sessions, and other workspace resources belong to the workspace whose ID you [set for the request](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#project-location-and-workspace-resolution).

You grant [IAM roles](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles) on the project, so a role applies to every workspace in that project. When teams need separate access, give each team its own Google Cloud project. Each project has its own Anthropic organization, so repeat the [setup steps](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#set-up-your-account) in each project, starting from step 2.

## Before making API calls

To call Claude Models on Google Cloud (Anthropic managed), you need the following:

1. A Google Cloud project with an active subscription and an Anthropic organization whose setup is complete. See [Set up your account](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#set-up-your-account).
2. The [gcloud CLI](https://cloud.google.com/sdk/docs/install) installed, for local development.
3. The `roles/claude.user` role, granted on the project to the identity that makes the calls.
4. Application Default Credentials for that identity. See [Authentication](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#authentication).
5. Your project ID and your [workspace ID](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#find-your-workspace-id).

To grant the role to your own account for local development, run the following command. You need permission to change the project’s IAM policy.

```bash CLI
gcloud projects add-iam-policy-binding my-project-id \
  --member="user:you@example.com" \
  --role="roles/claude.user"
```

Replace `my-project-id` with your project ID. Replace `you@example.com` with your Google account’s email address. To see the project gcloud is using, run `gcloud config get-value project`. For service accounts and the other roles, see [IAM roles](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles).

### Find your workspace ID

To find your workspace ID for Claude Models on Google Cloud (Anthropic managed), [open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console) and go to **Settings > Workspaces**. The ID starts with `wrkspc_`. If you can’t open the Claude Console, ask someone who can open it to send you the ID.

Set the project and workspace as environment variables so that the SDK client and the [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart) pick them up:

```bash CLI
export ANTHROPIC_GOOGLE_CLOUD_PROJECT="my-project-id"
export ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID="wrkspc_01AbCdEf23GhIj"
```

### Install an SDK

The [SDK client](https://platform.claude.com/docs/en/cli-sdks-libraries/overview) for Claude Models on Google Cloud (Anthropic managed) is `AnthropicGoogleCloud` (csharp: `AnthropicGoogleCloudClient`; go: `googlecloud.NewClient()`; java: `GoogleCloudBackend`; php: `Anthropic\GoogleCloud\Client`; ruby: `Anthropic::GoogleCloudClient`; rust: `google_cloud::Client`). The client resolves your Google credentials. It also builds the base URL from your project, location, and workspace ID.

<Note>
  The SDK client for Claude Models on Google Cloud (Anthropic managed) is in beta.
</Note>

Install the package that provides the client:

<Tabs>
  <Tab title="Python">
    ```bash
    pip install -U "anthropic[google_cloud]"
    ```
  </Tab>

  <Tab title="TypeScript">
    ```bash
    npm install @anthropic-ai/google-cloud-sdk
    ```
  </Tab>

  <Tab title="C#">
    ```bash
    dotnet add package Anthropic.GoogleCloud
    ```
  </Tab>

  <Tab title="Go">
    ```bash
    go get github.com/anthropics/anthropic-sdk-go/v2/googlecloud
    ```
  </Tab>

  <Tab title="Java">
    <Tabs>
      <Tab title="Gradle">
        ```kotlin
        implementation("com.anthropic:anthropic-java:3.27.0")
        implementation("com.anthropic:anthropic-java-google-cloud:3.27.0")
        ```
      </Tab>

      <Tab title="Maven">
        ```xml
        <dependency>
            <groupId>com.anthropic</groupId>
            <artifactId>anthropic-java</artifactId>
            <version>3.27.0</version>
        </dependency>
        <dependency>
            <groupId>com.anthropic</groupId>
            <artifactId>anthropic-java-google-cloud</artifactId>
            <version>3.27.0</version>
        </dependency>
        ```
      </Tab>
    </Tabs>
  </Tab>

  <Tab title="PHP">
    ```bash
    composer require anthropic-ai/sdk google/auth
    ```
  </Tab>

  <Tab title="Ruby">
    ```bash
    gem install anthropic googleauth
    ```
  </Tab>

  <Tab title="Rust">
    ```bash
    cargo add anthropic --features google-cloud
    cargo add tokio --features macros,rt-multi-thread
    ```
  </Tab>
</Tabs>

To use the `ant` CLI instead, [install or update the CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart#installation) to the latest version. A version without support for Claude Models on Google Cloud (Anthropic managed) ignores the `ANTHROPIC_GOOGLE_CLOUD_*` variables. It then does one of the following:

* Sends the request to the Claude API with any other credential you’ve set up
* Fails with an authentication error

## Making requests

Claude Models on Google Cloud (Anthropic managed) serves Claude API endpoints under a base URL that names your project, a location, and your workspace:

```text wrap
https://claude.googleapis.com/v1/projects/{project}/locations/global/workspaces/{workspace}/invoke
```

The [organization-level routes](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles) under `/v1/organizations/`, the [user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles) routes under `/v1/user_profiles`, and the routes under `/v1/compliance/` use a base URL without the workspace:

```text wrap
https://claude.googleapis.com/v1/projects/{project}/locations/global/claudeOrganization/invoke
```

If you don’t [set the base URL](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#project-location-and-workspace-resolution), the latest version of the SDK client chooses between these two for each request.

Append the Claude API path to the base URL. For example, the [Messages API](https://platform.claude.com/docs/en/api/messages/create) is at `.../invoke/v1/messages`. Three things differ from a Claude API request:

* **Base URL:** The project-scoped URLs shown earlier, in place of `https://api.anthropic.com`.
* **Authentication:** An `Authorization: Bearer` header with a Google access token. Don’t send an `x-api-key` header.
* **Workspace:** The workspace ID is part of the URL. Don’t send an `anthropic-workspace-id` header.

Everything else is the same as on the Claude API, including the following:

* The `anthropic-version` and `anthropic-beta` headers
* The request body
* Streaming
* The response

One exception is request size: Messages and Token Counting requests have a lower limit. For that limit, see the API overview’s [Request size limits](https://platform.claude.com/docs/en/api/overview#request-size-limits) section.

Code samples elsewhere in this documentation create the Claude API client and read an API key. To run one with Claude Models on Google Cloud (Anthropic managed), replace its import and client constructor with the ones in the following examples. For a cURL sample, apply the three differences listed earlier.

Before running these examples, complete the steps in [Before making API calls](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#before-making-api-calls). If you have a zero data retention (ZDR) arrangement, [check that it applies to Claude Opus 5.6](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#data-retention) before you call that model.

<CodeGroup>
  ```bash cURL
  curl "https://claude.googleapis.com/v1/projects/$ANTHROPIC_GOOGLE_CLOUD_PROJECT/locations/global/workspaces/$ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID/invoke/v1/messages" \
    -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" \
    -H "content-type: application/json" \
    -H "anthropic-version: 2026-10-21" \
    -d '{
      "model": "claude-opus-5-6",
      "max_tokens": 1024,
      "messages": [
        {"role": "user", "content": "Hello, Claude"}
      ]
    }'
  ```

  ```bash CLI
  ant messages create \
    --model claude-opus-5-6 \
    --max-tokens 1024 \
    --message '{role: user, content: "Hello, Claude"}'
  ```

  ```python Python
  from anthropic import AnthropicGoogleCloud

  client = AnthropicGoogleCloud()

  message = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[{"role": "user", "content": "Hello, Claude"}],
  )
  print(message)
  ```

  ```typescript TypeScript
  import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

  const client = new AnthropicGoogleCloud();

  const message = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }]
  });
  console.log(message);
  ```

  ```csharp C#
  using Anthropic.GoogleCloud;
  using Anthropic.Models.Messages;

  var client = new AnthropicGoogleCloudClient();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 1024,
      Messages = [new UserMessageParam { Content = "Hello, Claude" }]
  };

  var message = await client.Messages.Create(parameters);
  Console.WriteLine(message);
  ```

  ```go Go
  import (
  	"context"
  	"fmt"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  	"github.com/anthropics/anthropic-sdk-go/v2/googlecloud"
  )

  func main() {
  	client, err := googlecloud.NewClient(context.Background(), googlecloud.ClientConfig{})
  	if err != nil {
  		panic(err)
  	}

  	message, err := client.Messages.New(context.Background(), anthropic.MessageNewParams{
  		Model:     anthropic.ModelClaudeOpus5_6,
  		MaxTokens: 1024,
  		Messages: []anthropic.MessageParam{
  			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello, Claude")),
  		},
  	})
  	if err != nil {
  		panic(err)
  	}

  	fmt.Println(message)
  }
  ```

  ```java Java
  import com.anthropic.client.AnthropicClient;
  import com.anthropic.client.okhttp.AnthropicOkHttpClient;
  import com.anthropic.googlecloud.backends.GoogleCloudBackend;
  import com.anthropic.models.messages.Message;
  import com.anthropic.models.messages.MessageCreateParams;
  import com.anthropic.models.messages.Model;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.builder()
          .backend(GoogleCloudBackend.fromEnv())
          .build();

      Message message = client.messages().create(
          MessageCreateParams.builder()
              .model(Model.CLAUDE_OPUS_5_6)
              .maxTokens(1024)
              .addUserMessage("Hello, Claude")
              .build()
      );

      IO.println(message);
  }
  ```

  ```php PHP
  use Anthropic\GoogleCloud\Client;
  use Anthropic\Messages\Model;

  $client = new Client();

  $message = $client->messages->create(
      model: Model::CLAUDE_OPUS_5_6,
      maxTokens: 1024,
      messages: [['role' => 'user', 'content' => 'Hello, Claude']],
  );

  echo $message;
  ```

  ```ruby Ruby
  require "anthropic"

  client = Anthropic::GoogleCloudClient.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }]
  )

  puts message
  ```

  ```rust Rust
  use anthropic::{
      platforms::google_cloud,
      types::messages::{MessageCreateParams, MessageParam, Model},
  };

  let client = google_cloud::Client::from_env()?;

  let question = MessageParam::user("Hello, Claude");
  let params = MessageCreateParams::new(Model::ClaudeOpus5_6, [question], 1024);
  let message = client.messages().create(params).await?;
  println!("{message:#?}");
  ```
</CodeGroup>

To call the API over raw HTTP, send an access token from Application Default Credentials. On a machine with the gcloud CLI, `gcloud auth application-default print-access-token` prints one. Access tokens are short-lived, so generate a new one when you need it instead of storing it. For other credential sources, see [Authentication](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#authentication).

### API model IDs

Claude Models on Google Cloud (Anthropic managed) uses the same model IDs as the Claude API. It offers the following models:

| Model | Model ID |
| :---- | :---- |
| Claude Fable 5.2 | `claude-fable-5-2` |
| Claude Mythos 5.2 ([limited availability](https://support.claude.com/articles/14604842)) | `claude-mythos-5-2` |
| Claude Fable 5.1 | `claude-fable-5-1` |
| Claude Mythos 5.1 ([limited availability](https://support.claude.com/articles/14604842)) | `claude-mythos-5-1` |
| Claude Fable 5 | `claude-fable-5` |
| Claude Mythos 5 ([limited availability](https://support.claude.com/articles/14604842)) | `claude-mythos-5` |
| Claude Opus 5.6 | `claude-opus-5-6` |
| Claude Opus 5.5 | `claude-opus-5-5` |
| Claude Opus 5 | `claude-opus-5` |
| Claude Opus 4.8 | `claude-opus-4-8` |
| Claude Opus 4.7 | `claude-opus-4-7` |
| Claude Opus 4.6 | `claude-opus-4-6` |
| Claude Opus 4.5 ([deprecated](https://platform.claude.com/docs/en/about-claude/model-deprecations)) | `claude-opus-4-5-20251101` |
| Claude Sonnet 5.6 | `claude-sonnet-5-6` |
| Claude Sonnet 5.5 | `claude-sonnet-5-5` |
| Claude Sonnet 5 | `claude-sonnet-5` |
| Claude Sonnet 4.6 | `claude-sonnet-4-6` |
| Claude Haiku 5.5 | `claude-haiku-5-5` |
| Claude Haiku 4.5 | `claude-haiku-4-5-20251001` |

Claude Models on Google Cloud (Anthropic managed) follows the Claude API’s lifecycle schedule. For the dates, see [Model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations). To compare models, see [Models overview](https://platform.claude.com/docs/en/models/overview).

A request for a model that your Anthropic organization doesn’t have access to returns a [404 `not_found_error`](https://platform.claude.com/docs/en/api/errors#http-errors).

## Project, location, and workspace resolution

The client for Claude Models on Google Cloud (Anthropic managed) takes the settings in the following table. A value you pass when you create the client wins over the environment variable. To set the project and workspace ID explicitly, pass `project` (go: `Project`; java, rust: `.project()`; csharp: `GoogleCloudClientOptions.Project`; cli: `--google-cloud-project`) and `workspace_id` (typescript, php: `workspaceId`; go: `WorkspaceID`; java: `.workspaceId()`; csharp: `GoogleCloudClientOptions.WorkspaceId`; cli: `--google-cloud-workspace-id`; rust: `.workspace_id()`).

| Setting | Environment variable | If unset |
| ----- | ----- | ----- |
| Project ID | `ANTHROPIC_GOOGLE_CLOUD_PROJECT`, then `GOOGLE_CLOUD_PROJECT` | The project that Application Default Credentials reports, when the credential type carries one |
| Workspace ID | `ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID` | The client raises an error unless you set the base URL. [Organization-level routes](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles), [user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles) routes, and the routes under `/v1/compliance/` don’t need a workspace ID. |
| Location | `ANTHROPIC_GOOGLE_CLOUD_LOCATION` | `global` |
| Base URL | `ANTHROPIC_GOOGLE_CLOUD_BASE_URL` | Derived from the project, location, and workspace ID |

Leave the location at `global`. The location is separate from where inference runs, so for US-only inference, set `inference_geo: "us"` on each request, as described in [Data residency](https://platform.claude.com/docs/en/manage-claude/data-residency#inference-geo).

The `ant` CLI takes the same settings as flags:

* **Project ID:** `--google-cloud-project`
* **Workspace ID:** `--google-cloud-workspace-id`
* **Location:** `--google-cloud-location`
* **Base URL:** `--google-cloud-base-url`

The CLI uses Claude Models on Google Cloud (Anthropic managed) when the project, workspace ID, or location is set. Setting `GOOGLE_CLOUD_PROJECT`, the base URL, or both isn’t enough.

## Authentication

Each request to Claude Models on Google Cloud (Anthropic managed) carries a Google OAuth 2.0 access token in an `Authorization: Bearer` header. The token has the `https://www.googleapis.com/auth/cloud-platform` scope.

Google Cloud handles access. Its gateway at `claude.googleapis.com` does the following for each request:

1. Checks your Google Cloud credentials.
2. Checks that the caller holds the IAM permission that the request needs. If the caller doesn’t, Google Cloud returns an HTTP 403 error.
3. Forwards the request to Anthropic. Anthropic validates the request.

To grant permissions, see [IAM roles](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles).

The SDK client gets the token from [Application Default Credentials](https://cloud.google.com/docs/authentication/application-default-credentials) (ADC). Any credential source that ADC supports works:

* **Local development:** Run `gcloud auth application-default login`.
* **On Google Cloud:** The client automatically uses the service account attached to the workload, for example on Compute Engine, GKE, or Cloud Run.
* **A service account key file:** Set `GOOGLE_APPLICATION_CREDENTIALS` to its path.
* **Workload Identity Federation and service account impersonation:** Configure them as you would for any Google Cloud API.

Check that ADC is working:

```bash CLI
gcloud auth application-default print-access-token
```

Claude Models on Google Cloud (Anthropic managed) doesn’t use API keys. In the Claude Console, you can’t create API keys for the Anthropic organization that setup creates. The SDK client for Claude Models on Google Cloud (Anthropic managed) ignores these environment variables:

* `ANTHROPIC_API_KEY`
* `ANTHROPIC_AUTH_TOKEN`
* `ANTHROPIC_BASE_URL`

### Credential precedence

The SDK client for Claude Models on Google Cloud (Anthropic managed) checks for credentials in the following order. The client uses the first one it finds:

1. A token provider that you pass as `token_provider` (typescript: `bearerTokenProvider`; csharp: `GoogleCloudClientOptions.TokenProvider`; go: `TokenSource`; java: `.bearerTokenSupplier()`; php: `tokenProvider`; rust: `Auth::token_provider()`) when you create the client. It’s a function or token source that returns an access token. The client asks it for a token on every request. Caching and refreshing the token are up to you.
2. A Google credentials object that you pass as `credentials` (typescript: `googleAuth`; csharp: `GoogleCloudClientOptions.GoogleCredential`; java: `.googleCredentials()`; php: `googleCredentials`; ruby: `google_credentials`; rust: `.auth(credentials)`) when you create the client. The Go SDK doesn’t have this option.
3. Application Default Credentials.

Go and Java differ from the other SDKs:

* **Go:** For option 1, the client takes an `oauth2.TokenSource`. It caches the token until the token expires.
* **Java:** Use `GoogleCloudBackend.fromEnv()` to read Application Default Credentials and the environment variables in [Project, location, and workspace resolution](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#project-location-and-workspace-resolution).

The client has no environment variable of its own for the credential. Use ADC’s `GOOGLE_APPLICATION_CREDENTIALS` instead.

If your requests go through a proxy that attaches the token for you, set `skip_auth` (typescript, php: `skipAuth`; go: `SkipAuth`; java: `.skipAuth()`; csharp: `GoogleCloudClientOptions.SkipAuth`; rust: `.auth(Auth::None)`). The client then sends no `Authorization` header. You can’t combine this setting with the preceding credential options.

When the `ant` CLI uses Claude Models on Google Cloud (Anthropic managed), it always gets the token from Application Default Credentials. It takes no token provider, credentials object, or setting to skip authentication.

Before you use `ant` with Claude Models on Google Cloud (Anthropic managed), make sure none of these is set:

* An API key

* An authentication token

* A [configuration profile](https://platform.claude.com/docs/en/manage-claude/wif-reference#profile-configuration-file) named by `--profile` or `ANTHROPIC_PROFILE`

* Any of Anthropic’s federation variables:

  * `ANTHROPIC_FEDERATION_RULE_ID`
  * `ANTHROPIC_ORGANIZATION_ID`
  * `ANTHROPIC_SERVICE_ACCOUNT_ID`
  * `ANTHROPIC_IDENTITY_TOKEN`
  * `ANTHROPIC_IDENTITY_TOKEN_FILE`

If one is set, the CLI can use it instead of the Google Cloud settings from [Find your workspace ID](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#find-your-workspace-id). The CLI can also stop with an error. For example, it stops if only some of the federation variables are set or the profile doesn’t exist. When more than one credential is set, the CLI prints a note naming the one it uses.

Also leave `ANTHROPIC_WORKSPACE_ID` and the `--workspace-id` flag unset. The CLI still sends that value as an `anthropic-workspace-id` header. Requests to Claude Models on Google Cloud (Anthropic managed) must not carry that header. Set the workspace with `--google-cloud-workspace-id` or `ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID` instead.

Like the SDK client, the CLI doesn’t send requests for Claude Models on Google Cloud (Anthropic managed) to `--base-url` or `ANTHROPIC_BASE_URL`.

## Feature support

The following sections list features that are available on Claude Models on Google Cloud (Anthropic managed):

* **[Messages API features](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#messages-api-features):** Model capabilities, tools, context management, files, and skills
* **[Claude Managed Agents features](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#claude-managed-agents):** Agents, sessions, sandboxes, and scheduled deployments
* **[Claude Code](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#claude-code):** Setup and feature availability
* **[Administration and compliance](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#administration-and-compliance):** Workspaces, user profiles, reporting and compliance APIs, encryption keys, and data handling options

For features that aren’t supported, see the [Features not supported](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#features-not-supported) section. If none of these sections lists a feature that you need, ask your Anthropic account representative whether it’s available.

To check which models support a feature, see the **Availability** section of the feature’s page.

### Messages API features

The [Messages API](https://platform.claude.com/docs/en/api/messages/create), the [Models API](https://platform.claude.com/docs/en/api/models/list), and the following features are available on Claude Models on Google Cloud (Anthropic managed):

* [Advisor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool) (Beta)
* [Agent Skills](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)
  * [Custom Skills](https://platform.claude.com/docs/en/build-with-claude/skills-guide#managing-custom-skills)
  * [Pre-built Agent Skills](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview#pre-built-agent-skills)
* [Bash tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/bash-tool)
* [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing)
* [Browser and computer use SDK toolsets](https://platform.claude.com/docs/en/agents-and-tools/tool-use/browser-use-sdk) (Beta)
* [Browser use tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/browser-use-tool)
* [Citations](https://platform.claude.com/docs/en/build-with-claude/citations)
* [Classifier refusals](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback)
  * [Client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) (Beta)
  * [Fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) (Beta)
  * [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) (Beta)
* [Code execution tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool)
* [Computer use tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool)
* [Context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing) (Beta)
* [Custom tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools)
  * [Async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools)
* [Data residency](https://platform.claude.com/docs/en/manage-claude/data-residency)
* [Effort](https://platform.claude.com/docs/en/build-with-claude/effort)
  * [Per-message effort](https://platform.claude.com/docs/en/build-with-claude/effort-per-message) (Beta)
* [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) (Beta)
  * [Enterprise Frontier Safeguards for customer traffic](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms) (Beta)
  * [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api) (Beta)
* [Fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode)
* [Files API](https://platform.claude.com/docs/en/build-with-claude/files)
* [Forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use)
* [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector) (Beta)
  * [Client-side MCP helpers](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector#client-side-mcp-helpers) (Beta)
* [Memory tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/memory-tool)
  * [Memory tool helpers](https://platform.claude.com/docs/en/agents-and-tools/tool-use/memory-tool#implement-the-memory-handler) (Beta)
* [Message streaming](https://platform.claude.com/docs/en/build-with-claude/streaming)
  * [Fine-grained tool streaming](https://platform.claude.com/docs/en/agents-and-tools/tool-use/fine-grained-tool-streaming)
* [Message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads) (Beta)
* [Mid-conversation system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages)
  * [Mid-conversation tool changes](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#mid-conversation-tool-changes) (Beta)
  * [Turn-scoped system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#turn-scoped-system-messages) (Beta)
* [Multilingual support](https://platform.claude.com/docs/en/build-with-claude/multilingual-support)
* [On-demand compaction](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand) (Beta)
  * [Tool runner compaction helper](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand#compact-in-a-loop) (Beta)
* [OpenTelemetry](https://platform.claude.com/docs/en/manage-claude/opentelemetry)
  * [API tracing](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api)
  * [SDK tracing](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk)
* [Parallel tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/parallel-tool-use)
* [PDF support](https://platform.claude.com/docs/en/build-with-claude/pdf-support)
* [Programmatic tool calling](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling)
* [Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching)
  * [1-hour duration](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#1-hour-cache-duration)
  * [5-minute duration (default)](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#how-prompt-caching-works)
  * [Automatic caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#automatic-caching)
  * [Cache diagnostics](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics)
  * [Explicit cache breakpoints](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#explicit-cache-breakpoints)
* [Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption) (Beta)
* [SDK middleware](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware)
* [Search results](https://platform.claude.com/docs/en/build-with-claude/search-results)
* [Streaming refusals](https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/handle-streaming-refusals)
* [Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)
  * [Strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use)
  * [Typed structured output helpers](https://platform.claude.com/docs/en/build-with-claude/structured-outputs#usage)
* [Task budgets](https://platform.claude.com/docs/en/build-with-claude/task-budgets) (Beta)
* [Text editor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/text-editor-tool)
* [Thinking](https://platform.claude.com/docs/en/build-with-claude/thinking)
  * [Adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive)
  * [Extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking)
  * [Interleaved thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/interleaved)
  * [Preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking)
  * [Progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates) (Beta)
  * [Thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles) (Beta)
  * [Turning off thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/turn-off)
* [Threshold compaction](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold) (Beta)
* [Token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting)
* [Tool runner](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner) (Beta)
* [Tool search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool)
* [Vision (images)](https://platform.claude.com/docs/en/build-with-claude/vision)
* [Web domain restrictions](https://platform.claude.com/docs/en/managed-agents/tools-web-restrictions)
* [Web fetch tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-fetch-tool)
  * [Dynamic filtering](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-fetch-tool#dynamic-filtering)
* [Web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool)
  * [Dynamic filtering](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool#dynamic-filtering)

### Claude Managed Agents

[Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) is available through Claude Models on Google Cloud (Anthropic managed), including [sessions](https://platform.claude.com/docs/en/managed-agents/sessions) and the following features:

* [Agent configurations](https://platform.claude.com/docs/en/managed-agents/agent-setup) (Beta)
* [Async tools in Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/async-tools) (Beta)
* [Cloud sandboxes](https://platform.claude.com/docs/en/managed-agents/environments) (Beta)
* [Event deltas](https://platform.claude.com/docs/en/managed-agents/event-deltas) (Beta)
* [GitHub access](https://platform.claude.com/docs/en/managed-agents/github) (Beta)
* [Memory stores](https://platform.claude.com/docs/en/managed-agents/memory) (Beta)
* [Multiagent orchestration](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration) (Beta)
  * [Dynamic workflows](https://platform.claude.com/docs/en/managed-agents/workflow-runs) (Beta)
  * [Session threads](https://platform.claude.com/docs/en/managed-agents/session-threads) (Beta)
* [Outcomes](https://platform.claude.com/docs/en/managed-agents/define-outcomes) (Beta)
* [Permission policies](https://platform.claude.com/docs/en/managed-agents/permission-policies) (Beta)
* [Scheduled deployments](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments) (Beta)
* [Self-hosted sandboxes](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes) (Beta)
* [Session budgets](https://platform.claude.com/docs/en/managed-agents/budgets) (Beta)
* [Vaults](https://platform.claude.com/docs/en/managed-agents/vaults) (Beta)

Some [Messages API features](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#messages-api-features), such as the Files API and the MCP connector, also work with Claude Managed Agents. For details, see the **Availability** section of the feature’s page.

If you plan to use self-hosted sandboxes, read the entries on memory stores and workers in the [Features not supported](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#features-not-supported) section.

#### When you revoke access

Access is checked when a session or a deployment is created, not while it runs:

* **Running sessions keep running.** If you revoke Google Cloud access from the identity that created a session, the session doesn’t stop.
* **Scheduled deployments keep running.** A deployment doesn’t re-check its creator’s access on each scheduled run. To stop it, pause, update, or archive it.

To stop a running session, follow these steps:

1. Send the session a [`user.interrupt` event](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#interrupt-the-agent). Don’t send a `user.message` event after it.
2. Wait until the session’s status is `idle`.
3. If you no longer need the session, archive or delete it.

When you remove a user or rotate a service account, review the sessions and deployments that identity created.

### Claude Code

You can use Claude Code with your Google Cloud project. For setup steps and feature availability, see [Claude Code with Claude Models on Google Cloud (Anthropic managed)](https://code.claude.com/docs/en/claude-models-on-google-cloud-anthropic-managed).

### Administration and compliance

The following are also available on Claude Models on Google Cloud (Anthropic managed):

* [Workspaces](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#workspaces), in the Claude Console and through the [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api#cloud-platforms)
* [User profiles for end-customer attribution](https://platform.claude.com/docs/en/manage-claude/user-profiles)
* [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api) (beta)
* [Usage and Cost API](https://platform.claude.com/docs/en/manage-claude/usage-cost-api) (legacy), usage endpoint only
* [Rate Limits API](https://platform.claude.com/docs/en/manage-claude/rate-limits-api), for reading limits
* [Organization and workspace spend limits](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#spend-limits) in the Claude Console
* [Compliance API setting](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#compliance-api) in the Claude Console
* [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) through the API (see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access))
* [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api?cloud=gcp#get-access) (beta)
* [Customer-managed encryption keys](https://platform.claude.com/docs/en/manage-claude/cmek) (CMEK), with Google Cloud KMS keys
* [Zero data retention](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#data-retention) (ZDR), on request
* [HIPAA readiness](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#hipaa-readiness)

The workspace, usage, cost, and rate limit endpoints, the Activity Feed, and the Safety Cases API use the [base URL without the workspace](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#making-requests). Of the three predefined [IAM roles](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles), only `roles/claude.admin` allows the usage, cost, and Safety Cases API calls.

#### Compliance API

While the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) is off, it doesn’t record activity events. You can’t recover those events later. For what else the setting changes, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access).

To change the Compliance API setting for the Anthropic organization that setup creates, follow these steps:

1. [Open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console).
2. Go to [Compliance in the Claude Console](https://platform.claude.com/data-controls/compliance) (`platform.claude.com/data-controls/compliance`).
3. Use the **Compliance API** toggle.

#### Customer-managed encryption keys

To use your own Google Cloud KMS key with the Anthropic organization that setup creates, follow these steps:

1. Contact your Anthropic account representative to turn on CMEK for the organization. For details, see [Who can use CMEK](https://platform.claude.com/docs/en/manage-claude/cmek#availability).
2. [Open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console).
3. Follow [Set up CMEK with Google Cloud KMS](https://platform.claude.com/docs/en/manage-claude/cmek-google-cloud-kms) to create, add, verify, and attach the key. For the steps in the Claude Console, use that page’s **Claude Platform** tab.

#### HIPAA readiness

HIPAA readiness is available on Claude Models on Google Cloud (Anthropic managed). To enable it in the Claude Console, you need the following:

* **Negotiated pricing:** Your organization needs active negotiated pricing with Anthropic. After your pricing takes effect, the **HIPAA compliance** card in the Claude Console can take a day or more to appear.
* **An organization without ZDR:** If your organization has a zero data retention (ZDR) arrangement, set up a separate organization in another Google Cloud project. The separate organization also needs active negotiated pricing with Anthropic.
* **The `roles/claude.admin` role:** [Open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console) with this role.

If your organization doesn’t meet these requirements or the **HIPAA compliance** card still doesn’t appear, contact your Anthropic account representative or the [Anthropic sales team](https://claude.com/contact-sales).

HIPAA readiness applies to your whole organization, and it doesn’t carry over from another Anthropic organization. Before you enable it, check the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) and [What HIPAA readiness does not cover](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#what-hipaa-readiness-does-not-cover). For requirements, covered features, and what to confirm with your Anthropic account representative, see the [HIPAA Implementation Guide](https://trust.anthropic.com/resources).

<Warning>
  After you enable HIPAA readiness for your organization, the configuration is permanent. An administrator can’t disable it.
</Warning>

To accept Anthropic’s Business Associate Agreement (BAA), follow the steps in [Enable in the Console (standard BAA)](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#enable-in-the-console-standard-baa).

When you accept, Anthropic emails a record of your acceptance to the email address entered during [account setup](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#set-up-your-account). Keep the following in mind:

* **A copy for a second address:** Before you accept, you can enter one more address in the same domain as the account setup address. If the account setup address uses a public email provider, you can’t add a second address.
* **Customer-managed encryption keys:** If any workspace has a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek), Anthropic might not email the record. After you accept, download the BAA from the card instead.

### Access to beta features

Some beta features are open only to selected organizations. To use one, the Anthropic organization that setup creates needs its own access.

### Features not supported

The following aren’t supported on Claude Models on Google Cloud (Anthropic managed):

* **API keys, including Admin API keys:** Authenticate with [Google Cloud credentials](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#authentication) instead.
* **Signing in with Claude (beta):** To support [signing in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude), create your app in an organization on the first-party Claude API instead.
* **MCP tunnels:** [MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/overview) aren’t available on Claude Models on Google Cloud (Anthropic managed).
* **[Memory stores in self-hosted sandboxes](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-memory):** On Claude Models on Google Cloud (Anthropic managed), memory stores aren’t supported in self-hosted sandboxes. To use them, run the session in a [cloud environment](https://platform.claude.com/docs/en/managed-agents/environments).
* **Pre-built self-hosted sandbox workers:** The [self-hosted workers](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-workers) in the `ant` CLI and in the Python, TypeScript, and Go SDKs don’t support Claude Models on Google Cloud (Anthropic managed). Instead, implement your own worker that calls the [Environments Work endpoints](https://platform.claude.com/docs/en/api/beta/environments/work) directly. For the roles and permissions your worker needs, see [IAM permissions for environments](https://platform.claude.com/docs/en/api/claude-models-on-google-cloud-anthropic-managed-iam-permissions#environments).
* **Linked billing (beta):** [Linked billing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing) isn’t available on Claude Models on Google Cloud (Anthropic managed).
* **Workload authorization grants (beta):** [Workload authorization grants](https://platform.claude.com/docs/en/managed-agents/workload-authorization-grants) aren’t available on Claude Models on Google Cloud (Anthropic managed).

### Context window

Context window sizes on Claude Models on Google Cloud (Anthropic managed) are the same as on the Claude API. For each model’s limit, see [Context windows](https://platform.claude.com/docs/en/build-with-claude/context-windows).

## Billing, rate limits, and logging

### Rate limits

Anthropic manages rate limits for Claude Models on Google Cloud (Anthropic managed). For how rate limits are measured and reported, see [Rate limits](https://platform.claude.com/docs/en/api/rate-limits).

Claude Models on Google Cloud (Anthropic managed) is also subject to [ramp limits](https://platform.claude.com/docs/en/api/rate-limits#ramp-limits), which cap how fast your Anthropic organization’s token usage on a model can grow.

To see your organization’s rate limits, [open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console) and go to [Rate limits in the Claude Console](https://platform.claude.com/spending/rate-limits) (`platform.claude.com/spending/rate-limits`). The badge on that page shows **Custom tier** for every organization on Claude Models on Google Cloud (Anthropic managed), whatever its [usage tier](https://platform.claude.com/docs/en/api/rate-limits#about-rate-limits).

To read your limits from code, use the [Rate Limits API](https://platform.claude.com/docs/en/manage-claude/rate-limits-api).

To request higher limits, use the form in the Claude Console:

1. On the **Rate limits** page, click **Request higher limits**.

   <Frame caption="The button is at the top right of the Rate limits page.">
     ![Header of the Rate limits page in the Claude Console, with a Custom tier badge and the Request higher limits button.](https://platform.claude.com/docs/images/rate-limits/request-higher-limits-button.png)
   </Frame>

2. Fill in every field. Rough estimates are fine for the numbers:

   * In **Which models?**, choose the models that need higher limits.
   * Under **Peak tokens per minute**, enter your peak **Input** and **Output** tokens (not daily totals). In **Input**, leave out tokens read from the cache. For most models, they don’t count toward input-token limits (see [Cache-aware ITPM](https://platform.claude.com/docs/en/api/rate-limits#cache-aware-itpm)). The numbers apply to each model you chose. If a model needs different numbers, add them in the next field.
   * In **What are you building, and why do you need higher limits?**, describe your use case and the reason you need higher limits. If you need a higher [monthly spend cap](https://platform.claude.com/docs/en/api/rate-limits#spend-limits), say so here.
   * In **Expected monthly spend**, enter a whole number of US dollars.
   * In **Contact email**, enter one email address for the reply.

   <Frame caption="The form, with an example request.">
     ![Request higher limits form with fields for models, peak tokens per minute, reason, monthly spend, and contact email.](https://platform.claude.com/docs/images/rate-limits/request-higher-limits-form.png)
   </Frame>

3. Click **Send request**.

Anthropic Support reviews your request and replies to the contact email address. Your organization can send one request every 24 hours.

Your organization can’t use the form if it has HIPAA readiness enabled, a zero data retention (ZDR) arrangement, or [customer-managed encryption keys (CMEK) turned on](https://platform.claude.com/docs/en/manage-claude/cmek#availability). The page shows **Contact sales**, or the form shows an error when you send the request. Contact your Anthropic account representative or [contact sales](https://claude.com/contact-sales) instead.

Any other organization can also contact its account representative or sales.

### Billing

Claude Models on Google Cloud (Anthropic managed) bills through Google Cloud Marketplace. Anthropic meters your usage. It reports the usage to Google Cloud in Claude Consumption Units. One Claude Consumption Unit is $0.01 USD. The charges appear on your Google Cloud bill. Anthropic doesn’t send a separate invoice.

View usage and cost data on the **Usage** and **Cost** pages in the [Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console), or query it with the [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api).

If you have a Google Cloud spend commitment, usage counts toward it the way other Marketplace purchases do.

### Spend limits

The Start, Build, and Scale usage tiers each carry a [monthly spend cap](https://platform.claude.com/docs/en/api/rate-limits#spend-limits). At the cap, API usage pauses until the next month, as [Reaching your spend cap](https://platform.claude.com/docs/en/api/rate-limits#reaching-your-spend-cap) describes. To raise the cap or restore access sooner, [request higher limits](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#rate-limits).

To see your tier’s cap or set lower limits, [open the Claude Console](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console) and go to [Spend limits in the Claude Console](https://platform.claude.com/spending/spend-limits) (`platform.claude.com/spending/spend-limits`). A limit needs at least one recipient for spend limit emails, which the Claude Console asks for if you haven’t added one. The limit to set depends on whose spend you want to restrict:

* **Your organization:** Set **Monthly spend limit**, as [Setting your own spend limit](https://platform.claude.com/docs/en/api/rate-limits#setting-your-own-spend-limit) describes. Until you do, it shows your tier’s cap, or **No limit set** if your tier has none.
* **One workspace:** Set a limit for any workspace except the Default Workspace, as [Setting workspace limits](https://platform.claude.com/docs/en/manage-claude/workspaces#setting-workspace-limits) describes.
* **One team:** Give the team [its own Google Cloud project](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#workspaces) and set a limit for that project’s Anthropic organization. A workspace limit alone isn’t enough, because IAM roles granted on the project let the team use every workspace in it.

At a limit you set, requests return the [spend limit error](https://platform.claude.com/docs/en/api/rate-limits#setting-your-own-spend-limit). Spend is counted at list prices, before discounts. Recent usage can take a few hours to count, so requests can keep succeeding for a while after you pass the cap or a limit. You pay for that usage too.

### Data retention

Anthropic is the data processor for Claude Models on Google Cloud (Anthropic managed). Some supporting services, such as Anthropic’s trust and safety systems, process data outside Google Cloud.

Claude Models on Google Cloud (Anthropic managed) follows the same [data retention policy](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention) as the Claude API, including its model-specific requirements.

To request zero data retention (ZDR), contact your Anthropic account representative. A ZDR arrangement on another Anthropic organization doesn’t carry over to your organization for Claude Models on Google Cloud (Anthropic managed).

A ZDR arrangement might not apply to every model. [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), including Claude Opus 5.6, require 30-day data retention unless your organization qualifies to use them under ZDR. Ask your account representative whether you qualify. If you don’t qualify, keep workloads that need ZDR on a model without this requirement, or see the [other ways to use a Covered Model](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements).

### Monitoring and logging

[Cloud Audit Logs](https://cloud.google.com/logging/docs/audit) records API activity for Claude Models on Google Cloud (Anthropic managed) in your project. The entries appear under the `claude.googleapis.com` service. They cover only requests that pass through that service. They show when someone opens the Claude Console (in the Admin Activity logs), but they can miss what happens after that. To record changes made in the Claude Console, [turn on the Compliance API](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#compliance-api) and read its [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed).

Each API route belongs to one of two log types:

* **Data Access logs:** These cover most routes, including messages, batches, files, skills, models, and Claude Managed Agents resources such as credential vaults. These logs are off by default.
* **Admin Activity logs:** These cover the encryption key routes and some other [organization-level routes](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles) that the IAM permissions page doesn’t list. Admin Activity logs are always on.

To keep a record of requests, [turn on Data Access logs](https://docs.cloud.google.com/logging/docs/audit/configure-data-access) for `claude.googleapis.com` in your project’s audit log settings. Select all the Data Access log types, because different routes use different ones.

For audit log types by route, see [IAM permissions for Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/api/claude-models-on-google-cloud-anthropic-managed-iam-permissions).

#### Request IDs

Successful responses from Claude Models on Google Cloud (Anthropic managed) carry the [`request-id`](https://platform.claude.com/docs/en/api/errors#request-id) header.

## Moving from an existing Anthropic organization

You can’t convert an existing Anthropic organization into an organization for Claude Models on Google Cloud (Anthropic managed). That includes an organization you use with the Claude API directly.

Plan the move as a cutover to a new organization:

* **Create the new organization first.** Follow [Set up your account](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#set-up-your-account).
* **Recreate access and configuration.** API keys, workspaces, and Claude Console settings don’t carry over. Grant [IAM roles](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles) on the project instead of creating API keys. To recreate your workspaces, see [Workspaces](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#workspaces). For ZDR arrangements, see [Data retention](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#data-retention).
* **Plan for stored resources.** Files, skills, batches, and Claude Managed Agents resources stay in the existing organization.
* **Update your integration.** For what changes and what stays the same, see [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#making-requests). To check the features that your code uses, see the [Feature support](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#feature-support) section.
* **Cut over on your own schedule.** The two organizations are independent and can serve traffic in parallel. You can move workloads gradually. The existing organization keeps its current billing. Before you shift production traffic, check the [rate limits for Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#rate-limits).

## Migrating from Claude Models on Google Cloud (Google managed)

To move to Claude Models on Google Cloud (Anthropic managed), complete the following steps. Before you move workloads that rely on a ZDR arrangement, see [Data retention](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#data-retention). For what changes when you move, see [How the two Google Cloud offerings differ](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/overview#how-the-two-google-cloud-offerings-differ).

<Steps>
  <Step title="Set up your account">
    Complete every step in [Set up your account](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#set-up-your-account).
  </Step>

  <Step title="Set up access">
    Grant `roles/claude.user` to each identity that calls Claude Models on Google Cloud (Anthropic managed). Set your project and workspace ID as environment variables. For both, see [Before making API calls](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#before-making-api-calls).
  </Step>

  <Step title="Install the SDK package">
    Install the package that provides the client for Claude Models on Google Cloud (Anthropic managed). See [Install an SDK](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#install-an-sdk).
  </Step>

  <Step title="Replace the import and the client">
    Change the code that imports and creates your client. Use `AnthropicGoogleCloud` (csharp: `AnthropicGoogleCloudClient`; go: `googlecloud.NewClient()`; java: `GoogleCloudBackend`; php: `Anthropic\GoogleCloud\Client`; ruby: `Anthropic::GoogleCloudClient`; rust: `google_cloud::Client`) in place of `AnthropicVertex` (csharp: `AnthropicVertexClient`; go: `vertex.WithGoogleAuth()`; java: `VertexBackend`; php: `Anthropic\Vertex\Client`; ruby: `Anthropic::VertexClient`; rust: `vertex::ClientBuilder`). In a cURL request, change the URL, the headers, and the body. Your current code creates a client for Claude Models on Google Cloud (Google managed). For example, the following code creates that client with the global endpoint:

    <CodeGroup exclude="shell:CLI">
      ```bash cURL
      curl https://aiplatform.googleapis.com/v1/projects/MY_PROJECT_ID/locations/global/publishers/anthropic/models/claude-opus-5-6:rawPredict \
        -H "Authorization: Bearer $(gcloud auth print-access-token)" \
        -H "Content-Type: application/json" \
        -d '{
          "anthropic_version": "2026-10-21",
          "messages": [{"role": "user", "content": "Hey Claude!"}],
          "max_tokens": 1024
        }'
      ```

      <CodeGroupItem language="CLI">
        The `ant` CLI doesn’t support Claude Models on Google Cloud (Google managed).
      </CodeGroupItem>

      ```python Python
      from anthropic import AnthropicVertex

      project_id = "MY_PROJECT_ID"
      region = "global"

      client = AnthropicVertex(project_id=project_id, region=region)
      ```

      ```typescript TypeScript
      import { AnthropicVertex } from "@anthropic-ai/vertex-sdk";

      const projectId = "MY_PROJECT_ID";
      const region = "global";

      const client = new AnthropicVertex({
        projectId,
        region
      });
      ```

      ```csharp C#
      using Anthropic.Vertex;

      var projectId = "MY_PROJECT_ID";
      var region = "global";

      var client = new AnthropicVertexClient(new AnthropicVertexCredentials(region, projectId));
      ```

      ```go Go
      import (
      	"context"

      	"github.com/anthropics/anthropic-sdk-go/v2"
      	"github.com/anthropics/anthropic-sdk-go/v2/vertex"
      )
      // ...
      	// Uses default Google Cloud credentials
      	client := anthropic.NewClient(
      		vertex.WithGoogleAuth(context.Background(), "global", "MY_PROJECT_ID"),
      	)
      ```

      ```java Java
      import com.anthropic.client.AnthropicClient;
      import com.anthropic.client.okhttp.AnthropicOkHttpClient;
      import com.anthropic.vertex.backends.VertexBackend;
      import com.google.auth.oauth2.GoogleCredentials;

      void main() throws Exception {
          AnthropicClient client = AnthropicOkHttpClient.builder()
              .backend(
                  VertexBackend.builder()
                      .googleCredentials(GoogleCredentials.getApplicationDefault())
                      .region("global")
                      .project("MY_PROJECT_ID")
                      .build()
              )
              .build();
      }
      ```

      ```php PHP
      use Anthropic\Vertex;

      $client = Vertex\Client::fromEnvironment(
          region: 'global',
          projectId: 'MY_PROJECT_ID',
      );
      ```

      ```ruby Ruby
      require "anthropic"

      client = Anthropic::VertexClient.new(
        region: "global",
        project_id: "MY_PROJECT_ID"
      )
      ```

      ```rust Rust
      use anthropic::platforms::vertex;

      let client = vertex::ClientBuilder::from_env()
          .region("global")
          .project("MY_PROJECT_ID")
          .build()?;
      ```
    </CodeGroup>

    The following code creates the client for Claude Models on Google Cloud (Anthropic managed):

    <CodeGroup>
      ```bash cURL
      curl "https://claude.googleapis.com/v1/projects/$ANTHROPIC_GOOGLE_CLOUD_PROJECT/locations/global/workspaces/$ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID/invoke/v1/messages" \
        -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" \
        -H "content-type: application/json" \
        -H "anthropic-version: 2026-10-21" \
        -d '{
          "model": "claude-opus-5-6",
          "max_tokens": 1024,
          "messages": [
            {"role": "user", "content": "Hello, Claude"}
          ]
        }'
      ```

      ```bash CLI
      ant messages create \
        --model claude-opus-5-6 \
        --max-tokens 1024 \
        --message '{role: user, content: "Hello, Claude"}'
      ```

      ```python Python
      from anthropic import AnthropicGoogleCloud

      client = AnthropicGoogleCloud()
      ```

      ```typescript TypeScript
      import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

      const client = new AnthropicGoogleCloud();
      ```

      ```csharp C#
      using Anthropic.GoogleCloud;

      var client = new AnthropicGoogleCloudClient();
      ```

      ```go Go
      import (
      	"context"

      	"github.com/anthropics/anthropic-sdk-go/v2"
      	"github.com/anthropics/anthropic-sdk-go/v2/googlecloud"
      )
      // ...
      	client, err := googlecloud.NewClient(context.Background(), googlecloud.ClientConfig{})
      	if err != nil {
      		panic(err)
      	}
      ```

      ```java Java
      import com.anthropic.client.AnthropicClient;
      import com.anthropic.client.okhttp.AnthropicOkHttpClient;
      import com.anthropic.googlecloud.backends.GoogleCloudBackend;

      void main() {
          AnthropicClient client = AnthropicOkHttpClient.builder()
              .backend(GoogleCloudBackend.fromEnv())
              .build();
      }
      ```

      ```php PHP
      use Anthropic\GoogleCloud\Client;

      $client = new Client();
      ```

      ```ruby Ruby
      require "anthropic"

      client = Anthropic::GoogleCloudClient.new
      ```

      ```rust Rust
      use anthropic::platforms::google_cloud;

      let client = google_cloud::Client::from_env()?;
      ```
    </CodeGroup>

    The new client reads your project and workspace ID from the environment variables you set in [Find your workspace ID](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#find-your-workspace-id). You don’t pass them when you create the client. Your Messages API calls stay as they are, except for the model IDs and features in the next step.
  </Step>

  <Step title="Check model IDs and features">
    * **Model IDs:** If you use a model earlier than Claude 4.6, replace the `@` before the snapshot date in its ID with a hyphen. For example, `claude-haiku-4-5@20251001` becomes `claude-haiku-4-5-20251001`. For the models and their IDs, see [API model IDs](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#api-model-ids).
    * **Features:** Check [Feature support](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#feature-support) for each feature your code uses.
    * **Location:** If you use a multi-region or regional endpoint today, check which location Claude Models on Google Cloud (Anthropic managed) uses. See [Project, location, and workspace resolution](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#project-location-and-workspace-resolution).
  </Step>

  <Step title="Run a test request">
    Run the request in [Making requests](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#making-requests) to check that your setup works. Then run your own code. If a call fails with a permission error, see [Troubleshooting account setup](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#troubleshooting-account-setup). Before you move production traffic, check the [rate limits for Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#rate-limits).
  </Step>
</Steps>

## Support

[Google Cloud Support](https://cloud.google.com/support) handles your Google Cloud account, access, and billing. [Anthropic Support](https://support.claude.com/en/articles/9015913-how-to-get-support) handles Claude itself, including models, API errors, and rate limits. To request higher limits, see the [rate limits for Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#rate-limits).

## Next steps

<CardGroup cols={2}>
  <Card title="Features overview" icon="stack" href="https://platform.claude.com/docs/en/build-with-claude/overview">
    Explore Claude’s features.
  </Card>

  <Card title="IAM permissions" icon="lock" href="https://platform.claude.com/docs/en/api/claude-models-on-google-cloud-anthropic-managed-iam-permissions">
    Look up permissions, roles, and audit log types.
  </Card>

  <Card title="Model deprecations" icon="arrow-clockwise" href="https://platform.claude.com/docs/en/about-claude/model-deprecations">
    As safer and more capable models launch, Anthropic regularly retires older ones. See all API deprecations, along with recommended replacements.
  </Card>

  <Card title="Google Cloud Marketplace" icon="coins" href="https://console.cloud.google.com/marketplace">
    Manage your subscription and billing.
  </Card>
</CardGroup>
