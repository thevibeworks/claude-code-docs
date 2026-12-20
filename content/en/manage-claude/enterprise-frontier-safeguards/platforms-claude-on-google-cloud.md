---
title: Offer Enterprise Frontier Safeguards on Claude Models on Google Cloud (Google managed)
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud
description: Set up your Google Cloud project as an Enterprise Frontier Safeguards platform, onboard each end customer, and send their requests.
---

This guide is for platforms: companies that serve Claude to their own customers (“end customers”) from a Google Cloud project. With [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview), retained prompts and responses are stored in a Cloud Storage bucket in your own project. EFS is in beta, which Google Cloud calls Preview. For background, see [Offer Enterprise Frontier Safeguards to your customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms).

Each end customer has their own [user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles), and you send its ID on every request you make for them. That way, an issue with one end customer can be isolated from the others.

<Frame>
  ![Two end customers, each with their own user profile, whose requests go through your Google Cloud project](https://platform.claude.com/docs/images/efs-for-your-customers-claude-on-google-cloud.svg)

  Two end customers, A and B, are side by side. Each has their own user profile in your Anthropic organization. Requests for both go through your Google Cloud project, which has Enterprise Frontier Safeguards (EFS) on and stores retained data in your bucket.
</Frame>

You do steps 1 to 3 once, and step 4 for each end customer.

## Prerequisites

You need four things:

* **Anthropic organization:** One on the [Claude Console](https://platform.claude.com), created as a company and not through Google Cloud Marketplace.
* **Google Cloud project:** One with no production traffic, only for end customers with EFS, where you have the Owner role.
* **Role:** Organization Admin in that Anthropic organization.
* **Tools:** The gcloud CLI (signed in with `gcloud auth login`), the [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart#installation), `jq`, and Terraform 1.9 or later.

If you use [domain-restricted sharing or VPC Service Controls](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#google-cloud-restrictions), talk to your Anthropic account team first.

Do not use EFS for traffic that includes protected health information (PHI), even if you have a Business Associate Agreement (BAA) with your cloud provider. If your company has a BAA with Anthropic, EFS is not currently available for your organization on this platform.

## 1. Get access

Link your projects first, and then ask for Anthropic’s approval.

### Link your Google Cloud projects

<Warning>
  You can’t unlink a project yourself, so check which Anthropic organization you’re signed in to on the Verification Portal.
</Warning>

Don’t use a project that already serves production traffic, because its requests can be refused during setup. If another of your Anthropic organizations uses the project, ask your account team first.

Your buckets and encryption key can be in the project that calls Claude or in another one. Link each project you’ll use:

1. In the [Verification Portal](https://portal.anthropic.com), open **Linked accounts** and click **Link account**.
2. Select **Google Cloud** and enter your project ID.
3. Run the gcloud commands that the portal shows and click **I’ve granted access**.
4. Select **Customer use** and click **Verify**.

### Get approved

Ask your Anthropic account team to approve your organization as an EFS platform. Tell them your organization’s name, whether you’ll use your own encryption key, and the number of each project that will call Claude with EFS:

```bash
gcloud projects describe PROJECT_ID --format='value(projectNumber)'
```

When they ask, [accept the EFS terms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#sign-the-terms) for customer use.

Once you’re approved, they send you the Terraform module for your buckets. Unpack it, and check the files as `module/cms-setup/README.md` describes:

```bash
mkdir module && tar -xf download.tar -C module
```

## 2. Set up storage

You create the buckets and an optional key in Google Cloud, and then tell Anthropic to use them.

### Choose your regions

A region is a group of endpoints. Each one you use needs its own bucket in the location shown:

| Region | Endpoints it covers | Bucket location |
| ----- | ----- | ----- |
| `us` | US multi-region | `us-west3` |
| `eu` | EU multi-region | `europe-west4` |
| `global` | Global | `us-east4` |

To use a regional endpoint, ask your account team first. EFS doesn’t cover batch prediction, and the [other EFS limits](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-google-cloud-agent-platform) also apply. Google lists the [models that EFS covers](https://docs.cloud.google.com/gemini/platform/models/partner-models/claude/enterprise-frontier-safeguards).

### Create your buckets

<Note>
  A bucket’s name must be globally unique, and you can’t change its name or location later.
</Note>

Turn on these services in each project that will hold a bucket or key:

```bash
gcloud services enable \
  storage.googleapis.com cloudkms.googleapis.com iam.googleapis.com \
  --project=BUCKET_PROJECT_ID
```

Save this as `main.tf` next to the `module` folder, with a bucket for [each region you chose](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#choose-regions). Your organization ID is in the Console’s [organization settings](https://platform.claude.com/settings/organization).

<File filename="main.tf">
  ```hcl
  module "anthropic_cms" {
    source           = "./module/cms-setup"
    project_id       = "BUCKET_PROJECT_ID"
    anthropic_org_id = "YOUR_ANTHROPIC_ORGANIZATION_ID"
    contents         = "records_transcripts_cases"

    buckets = {
      us = {
        name           = "YOUR_BUCKET_US"
        location       = "us-west3"
        endpoint_group = "us"
      }
    }
  }

  output "anthropic_enrollment" { value = module.anthropic_cms.enrollment }
  ```
</File>

Keep the `contents` line so that you can [review possible misuse](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#review-safety-cases). Your bucket then holds records (encrypted copies of prompts and responses), Safety Cases, and readable text copies of flagged prompts and responses.

Create the buckets:

```bash
gcloud auth application-default login
terraform init
terraform plan -out=efs.plan
terraform apply efs.plan
```

### Set up bucket notifications

Set up [Pub/Sub notifications](https://cloud.google.com/storage/docs/pubsub-notifications) on each bucket so that you don’t miss a [Safety Case to review](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#review-safety-cases) or a [Safety Notice](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#notice):

```bash
gcloud services enable pubsub.googleapis.com --project=BUCKET_PROJECT_ID

gcloud storage buckets notifications create gs://YOUR_BUCKET \
  --topic=efs-cases --event-types=OBJECT_FINALIZE \
  --object-prefix=review-cases/ --project=BUCKET_PROJECT_ID

gcloud storage buckets notifications create gs://YOUR_BUCKET \
  --topic=efs-cases --event-types=OBJECT_FINALIZE \
  --object-prefix=review-notices/ --project=BUCKET_PROJECT_ID
```

Each new or updated file now sends a message to the `efs-cases` topic. To get alerts, [create a subscription](https://cloud.google.com/pubsub/docs/create-subscription) for your ticketing or on-call tool.

### Sign in as an admin

The rest of this step calls the Admin API. A Console Admin API key can’t save buckets or keys, so sign in with [admin access](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication#admin-access):

```bash
unset ANTHROPIC_API_KEY
ant auth login --profile admin --admin
export ANTHROPIC_AUTH_TOKEN=$(ant auth print-credentials \
  --profile admin --access-token)
```

The token is short-lived. If a call returns a 401 error, run the `export` command again.

### Optional: Create your own encryption key

With your own key, you can cut off access to the encrypted records by disabling it, which also [stops end customers’ requests](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#keep-access-working). The key doesn’t protect the readable text copies and Safety Cases, which use the bucket’s own encryption.

One key can serve several regions. Create a key ring and key in a `LOCATION` that fits your data residency rules:

```bash
gcloud kms keyrings create KEY_RING \
  --project=KEY_PROJECT_ID --location=LOCATION

gcloud kms keys create KEY \
  --project=KEY_PROJECT_ID --keyring=KEY_RING --location=LOCATION \
  --purpose=encryption --protection-level=hsm
```

Give the EFS key service access to the key. Run these commands for each region that the key serves, with `ar-us`, `ar-eu`, or `ar-global` in the address:

```bash
gcloud kms keys add-iam-policy-binding KEY \
  --project=KEY_PROJECT_ID --keyring=KEY_RING --location=LOCATION \
  --member=serviceAccount:cmek-service@pinnacle-antfort-ar-us.iam.gserviceaccount.com \
  --role=roles/cloudkms.cryptoKeyEncrypterDecrypter

gcloud kms keys add-iam-policy-binding KEY \
  --project=KEY_PROJECT_ID --keyring=KEY_RING --location=LOCATION \
  --member=serviceAccount:cmek-service@pinnacle-antfort-ar-us.iam.gserviceaccount.com \
  --role=roles/cloudkms.viewer
```

Then, register the key and save the ID in the response, which starts with `ekey_`:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/organizations/external_keys \
    -H "Authorization: Bearer $ANTHROPIC_AUTH_TOKEN" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "display_name": "efs-google-cloud-us",
      "provider_config": {
        "type": "gcp",
        "key_name": "projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY"
      }
    }'
  ```

  ```bash CLI
  ant organization:external-keys create <<'YAML'
  display_name: efs-google-cloud-us
  provider_config:
    type: gcp
    key_name: projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  external_key = client.organization.external_keys.create(
      display_name="efs-google-cloud-us",
      provider_config={
          "type": "gcp",
          "key_name": "projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY",
      },
  )

  print(external_key.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const externalKey = await client.organization.externalKeys.create({
    display_name: "efs-google-cloud-us",
    provider_config: {
      type: "gcp",
      key_name: "projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY"
    }
  });

  console.log(externalKey.id);
  ```

  ```csharp C#
  using Anthropic.Models.Organization.ExternalKeys;

  AnthropicClient client = new();

  var externalKey = await client.Organization.ExternalKeys.Create(new()
  {
      DisplayName = "efs-google-cloud-us",
      ProviderConfig = new GcpExternalKeyConfig
      {
          KeyName = "projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY",
      },
  });

  Console.WriteLine(externalKey.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  externalKey, err := client.Organization.ExternalKeys.New(
  	context.Background(),
  	anthropic.OrganizationExternalKeyNewParams{
  		DisplayName: anthropic.String("efs-google-cloud-us"),
  		ProviderConfig: anthropic.OrganizationExternalKeyNewParamsProviderConfigUnion{
  			OfGCP: &anthropic.GCPExternalKeyConfigParam{
  				KeyName: "projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY",
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(externalKey.ID)
  ```

  ```java Java
  import com.anthropic.models.organization.externalkeys.ExternalKeyCreateParams;
  import com.anthropic.models.organization.externalkeys.GcpExternalKeyConfig;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = ExternalKeyCreateParams.builder()
          .displayName("efs-google-cloud-us")
          .providerConfig(GcpExternalKeyConfig.builder()
              .keyName("projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY")
              .build())
          .build();
      var externalKey = client.organization().externalKeys().create(params);

      IO.println(externalKey.id());
  }
  ```

  ```php PHP
  use Anthropic\Organization\ExternalKeys\GCPExternalKeyConfig;

  $client = new Client();

  $externalKey = $client->organization->externalKeys->create(
      displayName: 'efs-google-cloud-us',
      providerConfig: GCPExternalKeyConfig::with(
          keyName: 'projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY',
      ),
  );

  echo $externalKey->id, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  external_key = client.organization.external_keys.create(
    display_name: "efs-google-cloud-us",
    provider_config: {
      type: :gcp,
      key_name: "projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY"
    }
  )

  puts external_key.id
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  use anthropic::{
      Client,
      types::organization::external_keys::{ExternalKeyCreateParams, GcpExternalKeyConfig},
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let key_name = "projects/KEY_PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY";
      let params = ExternalKeyCreateParams::new(GcpExternalKeyConfig::new(key_name))
          .display_name("efs-google-cloud-us");
      let external_key = client.organization().external_keys().create(params).await?;

      println!("{}", external_key.id);
      Ok(())
  }
  ```
</CodeGroup>

### Save your buckets and keys

Tell Anthropic which buckets and keys to use with the [data controls API](https://platform.claude.com/docs/en/api/beta/organization/providers/google/projects/data_controls). The call takes three things:

* **Project:** The number of the project that calls Claude.
* **Buckets:** Each region’s bucket name and project number, from Terraform’s output.
* **Key:** Your key’s ID for each region. If you didn’t create one, leave out the customer-managed encryption key (CMEK) settings.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/providers/google/projects/123456789012/data_controls" \
    -H "Authorization: Bearer $ANTHROPIC_AUTH_TOKEN" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: google-managed-data-controls-2026-09-01" \
    -H "content-type: application/json" \
    -d '{
      "cmek": {
        "type": "enabled",
        "external_key_ids": {"us": "ekey_011CZkZFr7KpXc4nMgSvQh3w"}
      },
      "storage": {
        "type": "enabled",
        "buckets": {
          "us": {
            "project_number": "BUCKET_PROJECT_NUMBER",
            "bucket_name": "YOUR_BUCKET_US"
          }
        }
      }
    }'
  ```

  ```bash CLI
  ant beta:organization:providers:google:projects:data-controls update \
    --project-number 123456789012 <<YAML
  cmek:
    type: enabled
    external_key_ids:
      us: ekey_011CZkZFr7KpXc4nMgSvQh3w
  storage:
    type: enabled
    buckets:
      us:
        project_number: "BUCKET_PROJECT_NUMBER"
        bucket_name: YOUR_BUCKET_US
  YAML
  ```

  ```python Python
  project_number = "123456789012"

  client = anthropic.Anthropic()

  controls = client.beta.organization.providers.google.projects.data_controls.update(
      project_number,
      cmek={
          "type": "enabled",
          "external_key_ids": {"us": "ekey_011CZkZFr7KpXc4nMgSvQh3w"},
      },
      storage={
          "type": "enabled",
          "buckets": {
              "us": {
                  "project_number": "BUCKET_PROJECT_NUMBER",
                  "bucket_name": "YOUR_BUCKET_US",
              },
          },
      },
  )

  print(controls)
  ```

  ```typescript TypeScript
  const projectNumber = "123456789012";

  const client = new Anthropic();

  const controls = await client.beta.organization.providers.google.projects.dataControls.update(
    projectNumber,
    {
      cmek: { type: "enabled", external_key_ids: { us: "ekey_011CZkZFr7KpXc4nMgSvQh3w" } },
      storage: {
        type: "enabled",
        buckets: {
          us: { project_number: "BUCKET_PROJECT_NUMBER", bucket_name: "YOUR_BUCKET_US" }
        }
      }
    }
  );

  console.log(JSON.stringify(controls, null, 2));
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.Providers.Google.Projects.DataControls;

  var projectNumber = "123456789012";

  AnthropicClient client = new();

  var controls = await client.Beta.Organization.Providers.Google.Projects.DataControls.Update(
      projectNumber,
      new()
      {
          Cmek = new BetaGoogleManagedProjectCmekEnabledParams
          {
              ExternalKeyIds = new Dictionary<string, string?> { ["us"] = "ekey_011CZkZFr7KpXc4nMgSvQh3w" },
          },
          Storage = new BetaGoogleManagedProjectStorageEnabledParams
          {
              Buckets = new Dictionary<string, BetaGoogleManagedProjectBucketReference?>
              {
                  ["us"] = new()
                  {
                      ProjectNumber = "BUCKET_PROJECT_NUMBER",
                      BucketName = "YOUR_BUCKET_US",
                  },
              },
          },
      }
  );

  Console.WriteLine(controls);
  ```

  ```go Go
  projectNumber := "123456789012"

  client := anthropic.NewClient()

  controls, err := client.Beta.Organization.Providers.Google.Projects.DataControls.Update(
  	context.Background(),
  	projectNumber,
  	anthropic.BetaOrganizationProviderGoogleProjectDataControlUpdateParams{
  		CMEK: anthropic.BetaGoogleManagedProjectCMEKControlParamsUnion{
  			OfEnabled: &anthropic.BetaGoogleManagedProjectCMEKEnabledParams{
  				ExternalKeyIDs: map[string]string{"us": "ekey_011CZkZFr7KpXc4nMgSvQh3w"},
  			},
  		},
  		Storage: anthropic.BetaGoogleManagedProjectStorageControlParamsUnion{
  			OfEnabled: &anthropic.BetaGoogleManagedProjectStorageEnabledParams{
  				Buckets: map[string]anthropic.BetaGoogleManagedProjectBucketReferenceParam{
  					"us": {ProjectNumber: "BUCKET_PROJECT_NUMBER", BucketName: "YOUR_BUCKET_US"},
  				},
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(controls.RawJSON())
  ```

  ```java Java
  import com.anthropic.core.JsonValue;
  import com.anthropic.models.beta.organization.providers.google.projects.datacontrols.BetaGoogleManagedProjectCmekEnabledParams;
  import com.anthropic.models.beta.organization.providers.google.projects.datacontrols.BetaGoogleManagedProjectStorageEnabledParams;
  import com.anthropic.models.beta.organization.providers.google.projects.datacontrols.DataControlUpdateParams;

  void main() {
      var projectNumber = "123456789012";

      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var keys = BetaGoogleManagedProjectCmekEnabledParams.ExternalKeyIds.builder()
          .putAdditionalProperty("us", JsonValue.from("ekey_011CZkZFr7KpXc4nMgSvQh3w"))
          .build();
      var buckets = BetaGoogleManagedProjectStorageEnabledParams.Buckets.builder()
          .putAdditionalProperty("us", JsonValue.from(Map.of(
              "project_number", "BUCKET_PROJECT_NUMBER",
              "bucket_name", "YOUR_BUCKET_US")))
          .build();
      var params = DataControlUpdateParams.builder()
          .cmek(BetaGoogleManagedProjectCmekEnabledParams.builder()
              .externalKeyIds(keys)
              .build())
          .storage(BetaGoogleManagedProjectStorageEnabledParams.builder()
              .buckets(buckets)
              .build())
          .build();
      var controls = client.beta().organization().providers().google().projects()
          .dataControls().update(projectNumber, params);

      IO.println(controls);
  }
  ```

  ```php PHP
  use Anthropic\Beta\Organization\Providers\Google\Projects\DataControls\BetaGoogleManagedProjectBucketReference;
  use Anthropic\Beta\Organization\Providers\Google\Projects\DataControls\BetaGoogleManagedProjectCMEKEnabledParams;
  use Anthropic\Beta\Organization\Providers\Google\Projects\DataControls\BetaGoogleManagedProjectStorageEnabledParams;

  $projectNumber = '123456789012';

  $client = new Client();

  $controls = $client->beta->organization->providers->google->projects->dataControls->update(
      $projectNumber,
      cmek: BetaGoogleManagedProjectCMEKEnabledParams::with(
          externalKeyIDs: ['us' => 'ekey_011CZkZFr7KpXc4nMgSvQh3w'],
      ),
      storage: BetaGoogleManagedProjectStorageEnabledParams::with(
          buckets: [
              'us' => BetaGoogleManagedProjectBucketReference::with(
                  projectNumber: 'BUCKET_PROJECT_NUMBER',
                  bucketName: 'YOUR_BUCKET_US',
              ),
          ],
      ),
  );

  echo json_encode($controls, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  project_number = "123456789012"

  client = Anthropic::Client.new

  controls = client.beta.organization.providers.google.projects.data_controls.update(
    project_number,
    cmek: { type: :enabled, external_key_ids: { us: "ekey_011CZkZFr7KpXc4nMgSvQh3w" } },
    storage: {
      type: :enabled,
      buckets: {
        us: { project_number: "BUCKET_PROJECT_NUMBER", bucket_name: "YOUR_BUCKET_US" }
      }
    }
  )

  puts controls
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  use anthropic::{
      Client,
      types::beta::organization::providers::google::projects::data_controls::{
          BetaGoogleManagedProjectBucketReference, BetaGoogleManagedProjectCmekEnabledParams,
          BetaGoogleManagedProjectStorageEnabledParams, DataControlUpdateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let project_number = "123456789012";

      let client = Client::from_env()?;

      let cmek = BetaGoogleManagedProjectCmekEnabledParams::new()
          .external_key_ids([("us", "ekey_011CZkZFr7KpXc4nMgSvQh3w")]);
      let bucket = BetaGoogleManagedProjectBucketReference::builder()
          .project_number("BUCKET_PROJECT_NUMBER")
          .bucket_name("YOUR_BUCKET_US")
          .build();
      let storage = BetaGoogleManagedProjectStorageEnabledParams::new().buckets([("us", bucket)]);
      let params = DataControlUpdateParams::new(project_number)
          .cmek(cmek)
          .storage(storage);

      let projects = client.beta().organization().providers().google().projects();
      let controls = projects.data_controls().update(params).await?;

      println!("{controls:#?}");
      Ok(())
  }
  ```
</CodeGroup>

Anthropic then checks each bucket and key, which usually takes about half an hour. Retrieve the settings until each has the status `active`. If a check fails, fix what the response names and save the settings again.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/providers/google/projects/123456789012/data_controls" \
    -H "Authorization: Bearer $ANTHROPIC_AUTH_TOKEN" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: google-managed-data-controls-2026-09-01"
  ```

  ```bash CLI
  ant beta:organization:providers:google:projects:data-controls retrieve \
    --project-number 123456789012
  ```

  ```python Python
  project_number = "123456789012"

  client = anthropic.Anthropic()

  controls = client.beta.organization.providers.google.projects.data_controls.retrieve(
      project_number
  )

  print(controls)
  ```

  ```typescript TypeScript
  const projectNumber = "123456789012";

  const client = new Anthropic();

  const controls =
    await client.beta.organization.providers.google.projects.dataControls.retrieve(
      projectNumber
    );

  console.log(JSON.stringify(controls, null, 2));
  ```

  ```csharp C#
  var projectNumber = "123456789012";

  AnthropicClient client = new();

  var controls = await client.Beta.Organization.Providers.Google.Projects.DataControls.Retrieve(
      projectNumber
  );

  Console.WriteLine(controls);
  ```

  ```go Go
  projectNumber := "123456789012"

  client := anthropic.NewClient()

  controls, err := client.Beta.Organization.Providers.Google.Projects.DataControls.Get(
  	context.Background(),
  	projectNumber,
  	anthropic.BetaOrganizationProviderGoogleProjectDataControlGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(controls.RawJSON())
  ```

  ```java Java
  void main() {
      var projectNumber = "123456789012";

      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var controls = client.beta().organization().providers().google().projects()
          .dataControls().retrieve(projectNumber);

      IO.println(controls);
  }
  ```

  ```php PHP
  $projectNumber = '123456789012';

  $client = new Client();

  $controls = $client->beta->organization->providers->google->projects->dataControls->retrieve(
      $projectNumber,
  );

  echo json_encode($controls, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  project_number = "123456789012"

  client = Anthropic::Client.new

  controls = client.beta.organization.providers.google.projects.data_controls.retrieve(
    project_number
  )

  puts controls
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let project_number = "123456789012";

  let client = Client::from_env()?;

  let projects = client.beta().organization().providers().google().projects();
  let controls = projects.data_controls().retrieve(project_number).await?;

  println!("{controls:#?}");
  ```
</CodeGroup>

## 3. Turn on EFS

With your storage active, check two Google settings and enroll the project.

### Turn off Google’s data retention and sharing settings

<Warning>
  Google’s data retention and data sharing settings must be off for Claude models in every project you linked. Otherwise, Anthropic can retain that project’s requests outside your bucket.
</Warning>

If your projects are new, skip this section, because both settings start off.

If you use the [Cyber Verification Program](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/cyber-verification-program#agent-platform), ask your account team before you change either setting.

This command turns both off for one model. Run it for each project, model, and endpoint where either is on, with that endpoint’s `HOST` and `LOCATION`, such as `aiplatform.us.rep.googleapis.com` and `us`:

```bash
curl "https://HOST/v1beta1/projects/PROJECT_ID/locations/LOCATION/publishers/anthropic/models/MODEL:setPublisherModelConfig" \
  -H "Authorization: Bearer $(gcloud auth print-access-token)" \
  -H "content-type: application/json" \
  -d '{
    "publisherModelConfig": {
      "claudeFeatureConfig": {"advancedAiEnabled": false},
      "dataSharingEnabledProvider": "MODEL_PROVIDER_UNSPECIFIED"
    },
    "updateMask": "claudeFeatureConfig.advancedAiEnabled,dataSharingEnabledProvider"
  }'
```

### Enroll your project

For the project that calls Claude, turn on EFS with Anthropic and then with Google:

1. In the Verification Portal, open **Enterprise Frontier Safeguards** under **Programs**. Under **Google Cloud projects**, turn on your project. If it isn’t listed, ask your account team.
2. Ask your Anthropic account team to have Google enroll your project in EFS.
3. Once that team confirms, turn on the `aiplatform.googleapis.com` service and enable the models you’ll use in Model Garden.
4. Wait 15 minutes before you send requests.

## 4. Onboard an end customer

These steps are for a new end customer who uses your product and your bucket. For anyone else, read [Special cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#special-cases) first.

Before the first end customer, unset `ANTHROPIC_AUTH_TOKEN` and [leave the admin profile](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication#admin-access). Then, [sign in with the CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication) to your default workspace or use another [credential for onboarding calls](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-workspace-rules#credentials).

### Check that they’re eligible

[Download Anthropic’s eligibility list](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#download-with-the-api) and [match the end customer against it](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#match-your-end-customers). Keep the list’s ID, which starts with `elst_`. If they aren’t on the list, ask your account team.

Most linked pages are written for Claude Platform, where a workspace separates EFS traffic from other traffic. Here, your Google Cloud project separates them.

### Create their user profile

The following call creates the profile and marks it as eligible, as [Create and mark the user profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible) describes. Pass the list’s ID and your [default workspace’s ID](https://platform.claude.com/docs/en/manage-claude/workspaces#how-workspaces-work).

<CodeGroup>
  <CodeGroupItem>
    This sample gets an access token from [CLI sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication). A workload sends its [federation token](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) instead.

    ```bash cURL
    curl https://api.anthropic.com/v1/user_profiles \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21" \
      -H "anthropic-beta: platform-efs-attestation-2026-11-05" \
      -H "anthropic-workspace-id: wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ" \
      -H "content-type: application/json" \
      -d '{
        "name": "Example Co",
        "policy_attestations": {
          "efs_edc_20261119": {"type": "list", "eligibility_list_id": "elst_011CZkZEw1jJdr7oATSiWoB2"}
        }
      }'
    ```
  </CodeGroupItem>

  ```bash CLI
  ant beta:user-profiles create \
    --name "Example Co" \
    --workspace-id wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ \
    --beta platform-efs-attestation-2026-11-05 <<YAML
  policy_attestations:
    efs_edc_20261119:
      type: list
      eligibility_list_id: elst_011CZkZEw1jJdr7oATSiWoB2
  YAML
  ```

  ```python Python
  workspace_id = "wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ"

  client = anthropic.Anthropic()

  profile = client.beta.user_profiles.create(
      name="Example Co",
      policy_attestations={
          "efs_edc_20261119": {
              "type": "list",
              "eligibility_list_id": "elst_011CZkZEw1jJdr7oATSiWoB2",
          },
      },
      workspace_id=workspace_id,
      betas=["platform-efs-attestation-2026-11-05"],
  )

  print(profile.id)
  ```

  ```typescript TypeScript
  const workspaceId = "wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ";

  const client = new Anthropic();

  const profile = await client.beta.userProfiles.create({
    name: "Example Co",
    policy_attestations: {
      efs_edc_20261119: { type: "list", eligibility_list_id: "elst_011CZkZEw1jJdr7oATSiWoB2" }
    },
    workspace_id: workspaceId,
    betas: ["platform-efs-attestation-2026-11-05"]
  });

  console.log(profile.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.UserProfiles;

  var workspaceId = "wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ";

  AnthropicClient client = new();

  var profile = await client.Beta.UserProfiles.Create(new()
  {
      Name = "Example Co",
      PolicyAttestations = new Dictionary<string, BetaUserProfilePolicyAttestationParams?>
      {
          ["efs_edc_20261119"] = new BetaUserProfilePolicyAttestationListMatch("elst_011CZkZEw1jJdr7oATSiWoB2"),
      },
      WorkspaceID = workspaceId,
      Betas = ["platform-efs-attestation-2026-11-05"],
  });

  Console.WriteLine(profile.ID);
  ```

  ```go Go
  workspaceID := "wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ"

  client := anthropic.NewClient()

  profile, err := client.Beta.UserProfiles.New(
  	context.Background(),
  	anthropic.BetaUserProfileNewParams{
  		Name: anthropic.String("Example Co"),
  		PolicyAttestations: map[string]anthropic.BetaUserProfilePolicyAttestationParamsUnion{
  			"efs_edc_20261119": anthropic.BetaUserProfilePolicyAttestationParamsOfList("elst_011CZkZEw1jJdr7oATSiWoB2"),
  		},
  		WorkspaceID: anthropic.String(workspaceID),
  		Betas:       []anthropic.AnthropicBeta{"platform-efs-attestation-2026-11-05"},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(profile.ID)
  ```

  ```java Java
  import com.anthropic.core.JsonValue;
  import com.anthropic.models.beta.userprofiles.UserProfileCreateParams;

  void main() {
      var workspaceId = "wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ";

      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var attestations = UserProfileCreateParams.PolicyAttestations.builder()
          .putAdditionalProperty("efs_edc_20261119", JsonValue.from(Map.of(
              "type", "list",
              "eligibility_list_id", "elst_011CZkZEw1jJdr7oATSiWoB2")))
          .build();
      var params = UserProfileCreateParams.builder()
          .name("Example Co")
          .policyAttestations(attestations)
          .workspaceId(workspaceId)
          .addBeta("platform-efs-attestation-2026-11-05")
          .build();
      var profile = client.beta().userProfiles().create(params);

      IO.println(profile.id());
  }
  ```

  ```php PHP
  use Anthropic\Beta\UserProfiles\BetaUserProfilePolicyAttestationListMatch;

  $workspaceId = 'wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ';

  $client = new Client();

  $profile = $client->beta->userProfiles->create(
      name: 'Example Co',
      policyAttestations: [
          'efs_edc_20261119' => BetaUserProfilePolicyAttestationListMatch::with(
              eligibilityListID: 'elst_011CZkZEw1jJdr7oATSiWoB2',
          ),
      ],
      workspaceID: $workspaceId,
      betas: ['platform-efs-attestation-2026-11-05'],
  );

  echo $profile->id, PHP_EOL;
  ```

  ```ruby Ruby
  workspace_id = "wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ"

  client = Anthropic::Client.new

  profile = client.beta.user_profiles.create(
    name: "Example Co",
    policy_attestations: {
      efs_edc_20261119: { type: :list, eligibility_list_id: "elst_011CZkZEw1jJdr7oATSiWoB2" }
    },
    workspace_id: workspace_id,
    betas: ["platform-efs-attestation-2026-11-05"]
  )

  puts profile.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::{
          AnthropicBeta,
          user_profiles::{BetaUserProfilePolicyAttestationParams, UserProfileCreateParams},
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let workspace_id = "wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ";

      let client = Client::from_env()?;

      let attestation = BetaUserProfilePolicyAttestationParams::list("elst_011CZkZEw1jJdr7oATSiWoB2");
      let params = UserProfileCreateParams::new()
          .name("Example Co")
          .policy_attestations([("efs_edc_20261119", attestation)])
          .workspace_id(workspace_id)
          .add_beta(AnthropicBeta::PlatformEfsAttestation2026_11_05);
      let profile = client.beta().user_profiles().create(params).await?;

      println!("{}", profile.id);
      Ok(())
  }
  ```
</CodeGroup>

### Check their status

Store the profile’s ID, which starts with `uprof_`, as `PROFILE_ID`. Before you send requests, retrieve the profile and check that `programs.efs.status` (csharp, go: `Programs.Efs.Status`) is `active`:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/user_profiles/$PROFILE_ID" \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ant user-profiles retrieve --user-profile-id "$PROFILE_ID"
  ```

  ```python Python
  client = anthropic.Anthropic()

  profile = client.user_profiles.retrieve(profile_id)

  print(profile.programs)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const profile = await client.userProfiles.retrieve(profileId);

  console.log(profile.programs);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var profile = await client.UserProfiles.Retrieve(profileId);

  Console.WriteLine(profile.Programs);
  ```

  ```go Go
  client := anthropic.NewClient()

  profile, err := client.UserProfiles.Get(
  	context.Background(),
  	profileID,
  	anthropic.UserProfileGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(profile.Programs.RawJSON())
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var profile = client.userProfiles().retrieve(profileId);

  IO.println(profile.programs());
  ```

  ```php PHP
  $client = new Client();

  $profile = $client->userProfiles->retrieve($profileId);

  echo json_encode($profile->programs, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  profile = client.user_profiles.retrieve(profile_id)

  puts profile.programs
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let profile = client.user_profiles().retrieve(&profile_id).await?;

  println!("{:#?}", profile.programs);
  ```
</CodeGroup>

If the status is `pending`, check again later. If it’s `rejected`, that end customer can’t use EFS. For each status, see [Wait for Anthropic’s approval](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-status).

### Send their requests

Send the profile’s ID in the `anthropic-user-profile-id` header, which the SDK sets from a parameter. If you forward end customers’ headers, overwrite this one.

If you use the SDK, [install its Google Cloud support](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed#install-an-sdk-for-accessing-vertex-ai) first. Use your project ID and an endpoint in a region where you saved a bucket, such as `us`. Make the first request a test, and [check that it reaches your bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#verify) before you send real traffic.

<CodeGroup exclude="shell:CLI">
  ```bash cURL
  curl "https://aiplatform.us.rep.googleapis.com/v1/projects/my-project/locations/us/publishers/anthropic/models/claude-fable-5-2:rawPredict" \
    -H "Authorization: Bearer $(gcloud auth print-access-token)" \
    -H "anthropic-user-profile-id: uprof_011CZkZCu8hGbp5mYRQgUmz9" \
    -H "content-type: application/json" \
    -d '{
      "anthropic_version": "2026-10-21",
      "max_tokens": 256,
      "messages": [{"role": "user", "content": "Hello"}]
    }'
  ```

  <CodeGroupItem language="CLI">
    The `ant` CLI doesn’t support Claude Models on Google Cloud (Google managed).
  </CodeGroupItem>

  ```python Python
  from anthropic import AnthropicVertex

  project_id = "my-project"
  profile_id = "uprof_011CZkZCu8hGbp5mYRQgUmz9"

  client = AnthropicVertex(project_id=project_id, region="us")

  message = client.messages.create(
      model="claude-fable-5-2",
      max_tokens=256,
      messages=[{"role": "user", "content": "Hello"}],
      user_profile_id=profile_id,
  )

  print(message)
  ```

  ```typescript TypeScript
  import { AnthropicVertex } from "@anthropic-ai/vertex-sdk";

  const projectId = "my-project";
  const profileId = "uprof_011CZkZCu8hGbp5mYRQgUmz9";

  const client = new AnthropicVertex({ projectId, region: "us" });

  const message = await client.messages.create({
    model: "claude-fable-5-2",
    max_tokens: 256,
    messages: [{ role: "user", content: "Hello" }],
    user_profile_id: profileId
  });

  console.log(message);
  ```

  ```csharp C#
  using Anthropic.Models.Messages;
  using Anthropic.Vertex;

  var projectId = "my-project";
  var profileId = "uprof_011CZkZCu8hGbp5mYRQgUmz9";

  AnthropicVertexClient client = new(new AnthropicVertexCredentials("us", projectId));

  var message = await client.Messages.Create(new()
  {
      Model = Model.ClaudeFable5_2,
      MaxTokens = 256,
      Messages = [new UserMessageParam { Content = "Hello" }],
      UserProfileID = profileId,
  });

  Console.WriteLine(message);
  ```

  ```go Go
  import (
  	"context"
  	"fmt"
  	"log"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  	"github.com/anthropics/anthropic-sdk-go/v2/vertex"
  )

  func main() {
  	projectID := "my-project"
  	profileID := "uprof_011CZkZCu8hGbp5mYRQgUmz9"

  	client := anthropic.NewClient(
  		vertex.WithGoogleAuth(context.Background(), "us", projectID),
  	)

  	message, err := client.Messages.New(context.Background(), anthropic.MessageNewParams{
  		Model:     anthropic.ModelClaudeFable5_2,
  		MaxTokens: 256,
  		Messages: []anthropic.MessageParam{
  			anthropic.NewUserMessage(anthropic.NewTextBlock("Hello")),
  		},
  		UserProfileID: anthropic.String(profileID),
  	})
  	if err != nil {
  		log.Fatal(err)
  	}

  	fmt.Println(message.RawJSON())
  }
  ```

  ```java Java
  import com.anthropic.models.messages.MessageCreateParams;
  import com.anthropic.models.messages.Model;
  import com.anthropic.vertex.backends.VertexBackend;
  import com.google.auth.oauth2.GoogleCredentials;

  void main() throws IOException {
      var projectId = "my-project";
      var profileId = "uprof_011CZkZCu8hGbp5mYRQgUmz9";

      AnthropicClient client = AnthropicOkHttpClient.builder()
          .backend(VertexBackend.builder()
              .googleCredentials(GoogleCredentials.getApplicationDefault()
                  .createScoped("https://www.googleapis.com/auth/cloud-platform"))
              .region("us")
              .project(projectId)
              .build())
          .build();

      var params = MessageCreateParams.builder()
          .model(Model.CLAUDE_FABLE_5_2)
          .maxTokens(256)
          .addUserMessage("Hello")
          .userProfileId(profileId)
          .build();
      var message = client.messages().create(params);

      IO.println(message);
  }
  ```

  ```php PHP
  use Anthropic\Messages\Model;
  use Anthropic\Vertex\Client;

  $projectId = 'my-project';
  $profileId = 'uprof_011CZkZCu8hGbp5mYRQgUmz9';

  $client = Client::fromEnvironment(region: 'us', projectId: $projectId);

  $message = $client->messages->create(
      model: Model::CLAUDE_FABLE_5_2,
      maxTokens: 256,
      messages: [['role' => 'user', 'content' => 'Hello']],
      userProfileID: $profileId,
  );

  echo json_encode($message, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  project_id = "my-project"
  profile_id = "uprof_011CZkZCu8hGbp5mYRQgUmz9"

  client = Anthropic::VertexClient.new(region: "us", project_id: project_id)

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_FABLE_5_2,
    max_tokens: 256,
    messages: [{ role: :user, content: "Hello" }],
    user_profile_id: profile_id
  )

  puts message
  ```

  ```rust Rust
  // cargo add anthropic --features vertex
  use anthropic::{
      platforms::vertex,
      types::messages::{MessageCreateParams, MessageParam, Model},
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let project_id = "my-project";
      let profile_id = "uprof_011CZkZCu8hGbp5mYRQgUmz9";

      let client = vertex::ClientBuilder::from_env()
          .region("us")
          .project(project_id)
          .build()?;

      let messages = [MessageParam::user("Hello")];
      let params = MessageCreateParams::builder()
          .model(Model::ClaudeFable5_2)
          .max_tokens(256)
          .messages(messages)
          .user_profile_id(profile_id)
          .build();
      let message = client.messages().create(params).await?;

      println!("{message:#?}");
      Ok(())
  }
  ```
</CodeGroup>

## Verify

Within a few minutes of your test request, a new file should appear in your bucket:

```bash
gcloud storage ls --long --recursive gs://YOUR_BUCKET_US/slab/
```

### If the request fails

Check the error:

* **`storage_bucket_required`:** Check that the region’s bucket is active and that you [turned on EFS for the project](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#turn-on-efs).
* **`storage_not_approved`:** Check that the request names an active profile. A new profile can take a minute or more to reach Google Cloud.

## Review Safety Cases

When automated review finds possible misuse, a [Safety Case](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases) appears in `gs://YOUR_BUCKET/review-cases/`. Respond within 7 calendar days, or [Anthropic may take action](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#enforcement). To respond:

1. [Investigate the Safety Case](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#investigate).
2. Save a [response file](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#response-file) in the same bucket, at `gs://YOUR_BUCKET/review-responses/CASE_ID.json`, where `CASE_ID` is the Safety Case’s `id`.

Claude Models on Google Cloud (Google managed) differs from the linked pages in three ways:

* The paths are the ones shown here, with no organization ID.
* A Safety Case’s ID is a UUID that doesn’t start with `rvc_`.
* The Safety Cases API isn’t available.

## Keep access working

All end customers in your project share its bucket and key for each region. If either is unavailable, it affects every end customer who uses it, and no one else.

* **Bucket unavailable:** Restore access and tell your account team right away. After a grace period of up to 24 hours, those end customers’ requests to the [models that EFS covers](https://docs.cloud.google.com/gemini/platform/models/partner-models/claude/enterprise-frontier-safeguards) are refused. Records that can’t be written within 72 hours are lost.
* **Key unavailable:** Within about an hour, those end customers’ requests to any Claude model can be refused, until the key works again.

### Replace a bucket or key

<Warning>
  After you replace a key or bucket, [keep the old one working](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-google-cloud-agent-platform#keep-an-old-key-or-bucket-working) until it expires. Anthropic still needs it for the data already stored.
</Warning>

To replace a bucket:

1. Respond to its open Safety Cases and wait until they close.
2. Add a second module block and output to `main.tf` under new names, and [run the Terraform commands again](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#create-buckets).
3. [Set up the new bucket’s notifications](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#set-up-notifications).
4. [Sign in as an admin](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#sign-in) and [save the new bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#save-buckets-and-keys).

To replace a key, [create another key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#create-key) and save it the same way.

## Special cases

Onboarding changes in these cases:

| Case | What to do |
| ----- | ----- |
| The end customer already has a user profile | [Mark it as eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer) instead of creating one. |
| They [buy API access from you](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#decide-who-gets-a-profile) | Create their profile with `access_type` (java, php: `accessType`; csharp, go: `AccessType`) set to `passthrough`. |
| They serve Claude to their own customers | Follow the [customer eligibility rules](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules). |
| They need their own bucket | Follow [If an end customer holds the key and bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#end-customer-keys-and-buckets). |
| The people who use your product can’t prompt the model | Follow the [rules for those products](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#if-your-end-users-cant-prompt-the-model). |

### If you use domain-restricted sharing or VPC Service Controls

Domain-restricted sharing and VPC Service Controls can block setup. If you use either, talk to your Anthropic account team first. Your Google Cloud account team can help too.

A VPC Service Controls perimeter must allow the EFS service accounts. They’re listed in `cms-setup/accounts.tf` in the [Terraform module](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#get-approved), and in the commands that [link a project](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#link-projects) and [give access to your key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-claude-on-google-cloud#create-key).

### If a request shouldn’t use EFS

On the [models that EFS covers](https://docs.cloud.google.com/gemini/platform/models/partner-models/claude/enterprise-frontier-safeguards), your EFS project refuses requests without an active profile. Use other projects for your own traffic and for end customers without EFS.

### If an end customer holds the key and bucket

Ask your account team for the full steps first. You set the key and bucket on the end customer’s user profile with the data controls API, which is in beta. Their Safety Cases go to their bucket.

These rules apply when an end customer holds their own key and bucket:

* **Before you set a key or bucket:** The end customer proves that they own the Google Cloud project that holds it, and Anthropic approves the end customer. Until then, setting it returns a 400 error.
* **Projects that send requests:** Don’t use the project where you saved your bucket. Ask your account team to set up the projects that send the end customer’s Messages API requests. Those projects must have no EFS bucket set, and no other organization can use them for EFS. Otherwise, the requests might fail, or the end customer’s data might never reach their bucket.
* **Project that holds the buckets:** A project can hold EFS buckets for only one organization, and buckets that you set on a profile count as yours. If another organization has had EFS buckets there in the last 33 days, have the end customer use a separate project. That organization might be the end customer’s own or another platform’s.

<Warning>
  After you replace, remove, or turn off a key or bucket through this API, its holder must keep it working in Google Cloud. Anthropic still needs it for the data already stored. [Keep an old key or bucket working](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-google-cloud-agent-platform#keep-an-old-key-or-bucket-working) says for how long.
</Warning>

To update the settings, use the credential of a user or service account that has the admin role in your Anthropic organization. The [API reference](https://platform.claude.com/docs/en/api/beta/user_profiles/providers/google/data_controls) has the calls. If they return a 404 error, ask your account team.

## More on EFS for your customers

<CardGroup cols={2}>
  <Card title="Offer EFS to your customers" icon="shield" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms">
    How EFS for your customers works.
  </Card>

  <Card title="Track approval status" icon="sliders" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#respond-to-status-changes">
    Find out when an end customer’s approval changes.
  </Card>

  <Card title="Use the newest eligibility list" icon="list" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#check-for-new-versions">
    What a new version means for your end customers.
  </Card>

  <Card title="End EFS for a customer" icon="lock" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-offboard#remove-a-mark">
    Move their traffic and remove the eligibility mark.
  </Card>
</CardGroup>
