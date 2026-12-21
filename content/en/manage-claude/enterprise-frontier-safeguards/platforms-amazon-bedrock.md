---
title: Offer Enterprise Frontier Safeguards on Amazon Bedrock
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock
description: Become an Enterprise Frontier Safeguards platform on Amazon Bedrock, onboard each end customer, send their requests, and review Safety Cases.
---

[Enterprise Frontier Safeguards (EFS)](https://www.anthropic.com/news/enterprise-frontier-safeguards) keeps retained prompts and responses in storage that the customer controls. This guide is for platforms: companies that serve Claude to their own customers (“end customers”) through Amazon Bedrock. The steps apply to [the models that EFS covers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#availability). For background, see [Offer Enterprise Frontier Safeguards to your customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms) and [what differs on Amazon Bedrock](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#differences).

Each end customer who uses EFS is isolated in their own Bedrock project in your AWS account. You link that project to a user profile, which identifies the end customer to Anthropic. That way, Anthropic can isolate an issue with one end customer from the others.

<Frame>
  ![Two end customers, each with their own user profile linked to their own Bedrock project in your AWS account](https://platform.claude.com/docs/images/efs-for-your-customers-amazon-bedrock.svg)

  Two end customers, A and B, are side by side. Each has their own user profile in your Anthropic organization, linked to their own Bedrock project in your AWS account. Enterprise Frontier Safeguards (EFS) is on for each project and off for the account.
</Frame>

## Prerequisites

You need the following:

* An AWS account for your customers’ traffic
* An AWS role whose permissions include `sts:GetWebIdentityToken` and `sts:TagGetWebIdentityToken`
* AWS CLI 2.42.0 or later
* An Anthropic organization, with the [`ant` CLI signed in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication) as an Organization Admin
* Permission to apply as a platform, from your Anthropic and AWS account teams

Do not use EFS for traffic that includes protected health information (PHI), even if you have a Business Associate Agreement (BAA) with your cloud provider. If your company has a BAA with Anthropic, EFS is not currently available for your organization on this platform.

<Warning>
  Don’t use an AWS account that has EFS for your own traffic or one that has zero data retention. These steps turn off EFS and Enterprise Data Controls for the account, which could end its zero data retention too.
</Warning>

## 1. Become an EFS platform

### Apply

Turn on outbound identity federation in your AWS account, which lets AWS confirm to Anthropic that the account is yours:

```bash
aws iam enable-outbound-web-identity-federation
```

Then, start the application:

```bash
aws bedrock start-trusted-access-program-account-application \
  --program-identifier anthropic-efs-platform \
  --region us-east-1
```

Within an hour, open this link with the `applicationToken` from the response. Treat the link as a secret.

```text wrap
https://portal.anthropic.com/partner-login/aws#applicationToken=<application token>
```

The link opens the Verification Portal. After an AWS account is linked to an Anthropic organization there, you can’t unlink it yourself.

1. Sign in to the Anthropic organization that will hold your user profiles.
2. Link your AWS account and apply to be a platform.
3. [Accept the EFS terms](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-set-up#sign-the-terms) for customer use, then return to this page.

### Wait for approval

Anthropic reviews your application. You’re approved when this returns the status `eligible`:

```bash
aws bedrock get-trusted-access-program \
  --program-identifier anthropic-efs-platform \
  --region us-east-1
```

### Turn off EFS and Enterprise Data Controls for the account

EFS should be on only for the projects of eligible end customers. Each end customer must be isolated in their own project, and you attest to each one’s eligibility separately. Turning on EFS for your whole account or AWS Organization defeats that isolation. It can also make requests that don’t name a linked project fail with a 400 error.

Turn off both EFS and [Enterprise Data Controls](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview#enterprise-data-controls) so that your account doesn’t inherit them if your AWS Organization enrolls:

```bash
aws bedrock put-trusted-access-program-account-enrollment \
  --program-identifier anthropic-efs \
  --opt-in disabled \
  --region us-east-1

aws bedrock put-trusted-access-program-account-enrollment \
  --program-identifier anthropic-edc \
  --opt-in disabled \
  --region us-east-1
```

### Enroll as a platform

Enroll your AWS account in the platform program:

```bash
aws bedrock put-trusted-access-program-account-enrollment \
  --program-identifier anthropic-efs-platform \
  --opt-in enabled \
  --region us-east-1
```

## 2. Set up a bucket and key

For each [eligible end customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#check-eligibility), decide who holds the S3 bucket and KMS key. Whoever holds them also [reviews Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#review-safety-cases).

| End customer | Where their data is stored | Who reviews Safety Cases |
| ----- | ----- | ----- |
| Eligible, you hold the bucket and key | Your bucket | You |
| Eligible, they hold the bucket and key | Their bucket | The end customer |
| [Not eligible](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#without-efs) | Amazon’s storage | Amazon |

### Create the bucket and key

Whoever holds the bucket and key follows [AWS’s bucket and key instructions](https://docs.aws.amazon.com/bedrock/latest/userguide/anthropic-efs-enterprise-data-controls.html#efs-edc-setup) with these settings:

* **Account:** If you hold the bucket, use the AWS account that makes the requests. In any other account, your transcripts can leave out your system prompt and tool definitions.
* **Region:** Use the Region where you’ll create the end customer’s project.
* **Policies:** Set `aws:SourceAccount` in the bucket and key policies to your platform’s AWS account ID, not the end customer’s.
* **Notifications:** Set up S3 event notifications for `review-cases/` and `review-notices/` so that no Safety Case goes unnoticed.

Don’t set either of the following. AWS accepts such a bucket, but deliveries to it fail.

* An Object Lock default retention
* A bucket policy that denies uploads without an encryption header

### If the end customer holds the bucket and key

The end customer gives your AWS role this access so that you can [save the bucket on their project](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#save-bucket-and-key):

* `s3:GetObject` and `s3:PutObject`, only on `amazon-bedrock-retention-storage-validation/*`
* `kms:GenerateDataKey` and `kms:Decrypt` on the key

The transcripts that the end customer receives leave out your system prompt and tool definitions. Don’t put their users’ content in the system prompt, because their reviewers won’t see it. For more, read [What your customer can see](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket#what-your-customer-can-see).

## 3. Onboard an end customer

Repeat this step for each end customer who uses EFS, after you’ve chosen or [set up their bucket and key](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#bucket-and-key). If they already have a user profile, buy API access from you, or serve Claude to their own customers, first read [Other kinds of end customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#other-end-customers).

### Check that they’re eligible

The [eligibility check](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-eligibility) is the same as on Claude Platform. Get the ID of Anthropic’s newest eligibility list, which starts with `elst_`:

<CodeGroup>
  <CodeGroupItem>
    The cURL samples that call the Claude API get an access token from [CLI sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication). A workload, such as a server, sends its [federation token](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) in the `Authorization` header instead.

    ```bash cURL
    curl "https://api.anthropic.com/v1/user_profiles/eligibility_lists?policy=efs_edc_20261119&limit=1" \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21" \
      -H "anthropic-beta: platform-efs-attestation-2026-11-05"
    ```
  </CodeGroupItem>

  ```bash CLI
  ant beta:user-profiles:eligibility-lists list \
    --policy efs_edc_20261119 \
    --limit 1 \
    --max-items 1
  ```

  ```python Python
  client = anthropic.Anthropic()

  page = client.beta.user_profiles.eligibility_lists.list(
      policy="efs_edc_20261119",
      limit=1,
  )

  for version in page.data:
      print(version.id, version.file.size_bytes, version.file.sha256)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const page = await client.beta.userProfiles.eligibilityLists.list({
    policy: "efs_edc_20261119",
    limit: 1
  });

  for (const version of page.data) {
    console.log(version.id, version.file.size_bytes, version.file.sha256);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Beta.UserProfiles.EligibilityLists.List(
      new() { Policy = "efs_edc_20261119", Limit = 1 }
  );

  foreach (var version in page.Items)
  {
      Console.WriteLine($"{version.ID} {version.File.SizeBytes} {version.File.Sha256}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  page, err := client.Beta.UserProfiles.EligibilityLists.List(
  	context.Background(),
  	anthropic.BetaUserProfileEligibilityListListParams{
  		Policy: "efs_edc_20261119",
  		Limit:  anthropic.Int(1),
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  for _, version := range page.Data {
  	fmt.Println(version.ID, version.File.SizeBytes, version.File.Sha256)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.userprofiles.eligibilitylists.EligibilityListListParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = EligibilityListListParams.builder()
          .policy("efs_edc_20261119")
          .limit(1)
          .build();
      var page = client.beta().userProfiles().eligibilityLists().list(params);

      for (var version : page.data()) {
          IO.println(version.id() + " " + version.file().sizeBytes() + " " + version.file().sha256());
      }
  }
  ```

  ```php PHP
  $client = new Client();

  $page = $client->beta->userProfiles->eligibilityLists->list(
      policy: 'efs_edc_20261119',
      limit: 1,
  );

  foreach ($page->getItems() as $version) {
      echo "{$version->id} {$version->file->sizeBytes} {$version->file->sha256}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  page = client.beta.user_profiles.eligibility_lists.list(
    policy: "efs_edc_20261119",
    limit: 1
  )

  page.data.each do |version|
    puts "#{version.id} #{version.file.size_bytes} #{version.file.sha256}"
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = EligibilityListListParams::new("efs_edc_20261119").limit(1);
  let lists = client.beta().user_profiles().eligibility_lists();
  let page = lists.list(params).await?;

  for version in page.data {
      let file = version.file;
      println!("{} {} {}", version.id, file.size_bytes, file.sha256);
  }
  ```
</CodeGroup>

[Download the list](https://platform.claude.com/docs/en/api/beta/user_profiles/eligibility_lists/download) to your own systems and [look for the end customer in it](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#match-your-end-customers). Your Anthropic account team has a script for this. If the end customer isn’t on the list, ask your account team.

### Create their user profile

Create the profile and attest that the end customer is on the list. Use the list ID from the previous step:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/user_profiles \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: platform-efs-attestation-2026-11-05" \
    -H "content-type: application/json" \
    -d '{
      "name": "Example Co",
      "policy_attestations": {
        "efs_edc_20261119": {
          "type": "list",
          "eligibility_list_id": "elst_011CZkZEw1jJdr7oATSiWoB2"
        }
      }
    }'
  ```

  ```bash CLI
  ant beta:user-profiles create \
    --name "Example Co" \
    --beta platform-efs-attestation-2026-11-05 <<YAML
  policy_attestations:
    efs_edc_20261119:
      type: list
      eligibility_list_id: elst_011CZkZEw1jJdr7oATSiWoB2
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  profile = client.beta.user_profiles.create(
      name="Example Co",
      policy_attestations={
          "efs_edc_20261119": {
              "type": "list",
              "eligibility_list_id": "elst_011CZkZEw1jJdr7oATSiWoB2",
          },
      },
      betas=["platform-efs-attestation-2026-11-05"],
  )

  print(profile.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const profile = await client.beta.userProfiles.create({
    name: "Example Co",
    policy_attestations: {
      efs_edc_20261119: {
        type: "list",
        eligibility_list_id: "elst_011CZkZEw1jJdr7oATSiWoB2"
      }
    },
    betas: ["platform-efs-attestation-2026-11-05"]
  });

  console.log(profile.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.UserProfiles;

  AnthropicClient client = new();

  var profile = await client.Beta.UserProfiles.Create(
      new()
      {
          Name = "Example Co",
          PolicyAttestations = new Dictionary<string, BetaUserProfilePolicyAttestationParams?>
          {
              ["efs_edc_20261119"] = new BetaUserProfilePolicyAttestationListMatch(
                  "elst_011CZkZEw1jJdr7oATSiWoB2"
              ),
          },
          Betas = ["platform-efs-attestation-2026-11-05"],
      }
  );

  Console.WriteLine(profile.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  profile, err := client.Beta.UserProfiles.New(
  	context.Background(),
  	anthropic.BetaUserProfileNewParams{
  		Name: anthropic.String("Example Co"),
  		PolicyAttestations: map[string]anthropic.BetaUserProfilePolicyAttestationParamsUnion{
  			"efs_edc_20261119": anthropic.BetaUserProfilePolicyAttestationParamsOfList(
  				"elst_011CZkZEw1jJdr7oATSiWoB2",
  			),
  		},
  		Betas: []anthropic.AnthropicBeta{"platform-efs-attestation-2026-11-05"},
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
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var attestations = UserProfileCreateParams.PolicyAttestations.builder()
          .putAdditionalProperty("efs_edc_20261119", JsonValue.from(Map.of(
              "type", "list",
              "eligibility_list_id", "elst_011CZkZEw1jJdr7oATSiWoB2")))
          .build();
      var params = UserProfileCreateParams.builder()
          .name("Example Co")
          .policyAttestations(attestations)
          .addBeta("platform-efs-attestation-2026-11-05")
          .build();
      var profile = client.beta().userProfiles().create(params);

      IO.println(profile.id());
  }
  ```

  ```php PHP
  use Anthropic\Beta\UserProfiles\BetaUserProfilePolicyAttestationListMatch;

  $client = new Client();

  $profile = $client->beta->userProfiles->create(
      name: 'Example Co',
      policyAttestations: [
          'efs_edc_20261119' => BetaUserProfilePolicyAttestationListMatch::with(
              eligibilityListID: 'elst_011CZkZEw1jJdr7oATSiWoB2',
          ),
      ],
      betas: ['platform-efs-attestation-2026-11-05'],
  );

  echo $profile->id, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  profile = client.beta.user_profiles.create(
    name: "Example Co",
    policy_attestations: {
      efs_edc_20261119: {
        type: :list,
        eligibility_list_id: "elst_011CZkZEw1jJdr7oATSiWoB2"
      }
    },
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
      let client = Client::from_env()?;

      let attestation = BetaUserProfilePolicyAttestationParams::list("elst_011CZkZEw1jJdr7oATSiWoB2");
      let params = UserProfileCreateParams::new()
          .name("Example Co")
          .policy_attestations([("efs_edc_20261119", attestation)])
          .add_beta(AnthropicBeta::PlatformEfsAttestation2026_11_05);
      let profile = client.beta().user_profiles().create(params).await?;

      println!("{}", profile.id);
      Ok(())
  }
  ```
</CodeGroup>

Store the profile’s ID, which starts with `uprof_`, as `PROFILE_ID`. Before you go on, [wait for Anthropic to approve the profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#check-status). Retrieve it and check that `programs.efs.status` (csharp, go: `Programs.Efs.Status`) is `active`:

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

### Create their project

Create a Bedrock project for this end customer alone:

```bash
aws bedrock create-project \
  --name example-co \
  --data-retention mode=aws_review \
  --region us-east-1
```

Keep the project’s ID (`PROJECT_ID`) and ARN from the response.

Never reuse a project or user profile for another end customer.

### Link the project to the profile

Get a new application token for the project. The token lasts about an hour.

```bash
aws bedrock start-trusted-access-program-project-application \
  --program-identifier anthropic-efs \
  --project-identifier "$PROJECT_ID" \
  --region us-east-1
```

Store the response’s `applicationToken` in the `APPLICATION_TOKEN` environment variable.

Then, link the project and the profile with a credential that belongs to an Organization Admin. The SDK has no method for this endpoint, so send a custom request. Put the profile’s ID in the path, and set `workspace_arn` to the project’s ARN, exactly as AWS returned it:

<CodeGroup exclude="shell:CLI">
  ```bash cURL
  curl "https://api.anthropic.com/v1/user_profiles/$PROFILE_ID/providers/aws/bedrock_workspaces" \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: user-profiles-bedrock-workspaces-2026-10-21" \
    -H "content-type: application/json" \
    -d @- <<JSON
  {
    "workspace_arn": "arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456",
    "application_token": "$APPLICATION_TOKEN"
  }
  JSON
  ```

  <CodeGroupItem language="CLI">
    The `ant` CLI has no command for this request. Use cURL, which works with your CLI sign-in.
  </CodeGroupItem>

  ```python Python
  client = anthropic.Anthropic()

  profile_id = "uprof_011CZkZCu8hGbp5mYRQgUmz9"

  link = client.post(
      f"/v1/user_profiles/{profile_id}/providers/aws/bedrock_workspaces",
      cast_to=object,
      body={
          "workspace_arn": "arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456",
          "application_token": os.environ["APPLICATION_TOKEN"],
      },
      options={
          "headers": {"anthropic-beta": "user-profiles-bedrock-workspaces-2026-10-21"},
      },
  )

  print(link)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const profileId = "uprof_011CZkZCu8hGbp5mYRQgUmz9";

  const response = await client.post(
    `/v1/user_profiles/${profileId}/providers/aws/bedrock_workspaces`,
    {
      headers: { "anthropic-beta": "user-profiles-bedrock-workspaces-2026-10-21" },
      body: {
        workspace_arn: "arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456",
        application_token: process.env.APPLICATION_TOKEN
      }
    }
  );

  console.log(response);
  ```

  ```csharp C#
  using System.Text;
  using System.Text.Json.Nodes;

  var profileId = "uprof_011CZkZCu8hGbp5mYRQgUmz9";
  // Set ANTHROPIC_AUTH_TOKEN to the output of `ant auth print-credentials --access-token`
  var authToken = Environment.GetEnvironmentVariable("ANTHROPIC_AUTH_TOKEN");

  using HttpClient http = new();
  http.DefaultRequestHeaders.Authorization = new("Bearer", authToken);
  http.DefaultRequestHeaders.Add("anthropic-version", "2026-10-21");
  http.DefaultRequestHeaders.Add("anthropic-beta", "user-profiles-bedrock-workspaces-2026-10-21");

  JsonObject body = new()
  {
      ["workspace_arn"] = "arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456",
      ["application_token"] = Environment.GetEnvironmentVariable("APPLICATION_TOKEN"),
  };

  using var response = await http.PostAsync(
      $"https://api.anthropic.com/v1/user_profiles/{profileId}/providers/aws/bedrock_workspaces",
      new StringContent(body.ToJsonString(), Encoding.UTF8, "application/json")
  );

  Console.WriteLine(await response.Content.ReadAsStringAsync());
  ```

  ```go Go
  client := anthropic.NewClient()

  var response []byte
  err := client.Post(
  	context.Background(),
  	"/v1/user_profiles/uprof_011CZkZCu8hGbp5mYRQgUmz9/providers/aws/bedrock_workspaces",
  	map[string]string{
  		"workspace_arn":     "arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456",
  		"application_token": os.Getenv("APPLICATION_TOKEN"),
  	},
  	&response,
  	option.WithHeader("anthropic-beta", "user-profiles-bedrock-workspaces-2026-10-21"),
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(string(response))
  ```

  ```java Java
  import com.anthropic.core.http.HttpMethod;
  import com.anthropic.core.http.HttpRequest;
  import com.anthropic.core.http.HttpRequestBody;

  void main() throws IOException {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();
      var options = client.options();

      var request = HttpRequest.builder()
          .method(HttpMethod.POST)
          .baseUrl(options.baseUrl())
          .addPathSegments("v1", "user_profiles", "uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .addPathSegments("providers", "aws", "bedrock_workspaces")
          .headers(options.headers())
          .putHeader("anthropic-version", "2026-10-21")
          .putHeader("anthropic-beta", "user-profiles-bedrock-workspaces-2026-10-21")
          .body(HttpRequestBody.ofJson(Map.of(
              "workspace_arn", "arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456",
              "application_token", System.getenv("APPLICATION_TOKEN"))))
          .build();

      try (var response = options.httpClient().execute(request)) {
          IO.println(new String(response.body().readAllBytes()));
      }
  }
  ```

  ```php PHP
  $client = new Client();

  $response = $client->request(
      method: 'post',
      path: '/v1/user_profiles/uprof_011CZkZCu8hGbp5mYRQgUmz9/providers/aws/bedrock_workspaces',
      headers: ['anthropic-beta' => 'user-profiles-bedrock-workspaces-2026-10-21'],
      body: [
          'workspace_arn' => 'arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456',
          'application_token' => getenv('APPLICATION_TOKEN'),
      ],
  );

  echo $response->getBody(), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new
  profile_id = "uprof_011CZkZCu8hGbp5mYRQgUmz9"

  response = client.request(
    method: :post,
    path: "/v1/user_profiles/#{profile_id}/providers/aws/bedrock_workspaces",
    headers: { "anthropic-beta" => "user-profiles-bedrock-workspaces-2026-10-21" },
    body: {
      workspace_arn: "arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456",
      application_token: ENV.fetch("APPLICATION_TOKEN")
    }
  )

  puts response
  ```

  ```rust Rust
  use anthropic::Client;
  use serde_json::{Value, json};

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let profile_id = "uprof_011CZkZCu8hGbp5mYRQgUmz9";
      let token = std::env::var("APPLICATION_TOKEN").expect("APPLICATION_TOKEN must be set");

      let path = format!("/v1/user_profiles/{profile_id}/providers/aws/bedrock_workspaces");
      let beta = "user-profiles-bedrock-workspaces-2026-10-21";
      let response: Value = client
          .post(path)
          .header("anthropic-beta", beta)
          .json_body(&json!({
              "workspace_arn": "arn:aws:bedrock:us-east-1:123456789012:project/proj_abc123def456",
              "application_token": token,
          }))
          .await?;

      println!("{response:#}");
      Ok(())
  }
  ```
</CodeGroup>

A successful response has an ID that starts with `bewo_`.

### Save the bucket and key on the project

Save them on each project, not on your account. Use the key’s ARN, the bucket’s ARN, and the ID of the account that owns the bucket:

```bash
aws bedrock put-project-data-retention-storage \
  --project-identifier "$PROJECT_ID" \
  --model-provider anthropic \
  --storage-destination customer_managed \
  --storage-configuration "kmsKeyArn=arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab,s3BucketArn=arn:aws:s3:::amzn-s3-demo-bucket,s3BucketOwner=111122223333" \
  --region us-east-1
```

If AWS returns a `ConflictException`, Anthropic’s approval hasn’t reached AWS yet. Try again in a few minutes.

### Turn on EFS for the project

Enroll the project in EFS:

```bash
aws bedrock put-trusted-access-program-project-enrollment \
  --program-identifier anthropic-efs \
  --project-identifier "$PROJECT_ID" \
  --opt-in enabled \
  --region us-east-1
```

## 4. Send requests

Send every EFS request to the `bedrock-runtime` endpoint in the project’s Region, and name both the project and its linked user profile. With a missing or different profile, the request fails with a 400 error. A request that names no project can be served without EFS and with no error.

With the Anthropic SDK, [install the latest version and its Bedrock package](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#install-an-sdk). Its `bedrock-runtime` client calls `InvokeModel`, so send the project ID in the `X-Amzn-Bedrock-ProjectIdentifier` header. The SDK’s workspace ID argument doesn’t name the project.

<CodeGroup exclude="shell:CLI">
  ```bash cURL
  curl https://bedrock-runtime.us-east-1.amazonaws.com/anthropic/v1/messages \
    --aws-sigv4 "aws:amz:us-east-1:bedrock" \
    -u "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN" \
    -H "content-type: application/json" \
    -H "anthropic-version: 2023-06-01" \
    -H "anthropic-workspace-id: proj_abc123def456" \
    -d '{
      "model": "us.anthropic.claude-fable-5-2",
      "max_tokens": 128,
      "messages": [{"role": "user", "content": "Hello"}],
      "user_profile_id": "uprof_011CZkZCu8hGbp5mYRQgUmz9"
    }'
  ```

  <CodeGroupItem language="CLI">
    The `ant` CLI can’t name a Bedrock project on this request. Use cURL or the SDK.
  </CodeGroupItem>

  ```python Python
  from anthropic import AnthropicBedrock

  client = AnthropicBedrock(aws_region="us-east-1")

  message = client.messages.create(
      model="us.anthropic.claude-fable-5-2",
      max_tokens=128,
      messages=[{"role": "user", "content": "Hello"}],
      user_profile_id="uprof_011CZkZCu8hGbp5mYRQgUmz9",
      extra_headers={"X-Amzn-Bedrock-ProjectIdentifier": "proj_abc123def456"},
  )

  print(message.content)
  ```

  ```typescript TypeScript
  import { AnthropicBedrock } from "@anthropic-ai/bedrock-sdk";

  const client = new AnthropicBedrock({ awsRegion: "us-east-1" });

  const message = await client.messages.create(
    {
      model: "us.anthropic.claude-fable-5-2",
      max_tokens: 128,
      messages: [{ role: "user", content: "Hello" }],
      user_profile_id: "uprof_011CZkZCu8hGbp5mYRQgUmz9"
    },
    { headers: { "X-Amzn-Bedrock-ProjectIdentifier": "proj_abc123def456" } }
  );

  console.log(message);
  ```

  ```csharp C#
  using Anthropic.Bedrock;
  using Anthropic.Models.Messages;

  // Set AWS_REGION to us-east-1
  AnthropicBedrockClient client = new(
      await AnthropicBedrockCredentialsHelper.FromEnv()
          ?? throw new InvalidOperationException("AWS credentials not configured.")
  );

  var message = await client
      .WithOptions(options =>
          options with
          {
              ExtraHeaders = new Dictionary<string, string>
              {
                  ["X-Amzn-Bedrock-ProjectIdentifier"] = "proj_abc123def456",
              },
          }
      )
      .Messages.Create(
          new()
          {
              Model = "us.anthropic.claude-fable-5-2",
              MaxTokens = 128,
              Messages = [new UserMessageParam { Content = "Hello" }],
              UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9",
          }
      );

  Console.WriteLine(message);
  ```

  ```go Go
  import (
  	"context"
  	"fmt"
  	"log"

  	"github.com/anthropics/anthropic-sdk-go/v2"
  	"github.com/anthropics/anthropic-sdk-go/v2/bedrock"
  	"github.com/anthropics/anthropic-sdk-go/v2/option"
  	"github.com/aws/aws-sdk-go-v2/config"
  )

  func main() {
  	ctx := context.Background()
  	client := anthropic.NewClient(
  		bedrock.WithLoadDefaultConfig(ctx, config.WithRegion("us-east-1")),
  	)

  	message, err := client.Messages.New(
  		ctx,
  		anthropic.MessageNewParams{
  			Model:     "us.anthropic.claude-fable-5-2",
  			MaxTokens: 128,
  			Messages: []anthropic.MessageParam{
  				anthropic.NewUserMessage(anthropic.NewTextBlock("Hello")),
  			},
  			UserProfileID: anthropic.String("uprof_011CZkZCu8hGbp5mYRQgUmz9"),
  		},
  		option.WithHeader("X-Amzn-Bedrock-ProjectIdentifier", "proj_abc123def456"),
  	)
  	if err != nil {
  		log.Fatal(err)
  	}

  	fmt.Println(message.RawJSON())
  }
  ```

  ```java Java
  import com.anthropic.bedrock.backends.BedrockBackend;
  import com.anthropic.models.messages.MessageCreateParams;
  import software.amazon.awssdk.auth.credentials.DefaultCredentialsProvider;
  import software.amazon.awssdk.regions.Region;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.builder()
          .backend(BedrockBackend.builder()
              .awsCredentialsProvider(DefaultCredentialsProvider.builder().build())
              .region(Region.US_EAST_1)
              .build())
          .build();

      var params = MessageCreateParams.builder()
          .model("us.anthropic.claude-fable-5-2")
          .maxTokens(128L)
          .addUserMessage("Hello")
          .userProfileId("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .putAdditionalHeader("X-Amzn-Bedrock-ProjectIdentifier", "proj_abc123def456")
          .build();
      var message = client.messages().create(params);

      IO.println(message.content());
  }
  ```

  ```php PHP
  use Anthropic\Bedrock\Client as BedrockClient;

  $client = BedrockClient::fromEnvironment(region: 'us-east-1');

  $message = $client->messages->create(
      maxTokens: 128,
      messages: [['role' => 'user', 'content' => 'Hello']],
      model: 'us.anthropic.claude-fable-5-2',
      userProfileID: 'uprof_011CZkZCu8hGbp5mYRQgUmz9',
      requestOptions: [
          'extraHeaders' => [
              'X-Amzn-Bedrock-ProjectIdentifier' => 'proj_abc123def456',
          ],
      ],
  );

  echo json_encode($message, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  # Requires the aws-sdk-bedrockruntime gem
  client = Anthropic::BedrockClient.new(aws_region: "us-east-1")

  message = client.messages.create(
    model: "us.anthropic.claude-fable-5-2",
    max_tokens: 128,
    messages: [{ role: "user", content: "Hello" }],
    user_profile_id: "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    request_options: {
      extra_headers: { "X-Amzn-Bedrock-ProjectIdentifier" => "proj_abc123def456" }
    }
  )

  puts message
  ```

  ```rust Rust
  // cargo add anthropic --features bedrock
  use anthropic::{
      platforms::bedrock,
      types::messages::{MessageCreateParams, MessageParam},
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = bedrock::ClientBuilder::from_env()
          .region("us-east-1")
          .build()?;

      let model = "us.anthropic.claude-fable-5-2";
      let params = MessageCreateParams::builder()
          .model(model)
          .max_tokens(128)
          .messages([MessageParam::user("Hello")])
          .user_profile_id("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .build();
      let message = client
          .messages()
          .create(params)
          .header("X-Amzn-Bedrock-ProjectIdentifier", "proj_abc123def456")
          .await?;

      println!("{}", message.text());
      Ok(())
  }
  ```
</CodeGroup>

Each API, including its streaming version, takes the two IDs in its own way:

| API | Project ID | `user_profile_id` |
| ----- | ----- | ----- |
| Messages | `anthropic-workspace-id` header | Body |
| `InvokeModel` | `X-Amzn-Bedrock-ProjectIdentifier` header | Body |
| `Converse` | `projectIdentifier` in the body | `additionalModelRequestFields` |

In an AWS SDK, pass the project ID as `projectIdentifier`. A request that names an end customer’s project can’t use an application inference profile.

## Review Safety Cases

When automated review finds possible misuse, a Case file appears in the bucket under `review-cases/`. It lists the flagged transcripts. Whoever holds the bucket should:

1. Read the transcripts and [investigate the Safety Case](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#investigate).
2. Within 7 calendar days of the Case’s arrival, save a response as `review-responses/CASE_ID.json`, with the Case’s ID as `CASE_ID`. Use only the following fields, because a response with other fields is dropped.

```json
{
  "schema_version": 1,
  "case_id": "<id from the Case file>",
  "submitted_at": "2026-12-17T19:12:40Z",
  "determination": "no_violation",
  "policy_categories": [],
  "verdicts": []
}
```

For a violation, set `determination` to `violation` and copy the Case’s `policy_categories` that you confirmed, up to four. If none fits, use the category `other`.

If an end customer’s Safety Cases go unanswered and Anthropic can’t reach you, that end customer might lose access to [the models that EFS covers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#availability). To ask for access back, contact your Anthropic account team.

## Keep access working

[Track each end customer’s approval status](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#respond-to-status-changes), and [use the newest eligibility list](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-manage-customers#check-for-new-versions) for new end customers.

If a key or bucket becomes unavailable, restore access within 24 hours. After that, the end customers who use that bucket and key can lose access to [the models that EFS covers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#availability).

## Turn off EFS for an end customer

Without EFS, Amazon stores and reviews an end customer’s retained requests. When an end customer leaves EFS or loses approval, do the following:

1. [Send their requests without a project](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#without-efs).
2. Repeat [Turn on EFS for the project](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#turn-on-efs) with `--opt-in disabled`.

After that, requests that still name the project can fail with a 400 error.

## Other kinds of end customer

Some end customers need a change to their user profile:

| The end customer | What to do |
| ----- | ----- |
| Has a user profile and keeps it | [Mark that profile as eligible](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#mark-eligible) instead of creating one. |
| Needs a different user profile | The profile shouldn’t change, but if you need to change it, don’t change it more than once in any 30-day period.<br />A linked project can’t move to another profile, so repeat [Onboard an end customer](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#onboard) with a new profile and a new project. |
| Buys API access from you | [Set the profile’s access type](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#decide-who-gets-a-profile) to `passthrough`. |
| Serves Claude to their own customers | [Use two user profiles](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-who-serve-claude), because only their internal use gets EFS. |

### If an end customer doesn’t use EFS

End customers without EFS don’t need a project. [Create their user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#send-the-create-request) without the attestation, and send only their [user profile ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock-models). If their requests are retained, Amazon stores and reviews them.

To serve them Claude Fable models or Claude Opus 5.6, set your account’s retention mode in each Region that you use:

```bash
aws bedrock put-account-data-retention --mode aws_review --region us-east-1
```

## What differs on Amazon Bedrock

The EFS pages that this page links to describe Claude Platform. Read them with these changes:

| Where a page describes | On Amazon Bedrock |
| ----- | ----- |
| A workspace with EFS on | Use the end customer’s project. |
| A workspace without EFS | [Send requests without a project](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#without-efs). |
| Setting up storage | [Set it up through AWS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#bucket-and-key). |
| Getting Safety Cases | They come [only as files](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#review-safety-cases). |
| Alerts for new Safety Cases | Use [S3 event notifications](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-amazon-bedrock#create-bucket-and-key). |

## More on EFS for your customers

<CardGroup cols={1}>
  <Card title="Offer EFS to your customers" icon="shield" href="https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms">
    How it works, and which path fits.
  </Card>
</CardGroup>
