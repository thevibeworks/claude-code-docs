---
title: Set up a customer's own bucket and key
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up
description: Connect a bucket and key that your customer holds, and link a workspace with Enterprise Frontier Safeguards to that customer.
---

When a customer holds their own bucket with [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms), you register their <Where bucket="s3" label="Amazon S3">Amazon S3</Where> <Where bucket="gcs" label="Google Cloud Storage">Google Cloud Storage</Where> bucket, and they create it and any key. Then, you link a workspace to them.

## Prerequisites

You need:

* **Platform:** Claude Platform. For other platforms, start from [EFS availability](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#availability).
* **Approved user profile:** You [onboarded the customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard), and Anthropic approved their user profile.
* **Access:** You [checked your organization’s access](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#anthropic-setup) to EFS and, if you register a customer’s key, to customer-managed keys.
* **Role:** Organization Admin.
* **Bucket details:** From your customer, a new bucket name, its region, and their <Where bucket="s3" label="Amazon S3">AWS account ID</Where> <Where bucket="gcs" label="Google Cloud Storage">Google Cloud project number and project ID</Where>.

<Where bucket="s3" label="Amazon S3">

Before your customer picks a region, send them the [supported AWS regions](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude#create-the-bucket) and the check for an [AWS organization policy that blocks Anthropic](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude#if-an-aws-organization-policy-blocks-anthropic).

</Where>

<Where bucket="gcs" label="Google Cloud Storage">

Before your customer picks a region, send them the [supported Cloud Storage regions](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs#supported-regions) and the [organization policies to check](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs#check-your-policies).

</Where>

<Where method="api" label="Admin API">

The calls are those in the [Admin API steps for customer-owned storage](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api), with the settings on this page. Use a credential from <Where bucket="s3" label="Amazon S3">[Authenticate your requests](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-authenticate)</Where> <Where bucket="gcs" label="Google Cloud Storage">[Authenticate your Cloud Storage requests](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs\&method=api#gcs-api-authenticate)</Where>, not the one for [onboarding calls](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#credentials). A Console Admin API key can register the bucket, but it can’t attach storage or create a workspace with storage attached.

</Where>

## 1. Connect the customer’s bucket

<Warning>
  Set the customer’s user profile when you connect the bucket. You can’t add it later, and without it, other customers’ data can end up in the bucket.
</Warning>

Before you connect the bucket, read [what your customer can see](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket#what-your-customer-can-see). During the beta, talk to your Anthropic account team before you attach a customer’s bucket or register their key. The attach can affect whether Transcripts and Safety Cases arrive in your organization’s buckets, including your own.

<Where method="console" label="Claude Console">

With **Organization** selected at the top of the Claude Console’s [Data retention](https://platform.claude.com/data-controls/retention) page, follow **Connect storage** under **Storage destinations**. For a customer’s bucket, the dialog box needs two more things:

* Select **Use this storage destination exclusively for one of your customers** and their user profile. If the checkbox doesn’t appear, cancel and [register the bucket with the Admin API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#api-register).
* At <Where bucket="s3" label="Amazon S3">**Create in AWS**</Where> <Where bucket="gcs" label="Google Cloud Storage">**Create in Google Cloud**</Where>, give your customer what the step shows.

</Where>

<Where method="api" label="Admin API">

Call `POST /v1/organizations/external_storage` and set `user_profile_id` (java: `userProfileId`; php: `userProfileID`; csharp, go: `UserProfileID`) to the customer’s user profile ID. <Where bucket="gcs" label="Google Cloud Storage">Send this sample’s request, but replace its `provider_config` (java, php: `providerConfig`; csharp, go: `ProviderConfig`) with the `gcp` one from [Register your bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs\&method=api#gcs-api-register).</Where>

<CodeGroup>
  <CodeGroupItem>
    This request sends a Console Admin API key from `$ANTHROPIC_ADMIN_KEY`.

    ```bash cURL
    curl https://api.anthropic.com/v1/organizations/external_storage \
      -H "x-api-key: $ANTHROPIC_ADMIN_KEY" \
      -H "anthropic-version: 2026-10-21" \
      -H "anthropic-beta: efs-2026-10-01" \
      -H "content-type: application/json" \
      -d '{
        "display_name": "Example Co retention",
        "user_profile_id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
        "provider_config": {
          "type": "aws",
          "account_id": "444455556666",
          "bucket_name": "exampleco-claude-retention",
          "region": "us-east-1"
        }
      }'
    ```
  </CodeGroupItem>

  ```bash CLI
  ant beta:organization:external-storage create \
    --display-name "Example Co retention" \
    --user-profile-id uprof_011CZkZCu8hGbp5mYRQgUmz9 \
    --provider-config '{type: aws, account_id: "444455556666", bucket_name: exampleco-claude-retention, region: us-east-1}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  storage = client.beta.organization.external_storage.create(
      display_name="Example Co retention",
      user_profile_id="uprof_011CZkZCu8hGbp5mYRQgUmz9",
      provider_config={
          "type": "aws",
          "account_id": "444455556666",
          "bucket_name": "exampleco-claude-retention",
          "region": "us-east-1",
      },
  )

  print(f"id: {storage.id}")
  print(f"status: {storage.status.type}")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const storage = await client.beta.organization.externalStorage.create({
    display_name: "Example Co retention",
    user_profile_id: "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    provider_config: {
      type: "aws",
      account_id: "444455556666",
      bucket_name: "exampleco-claude-retention",
      region: "us-east-1"
    }
  });

  console.log(`id: ${storage.id}`);
  console.log(`status: ${storage.status.type}`);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ExternalStorage;

  AnthropicClient client = new();

  var storage = await client.Beta.Organization.ExternalStorage.Create(new()
  {
      DisplayName = "Example Co retention",
      UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      ProviderConfig = new BetaAwsExternalStorageConfigParam
      {
          AccountID = "444455556666",
          BucketName = "exampleco-claude-retention",
          Region = "us-east-1",
      },
  });

  Console.WriteLine($"id: {storage.ID}");
  Console.WriteLine($"status: {storage.Status.Type.Raw()}");
  ```

  ```go Go
  client := anthropic.NewClient()

  storage, err := client.Beta.Organization.ExternalStorage.New(
  	context.Background(),
  	anthropic.BetaOrganizationExternalStorageNewParams{
  		DisplayName:   anthropic.String("Example Co retention"),
  		UserProfileID: anthropic.String("uprof_011CZkZCu8hGbp5mYRQgUmz9"),
  		ProviderConfig: anthropic.BetaOrganizationExternalStorageNewParamsProviderConfigUnion{
  			OfAWS: &anthropic.BetaAWSExternalStorageConfigParam{
  				AccountID:  "444455556666",
  				BucketName: "exampleco-claude-retention",
  				Region:     "us-east-1",
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Printf("id: %s\n", storage.ID)
  fmt.Printf("status: %s\n", storage.Status.Type)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.externalstorage.BetaAwsExternalStorageConfigParam;
  import com.anthropic.models.beta.organization.externalstorage.ExternalStorageCreateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = ExternalStorageCreateParams.builder()
          .displayName("Example Co retention")
          .userProfileId("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .providerConfig(BetaAwsExternalStorageConfigParam.builder()
              .accountId("444455556666")
              .bucketName("exampleco-claude-retention")
              .region("us-east-1")
              .build())
          .build();
      var storage = client.beta().organization().externalStorage().create(params);

      IO.println("id: " + storage.id());
      IO.println("status: " + storage.status().type());
  }
  ```

  ```php PHP
  $client = new Client();

  $storage = $client->beta->organization->externalStorage->create(
      displayName: 'Example Co retention',
      userProfileID: 'uprof_011CZkZCu8hGbp5mYRQgUmz9',
      providerConfig: [
          'type' => 'aws',
          'accountID' => '444455556666',
          'bucketName' => 'exampleco-claude-retention',
          'region' => 'us-east-1',
      ],
  );

  echo "id: {$storage->id}\n";
  echo "status: {$storage->status->type}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  storage = client.beta.organization.external_storage.create(
    display_name: "Example Co retention",
    user_profile_id: "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    provider_config: {
      type: :aws,
      account_id: "444455556666",
      bucket_name: "exampleco-claude-retention",
      region: "us-east-1"
    }
  )

  puts "id: #{storage.id}"
  puts "status: #{storage.status.type}"
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  use anthropic::{
      Client,
      types::beta::organization::external_storage::{
          BetaAwsExternalStorageConfigParam, ExternalStorageCreateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let provider_config = BetaAwsExternalStorageConfigParam::builder()
          .account_id("444455556666")
          .bucket_name("exampleco-claude-retention")
          .region("us-east-1")
          .build();
      let params = ExternalStorageCreateParams::new(provider_config)
          .display_name("Example Co retention")
          .user_profile_id("uprof_011CZkZCu8hGbp5mYRQgUmz9");
      let external_storage = client.beta().organization().external_storage();
      let storage = external_storage.create(params).await?;

      println!("id: {}", storage.id);
      println!("status: {}", storage.status.kind());
      Ok(())
  }
  ```
</CodeGroup>

Then, <Where bucket="s3" label="Amazon S3">[get the setup file and its commands](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#get-the-setup-file)</Where> <Where bucket="gcs" label="Google Cloud Storage">[get the Terraform file and commands](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs\&method=api#gcs-api-get-the-setup-file)</Where> from the Claude Console for your customer to run.

</Where>

<Where bucket="gcs" label="Google Cloud Storage">

Give your customer the [Cloud Storage setup steps](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs), the Terraform file, and the two `terraform` commands from the Console, which carry their user profile ID. Tell them two things:

* They do only the Google Cloud steps, with the file and commands that you give them. The rest of that page is yours, and they bring failures to you.
* Their folders are under `<organization ID>/<user profile ID>/`, not `<organization ID>/` as other EFS pages show. This covers the access that they grant reviewers, `safeguards-data/slab/`, and `review-responses/`, where Anthropic reads their responses to Safety Cases.

</Where>

<Where method="console" label="Claude Console">

<Where bucket="s3" label="Amazon S3">To review the file first, read the [Amazon S3 setup files](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-setup-files#review-only). </Where>After your customer confirms that they ran the setup,<Where bucket="gcs" label="Google Cloud Storage"> wait 10 minutes for the grants to take effect, then</Where> click **Test setup**. If you closed the dialog box, click **Finish setup** beside the bucket first. You can’t select the bucket for a workspace until the test passes.

</Where>

<Where method="api" label="Admin API">

<Where bucket="s3" label="Amazon S3">To review the file first, read the [Amazon S3 setup files](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-setup-files#review-only). </Where>After your customer confirms that they ran the setup,<Where bucket="gcs" label="Google Cloud Storage"> wait 10 minutes for the grants to take effect, then</Where> <Where bucket="s3" label="Amazon S3">[activate the bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-activate)</Where> <Where bucket="gcs" label="Google Cloud Storage">[activate the customer’s bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs\&method=api#gcs-api-activate)</Where> as you would your own.

</Where>

## 2. Optional: Send the key setup instructions

The customer’s key is [separate from the bucket’s key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-managed-keys#if-you-use-your-own-bucket) and protects only data written after [the key takes effect](https://platform.claude.com/docs/en/manage-claude/cmek-how-it-works#when-your-key-takes-effect).

Copy or download `customer-key-setup.md`:

<File filename="customer-key-setup.md" size="sm">
  ````markdown
  # Set up your own encryption key for Claude

  Create a key in your own cloud account, and send its details to the company that
  gave you these instructions. That company registers the key with Anthropic, and
  Anthropic uses it to encrypt certain data at rest. To learn what the key
  protects and what happens if you disable or delete it, see this page:
  https://platform.claude.com/docs/en/manage-claude/cmek

  Use these two IDs, which tie the key to your account with that company:

  - Organization ID: <ORGANIZATION_UUID>
  - User profile ID: <USER_PROFILE_ID>

  Create a new key with the guide for your cloud. Skip the parts headed "In
  Claude" and anything about the Claude Console, because that company handles
  those. Wherever the guide asks for your Anthropic organization ID, use the
  organization ID above, even if your company has its own. If the guide says to
  contact Anthropic, contact that company.

  ## AWS KMS

  1. Follow this guide, with two changes:
     https://platform.claude.com/docs/en/manage-claude/cmek-aws-kms
     - Don't limit the key to specific workspaces.
     - In the key policy, replace the `StringEquals` block with this one:

       ```json
       "StringEquals": {
         "kms:EncryptionContext:anthropic:org_uuid": ["<ORGANIZATION_UUID>"],
         "kms:EncryptionContext:anthropic:user_profile_id": ["<USER_PROFILE_ID>"]
       }
       ```

  2. Send back the key's ARN.

  ## Google Cloud KMS

  1. Follow this guide:
     https://platform.claude.com/docs/en/manage-claude/cmek-google-cloud-kms
     Where the guide adds the organization label, also add the label
     `anthropic-efs-user-profile`, set to the user profile ID in lowercase.
  2. Send back the key's full resource name.

  ## Azure Key Vault

  1. Follow this guide:
     https://platform.claude.com/docs/en/manage-claude/cmek-azure-key-vault
     Where the guide adds the organization tag, also add the tag
     `anthropic-efs-user-profile`, set to the user profile ID with its capitals
     kept.
  2. Send back the vault URI, key name, and tenant ID.
  ````
</File>

Edit it in three places before you send it to your customer:

* Replace every `<ORGANIZATION_UUID>` with the ID of the organization that carries your customers’ traffic, not your [internal organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-internal-organization). It’s the UUID on the [organization settings](https://platform.claude.com/settings/organization) page, without the `org_` prefix.
* Replace every `<USER_PROFILE_ID>` with the customer’s user profile ID.
* Add where to send the details.

## 3. Optional: Check and add the customer’s key

<Where method="api" label="Admin API">

<Warning>
  Accept only letters, digits, `:`, `/`, `.`, `-`, and `_` in the key values that a customer sends back. The `ant` CLI treats a value such as `@.env` as a file name and sends that file’s contents.
</Warning>

</Where>

Anthropic doesn’t check who owns a key, and whoever owns it controls the encryption of your customer’s data. First, confirm that the AWS account, Google Cloud project, or Azure tenant in the values your customer sends back is theirs. Use your own records or a contact you already trust.

<Where method="console" label="Claude Console">

Follow **Add key** under **Encryption keys** on the [Data retention](https://platform.claude.com/data-controls/retention) page, and select **Use this key exclusively for one of your customers**. If that checkbox doesn’t appear, close the dialog box and [add the key with the Admin API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#api-key).

</Where>

<Where method="api" label="Admin API">

[Create and validate the external key](https://platform.claude.com/docs/en/manage-claude/cmek-admin-api#create-validate-attach), and also set `user_profile_id` (java: `userProfileId`; php: `userProfileID`; csharp, go: `UserProfileID`). Stop before the attach step.

</Where>

## 4. Create the linked workspace

Before you create the workspace, read [what EFS changes and the rule against protected health information](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#set-up-key-and-bucket). One change is that [Access Transparency](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#when-it-turns-on) turns on permanently for the workspace. Keep three more things in mind:

* You can’t change or remove the workspace’s customer. Never reuse the workspace and its user profile for another customer, or the new customer’s safety data goes to the first customer’s bucket and key.
* The bucket <Where bucket="s3" label="Amazon S3">[is tied to your Anthropic organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude#before-you-begin)</Where> <Where bucket="gcs" label="Google Cloud Storage">[is tied to your organization](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs#gcs-use-your-bucket-in-a-workspace)</Where> from its first successful attach.
* Attaching a key is permanent. You can’t delete Anthropic’s record of the key, even after you archive the workspace and delete the user profile.

If the customer already has a linked workspace, follow [Workspaces already linked to a customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-setup-files#existing-linked-workspace). Otherwise, create a new workspace and move any existing traffic to it.

### Create the workspace

<Where method="console" label="Claude Console">

Follow **Create workspace** on the [Workspaces](https://platform.claude.com/settings/workspaces) page. Select **Use this workspace exclusively for one of your customers**, **Enterprise Frontier Safeguards**, their bucket for [both storage settings](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-owned-storage#the-two-storage-settings), and any key.

</Where>

<Where method="api" label="Admin API">

<Where bucket="s3" label="Amazon S3">[Create the workspace](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&method=api#api-create-workspace-attached)</Where> <Where bucket="gcs" label="Google Cloud Storage">[Create the workspace](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs\&method=api#gcs-api-create-workspace-attached)</Where> with a credential that can attach storage, and set these fields:

| Field | Value |
| ----- | ----- |
| `user_profile_id` (java: `userProfileId`; php: `userProfileID`; csharp, go: `UserProfileID`) | The customer’s user profile ID, which [links the workspace](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-workspace-has-a-profile-attached) |
| `safeguards_storage` (java, php: `safeguardsStorage`; csharp, go: `SafeguardsStorage`)<br />`transcripts_storage` (java, php: `transcriptsStorage`; csharp, go: `TranscriptsStorage`) | The bucket that you registered, in both |
| `external_key_id` (java: `externalKeyId`; php: `externalKeyID`; csharp, go: `ExternalKeyID`) | The key, if you registered one |

If the request returns `baa_confirmation_required`, [create the workspace in the Claude Console](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#console-workspace) instead.

</Where>

## 5. Tell your customer what to expect

Tell your customer four things:

* Anthropic doesn’t notify them of a Safety Case, and you can’t respond for them. They set up [alerts for new files](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#alerts) and answer with a [response file](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#response-file)<Where bucket="gcs" label="Google Cloud Storage">, in the [customer’s own folders](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#gcs-folders)</Where>.
* New objects <Where bucket="s3" label="Amazon S3">[can take a while to appear](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude#how-long-changes-take)</Where> <Where bucket="gcs" label="Google Cloud Storage">[can take time to appear](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs#confirm-that-objects-arrive)</Where> in their bucket.
* If they need more time on a Safety Case, they tell you before its 7-day response period ends, as in [Reach out for help](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#get-help).
* On Claude Platform, their Transcripts leave out your system prompt, tool definitions, MCP server definitions, and output schemas.

## Verify

Before you send real traffic, send test requests with the customer’s user profile ID through the linked workspace to <Where bucket="s3" label="Amazon S3">[confirm that the attach took effect](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude#how-long-changes-take)</Where> <Where bucket="gcs" label="Google Cloud Storage">[confirm that objects arrive](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage?cloud=claude\&bucket=gcs#confirm-that-objects-arrive)</Where>. Your customer checks their bucket for the new objects<Where bucket="gcs" label="Google Cloud Storage">, in the [customer’s own folders](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-set-up#gcs-folders)</Where>.

Then, send their requests through the linked workspace, with the [user profile ID on every request](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#name-the-customer). An unlinked workspace also accepts their requests but applies its own key, bucket, and retention settings to their data.

## Reference

<CardGroup cols={2}>
  <Card title="Bucket lookup and setup files" icon="file" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket-setup-files">
    Find buckets, reuse a linked workspace, and review the files.
  </Card>

  <Card title="Workspace and platform rules" icon="sitemap" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules">
    Credentials, Access Transparency, and other platforms.
  </Card>
</CardGroup>

## Related topics

<CardGroup cols={2}>
  <Card title="Use a customer’s own bucket and key" icon="database" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket">
    When it fits, and what your customer can see.
  </Card>

  <Card title="Manage customers" icon="sliders" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers">
    Approvals, Safety Cases, and failures.
  </Card>
</CardGroup>
