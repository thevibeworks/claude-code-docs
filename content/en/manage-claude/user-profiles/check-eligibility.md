---
title: Check which end customers are eligible
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility
description: Find out which end customers meet Anthropic's eligibility criteria for zero data retention, from criteria in writing or the eligibility list.
---

Before you [offer zero data retention (ZDR)](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention) to your customers (“end customers”), check which of them are eligible. End customers are eligible if they have a direct agreement with you and meet Anthropic’s eligibility criteria. This check applies to [certain models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements). On the models it covers, you must use standard data retention for end customers who aren’t eligible.

If Anthropic told you that your end customers apply to Anthropic directly, follow [Let end customers apply for zero data retention](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications) instead.

First, check your end customers against Anthropic’s criteria. One way is to match them against Anthropic’s eligibility list on your own systems. Then, [separate eligible traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic) from other traffic. After you create user profiles, you also mark the eligible end customers.

Complete the steps on this page before you offer an end customer ZDR on these models. If Anthropic has given you a later date for a specific model, complete them for that model by that date instead. You might need to accept the terms before that date.

## Before you begin

You need the following:

* **[Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope), if you separate traffic by workspace:** If you don’t have it or aren’t sure, see [If you don’t have Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#without-legacy-zdr).
* **Accepted terms:** You get the list only after your company accepts the **Platform Zero Data Retention terms**. See [Accept the terms](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms).
* **A list of your end customers:** Include the legal name and primary domain of each company.
* **A user profile for each end customer you mark:** See [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests).
* **Credentials:** On your own machine, use [CLI sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication). For a workload, use a [Workload Identity Federation token](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#set-up-federation) with the `workspace:developer` scope. The credential needs the [developer role or higher](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#which-role-a-credential-needs).

To have Claude Code write the code for this check, run `claude update`. Then, run this prompt in the repository that builds your requests. It doesn’t work when Claude Code runs through a cloud platform or a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) or when telemetry is off. Don’t paste end-customer names or the list into Claude Code.

Let Claude Code write the code for the eligibility check

```text
/claude-api customer-zdr-eligibility
```

### Accept the terms

Accepting the **Platform Zero Data Retention terms** too early can give ZDR to end customers who aren’t eligible. Before you accept, read [Separate eligible traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic).

An admin of the organization that creates your user profiles accepts the terms under **Programs** in the Verification Portal. How to open the portal depends on where that organization is:

* **The Claude API:** Sign in to the [Verification Portal](https://portal.anthropic.com/programs/platform-terms) and select the organization. If you use Amazon Bedrock, [start in AWS](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention?cloud=aws_bedrock#set-up-zdr) instead.
* **Claude Platform on AWS:** [Sign in to the Claude Console from AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#signing-in) with the **Admin** role. Then, on the [Grants or Programs](https://platform.claude.com/settings/grants) page, click **Open Verification Portal**.
* **Claude Models on Google Cloud (Anthropic managed):** [Open the Claude Console from Google Cloud](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console). Then, on the [Grants or Programs](https://platform.claude.com/settings/grants) page, click **Open Verification Portal**.

If you offer ZDR from more than one organization, separate the traffic in all of them before you accept. Accepting in one linked organization can also turn on ZDR in the others. Accept in each unless [your organizations are linked](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#linked-organizations).

Ask your account team before you continue in these cases:

* You accepted ZDR terms earlier or have only [non-promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#if-your-end-users-cant-prompt-the-model). You might not need these terms.
* The portal doesn’t show the terms. On Claude Models on Google Cloud (Google managed), you might first need to [link a project](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#link-an-aws-account-or-google-cloud-project) for **Customer use**. Ask which project to link and see [Keep ZDR off a Google Cloud project](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#keep-zdr-off-a-google-cloud-project).
* The portal offers to link your organization to another one. You can’t undo a link yourself.

## Check against the criteria

If Anthropic has approved your eligibility criteria in writing, apply them to each end customer. Otherwise, [get the list](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#download-the-list).

Record the criteria, the date, and the result. When you [mark end customers who meet the criteria](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer), set the type to `policy`. For the others, [check the list](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#download-the-list) too.

End customers on the list are eligible if they have a direct agreement with you. So are others with that agreement who meet criteria that Anthropic approved in writing. Don’t start serving anyone else with ZDR.

## Get the list

Anthropic publishes the list as a series of versions. Each version is one complete CSV file with its own ID, which starts with `elst_`. The list is confidential under your Agreement with Anthropic: use it only to check eligibility, and share it only with the people who need to see it within your organization to do that work.

[Download each version with the API](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#download-with-the-api). If you can’t use the API, your account team can send you the list as a file. Ask them for the version’s ID too.

### Download the list with the API

The list requests work only on the Claude API. On a cloud platform, send them from your organization on the Claude API.

Download the list once for each version, not once for each end customer.

Getting the list takes two requests. Both need the `platform-efs-attestation-2026-11-05` beta, which the SDK and the CLI send for you.

First, [find the newest version](https://platform.claude.com/docs/en/api/beta/user_profiles/eligibility_lists/list) of the list for the `efs_edc_20261119` policy:

<CodeGroup>
  <CodeGroupItem>
    The cURL samples on this page get an access token from [CLI sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication). A workload, such as a server, sends its [federation token](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) in the `Authorization` header instead.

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

The response holds the newest version:

```json
{
  "data": [
    {
      "type": "eligibility_list",
      "id": "elst_011CZkZEw1jJdr7oATSiWoB2",
      "policy": "efs_edc_20261119",
      "file": {
        "size_bytes": 8012345,
        "sha256": "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08"
      },
      "created_at": "2026-12-01T17:00:00Z"
    }
  ],
  "next_page": null
}
```

If this request returns a 404 error, check that you accepted the terms. Also check that the credential belongs to the organization that serves your end customers. Access can take a few minutes. If the error continues, or if the `data` list is empty, ask your account team.

If your end customers [apply to Anthropic directly](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications), you don’t get the list, so the 404 error is expected.

Then, [download that version’s file](https://platform.claude.com/docs/en/api/beta/user_profiles/eligibility_lists/download) with the `id` from the response:

<CodeGroup>
  ```bash cURL
  curl -fsS https://api.anthropic.com/v1/user_profiles/eligibility_lists/elst_011CZkZEw1jJdr7oATSiWoB2/content \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: platform-efs-attestation-2026-11-05" \
    -o eligibility_list.csv
  ```

  ```bash CLI
  ant beta:user-profiles:eligibility-lists download \
    --eligibility-list-id elst_011CZkZEw1jJdr7oATSiWoB2 \
    --output eligibility_list.csv
  ```

  ```python Python
  client = anthropic.Anthropic()

  file = client.beta.user_profiles.eligibility_lists.download(
      "elst_011CZkZEw1jJdr7oATSiWoB2"
  )

  file.write_to_file("eligibility_list.csv")
  ```

  ```typescript TypeScript
  import { writeFile } from "node:fs/promises";

  const client = new Anthropic();

  const file = await client.beta.userProfiles.eligibilityLists.download(
    "elst_011CZkZEw1jJdr7oATSiWoB2"
  );

  await writeFile("eligibility_list.csv", file.body!);
  ```

  ```csharp C#
  AnthropicClient client = new();

  using var file = await client.Beta.UserProfiles.EligibilityLists.Download(
      "elst_011CZkZEw1jJdr7oATSiWoB2"
  );

  await using var source = await file.ReadAsStream();
  await using var destination = File.Create("eligibility_list.csv");
  await source.CopyToAsync(destination);
  ```

  ```go Go
  client := anthropic.NewClient()

  resp, err := client.Beta.UserProfiles.EligibilityLists.Download(
  	context.Background(),
  	"elst_011CZkZEw1jJdr7oATSiWoB2",
  	anthropic.BetaUserProfileEligibilityListDownloadParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }
  defer resp.Body.Close()

  out, err := os.Create("eligibility_list.csv")
  if err != nil {
  	log.Fatal(err)
  }
  defer out.Close()

  if _, err := io.Copy(out, resp.Body); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  try (var response = client.beta().userProfiles().eligibilityLists()
          .download("elst_011CZkZEw1jJdr7oATSiWoB2");
      var body = response.body()) {
      Files.copy(body, Path.of("eligibility_list.csv"), StandardCopyOption.REPLACE_EXISTING);
  }
  ```

  ```php PHP
  $client = new Client();

  $file = $client->beta->userProfiles->eligibilityLists->download(
      eligibilityListID: 'elst_011CZkZEw1jJdr7oATSiWoB2',
  );

  file_put_contents('eligibility_list.csv', $file);
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  file = client.beta.user_profiles.eligibility_lists.download("elst_011CZkZEw1jJdr7oATSiWoB2")

  IO.copy_stream(file, "eligibility_list.csv")
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let lists = client.beta().user_profiles().eligibility_lists();
  let file = lists.download("elst_011CZkZEw1jJdr7oATSiWoB2").await?;

  file.save_to("eligibility_list.csv").await?;
  ```
</CodeGroup>

Before you use the file, check that its size and SHA-256 hash match `size_bytes` and `sha256`. If either value differs, download the whole file again.

If the download returns a 404 error, find the newest version again and use its ID. Your organization can download up to five times a minute. Beyond that, the request returns a 429 error, so wait 60 seconds.

On either request, a 403 error means that the credential lacks the [role that these requests need](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#before-you-begin). After a 503 error, try again.

## Match your end customers

The file has a header row and two columns: `legal_name` and `domains`. Semicolons separate a company’s domains, and some companies have none.

Compare the domain and legal name of each end customer with the list on your own systems. You can use your own tools or the matching script from your account team. You don’t send Anthropic the names of your end customers for this check.

| Result | Eligibility |
| ----- | ----- |
| The domain matches. | Eligible if the legal name on the list is the company that has the agreement with you. Otherwise, not eligible through the list. |
| Only the legal name matches. | Eligible after you verify that it’s the company that has the agreement with you. |
| Nothing matches. | Not eligible through the list. |

When you match end customers against the list, follow these rules:

* Use the company’s primary domain. Ignore personal email domains, such as `gmail.com`.
* Check each legal entity separately, including subsidiaries and government agencies. A match on a parent doesn’t cover related entities unless Anthropic confirms it in writing.
* Record the list version’s ID, the date, and the result for each end customer. You need the ID to [mark each eligible end customer](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer).

A match alone doesn’t turn on ZDR. To offer ZDR to an end customer, you also [mark them as eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer) and [separate their traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic). End customers don’t have to do anything.

For end customers who don’t match, [apply any criteria that Anthropic approved in writing](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#if-you-check-without-the-list). The list changes, so check them again [when there’s a new version](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#when-theres-a-new-version).

## Separate eligible traffic

For the models that your terms cover, split traffic into two groups:

* Send requests for **eligible end customers** through a [workspace](https://platform.claude.com/docs/en/manage-claude/workspaces) with ZDR.
* Send requests for **end customers who aren’t eligible** through a separate workspace with [30-day retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#enable-30-day-retention-for-a-workspace).

If an eligible end customer serves Claude to their own customers, only their internal use can get ZDR. Send their other requests through the workspace with 30-day retention.

How you separate the groups depends on the platform:

* **The Claude API, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed):** Use a separate workspace for each group.
* **Amazon Bedrock:** Use a separate AWS account for each group, and send your Anthropic account team each group’s account IDs.
* **Claude Models on Google Cloud (Google managed):** Use a separate Google Cloud project for each group, and send your Anthropic account team each group’s project numbers, saying which group each one serves.
* **Microsoft Foundry:** Use a separate Azure subscription for each group, with eligible end customers in one that [has Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling#legacy-zero-data-retention). Send your Anthropic account team each group’s subscription IDs.

Keep your own usage in a third workspace, account, project, or subscription. If you plan to adopt [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview), use a [separate organization](https://support.claude.com/en/articles/9796807-create-and-manage-workspaces-in-the-claude-console#h_816b6c2559) for your own usage instead, so you move your traffic only once. Plan that organization’s setup with your account team before you create it, because a new organization might start without Legacy ZDR.

With [Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope), accepting the terms in the Verification Portal gives your workspaces access with ZDR to the models that your terms cover.

<Warning>
  When access is on, it covers every workspace without 30-day retention in the organization that serves your end customers, including the Default Workspace. So set up the workspace for end customers who aren’t eligible before you send their requests to these models.
</Warning>

On any cloud platform, contact your Anthropic account team before you accept the terms, because they might need to set up access first. Until they confirm that ZDR is on there, don’t rely on it or move eligible traffic to that platform.

On Amazon Bedrock, Claude Models on Google Cloud (Google managed), and Microsoft Foundry, ZDR can cover the whole account, project, or subscription. It can turn on any time after you accept the terms. If end customers who aren’t eligible already use these models there, move their traffic before you accept or right away if you already accepted. For a model with a later date from Anthropic, you can move that model’s traffic by that date instead. On Amazon Bedrock, you might also have to opt in at AWS after you accept (see [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention?cloud=aws_bedrock#set-up-zdr)).

### Keep ZDR off a Google Cloud project

On Claude Models on Google Cloud (Google managed), ZDR can cover every project that’s linked to your company, including projects that you or Anthropic link after you accept the terms. ZDR might also reach models that your terms don’t cover, and a project’s data retention setting in Google Cloud might not prevent it. You can’t undo ZDR there, and your account team might not be able to either.

So, use a new project for requests that shouldn’t get ZDR, such as when end customers who aren’t eligible use the models that your terms cover. Set it up to meet the [30-day data retention requirement](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) of the models that it uses. Ask your Anthropic account team to keep ZDR off that project, and don’t [link it in the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#link-an-aws-account-or-google-cloud-project) until they confirm.

Before you accept the terms, you can instead ask your account team to keep ZDR off a linked project that these requests use. The whole project then has to meet the same retention requirement. Wait for their confirmation before you accept.

### Set up the workspaces

To set up the workspaces on the Claude API, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed), follow these steps:

<Steps>
  <Step title="Create the workspaces">
    Have an organization admin [create a workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#create-a-workspace) for each group of traffic. Don’t use the Default Workspace for either group. On the Claude API, every user whose organization role allows API access can use the Default Workspace.

    A new workspace doesn’t copy other workspaces’ settings. Before you use it, check its [spend and rate limits](https://platform.claude.com/docs/en/manage-claude/workspaces#setting-workspace-limits) and, if you use US-only inference, its [data residency settings](https://platform.claude.com/docs/en/manage-claude/data-residency#workspace-level-restrictions). If you signed ZDR terms outside the portal, ask your account team before you send traffic through a new workspace.
  </Step>

  <Step title="Turn on 30-day retention">
    <Warning>
      If your [Business Associate Agreement (BAA)](https://support.claude.com/en/articles/15455031) covers protected health information (PHI) only when you use ZDR, don’t send PHI through a workspace with 30-day retention.
    </Warning>

    Have an organization admin [turn on 30-day retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#enable-30-day-retention-for-a-workspace) for the workspace for end customers who aren’t eligible.

    To use PHI with a model that [requires 30-day retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), ask your account team about a separate [HIPAA-ready organization](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness). Don’t send PHI until they confirm it’s ready.
  </Step>

  <Step title="Set up workloads">
    On the Claude API, give your workloads a credential for each workspace they use, such as a [service account’s federated token](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#service-accounts). On Claude Models on Google Cloud (Anthropic managed) and Claude Platform on AWS, [each request names its workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#access-on-cloud-platforms) instead.

    If a workload serves more than one group, have it choose each request’s workspace from your eligibility results. A workload that changes workspaces can’t reach some resources from its old one, so check [which resources are scoped to a workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#api-keys-and-resource-scoping).
  </Step>

  <Step title="Test each workspace">
    On the Claude API, send one request through each workspace. Until access is on, use a model that doesn’t [require data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements). Check that the [`anthropic-workspace-id` response header](https://platform.claude.com/docs/en/manage-claude/workspaces#identify-the-workspace-behind-an-api-response) matches the workspace’s ID.
  </Step>
</Steps>

### Check that access is on

Before you move eligible traffic, check your setup. On Amazon Bedrock, Claude Models on Google Cloud (Google managed), and Microsoft Foundry, your Anthropic account team confirms that access is on. On the other platforms, confirm the retention settings and send a test request:

<Steps>
  <Step title="Confirm the retention settings">
    Have an organization admin open the [Data retention](https://platform.claude.com/data-controls/retention) page in the Claude Console. If the page has a dropdown menu at the top, select each workspace there.

    Confirm that the workspace for end customers who aren’t eligible has standard (30-day) data retention and that the one for eligible end customers doesn’t. A wrong setting doesn’t return an error.
  </Step>

  <Step title="Send a test request">
    Send one request through the workspace for eligible end customers to a model that your terms cover. Until access is on, the request returns a `404` or the `400` error in [Model-specific data retention requirements](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements). Don’t turn on 30-day retention in that workspace to clear the error.
  </Step>
</Steps>

If the error continues or that workspace has standard data retention, contact your account team.

When access is on, [mark eligible end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer) and then move their traffic to the workspace with ZDR. Don’t tell end customers that ZDR applies until access is on and you’ve recorded that they’re eligible, marked them, and moved their traffic.

## Mark each eligible end customer

To offer ZDR to an end customer, mark them as eligible on their user profile. A mark covers only the end customer you checked, so don’t reuse their user profile for anyone else.

By marking end customers, you tell Anthropic that you established their eligibility as your terms require. If your terms require records, you also tell Anthropic that you hold them, and Anthropic might audit them.

[Update the user profile](https://platform.claude.com/docs/en/api/beta/user_profiles/update) with `POST /v1/user_profiles/{id}`. In `policy_attestations`, set `efs_edc_20261119` to `{"type": "list", "eligibility_list_id": "elst_..."}`, with the ID of the version you matched against. Other keys in `policy_attestations` stay as they are.

For an end customer who meets criteria that Anthropic approved in writing, set `efs_edc_20261119` to `{"type": "policy"}` instead.

In the sample, replace both IDs with your own. In the `anthropic-beta` header, send the `platform-efs-attestation-2026-11-05` beta and no beta whose name starts with `user-profiles-`. In the SDK and the CLI, call the beta method and pass the beta yourself:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/user_profiles/uprof_011CZkZCu8hGbp5mYRQgUmz9 \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: platform-efs-attestation-2026-11-05" \
    -H "content-type: application/json" \
    -d '{
      "policy_attestations": {
        "efs_edc_20261119": {
          "type": "list",
          "eligibility_list_id": "elst_011CZkZEw1jJdr7oATSiWoB2"
        }
      }
    }'
  ```

  ```bash CLI
  ant beta:user-profiles update \
    --user-profile-id uprof_011CZkZCu8hGbp5mYRQgUmz9 \
    --beta platform-efs-attestation-2026-11-05 <<YAML
  policy_attestations:
    efs_edc_20261119:
      type: list
      eligibility_list_id: elst_011CZkZEw1jJdr7oATSiWoB2
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  profile = client.beta.user_profiles.update(
      "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      policy_attestations={
          "efs_edc_20261119": {
              "type": "list",
              "eligibility_list_id": "elst_011CZkZEw1jJdr7oATSiWoB2",
          },
      },
      betas=["platform-efs-attestation-2026-11-05"],
  )

  print(profile.policy_attestations)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const profile = await client.beta.userProfiles.update("uprof_011CZkZCu8hGbp5mYRQgUmz9", {
    policy_attestations: {
      efs_edc_20261119: {
        type: "list",
        eligibility_list_id: "elst_011CZkZEw1jJdr7oATSiWoB2"
      }
    },
    betas: ["platform-efs-attestation-2026-11-05"]
  });

  console.log(profile.policy_attestations);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.UserProfiles;

  AnthropicClient client = new();

  var profile = await client.Beta.UserProfiles.Update(
      "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      new()
      {
          PolicyAttestations = new Dictionary<string, BetaUserProfilePolicyAttestationParams?>
          {
              ["efs_edc_20261119"] = new BetaUserProfilePolicyAttestationListMatch(
                  "elst_011CZkZEw1jJdr7oATSiWoB2"
              ),
          },
          Betas = ["platform-efs-attestation-2026-11-05"],
      }
  );

  Console.WriteLine(profile.PolicyAttestations["efs_edc_20261119"]);
  ```

  ```go Go
  client := anthropic.NewClient()

  profile, err := client.Beta.UserProfiles.Update(
  	context.Background(),
  	"uprof_011CZkZCu8hGbp5mYRQgUmz9",
  	anthropic.BetaUserProfileUpdateParams{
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

  fmt.Println(profile.PolicyAttestations["efs_edc_20261119"].RawJSON())
  ```

  ```java Java
  import com.anthropic.core.JsonValue;
  import com.anthropic.models.beta.userprofiles.UserProfileUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var attestations = UserProfileUpdateParams.PolicyAttestations.builder()
          .putAdditionalProperty("efs_edc_20261119", JsonValue.from(Map.of(
              "type", "list",
              "eligibility_list_id", "elst_011CZkZEw1jJdr7oATSiWoB2")))
          .build();
      var params = UserProfileUpdateParams.builder()
          .policyAttestations(attestations)
          .addBeta("platform-efs-attestation-2026-11-05")
          .build();
      var profile = client.beta().userProfiles().update("uprof_011CZkZCu8hGbp5mYRQgUmz9", params);

      IO.println(profile.policyAttestations());
  }
  ```

  ```php PHP
  use Anthropic\Beta\UserProfiles\BetaUserProfilePolicyAttestationListMatch;

  $client = new Client();

  $profile = $client->beta->userProfiles->update(
      userProfileID: 'uprof_011CZkZCu8hGbp5mYRQgUmz9',
      policyAttestations: [
          'efs_edc_20261119' => BetaUserProfilePolicyAttestationListMatch::with(
              eligibilityListID: 'elst_011CZkZEw1jJdr7oATSiWoB2',
          ),
      ],
      betas: ['platform-efs-attestation-2026-11-05'],
  );

  echo json_encode($profile->policyAttestations, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  profile = client.beta.user_profiles.update(
    "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    policy_attestations: {
      efs_edc_20261119: {
        type: :list,
        eligibility_list_id: "elst_011CZkZEw1jJdr7oATSiWoB2"
      }
    },
    betas: ["platform-efs-attestation-2026-11-05"]
  )

  puts profile.policy_attestations
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::{
          AnthropicBeta,
          user_profiles::{BetaUserProfilePolicyAttestationParams, UserProfileUpdateParams},
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let attestation = BetaUserProfilePolicyAttestationParams::list("elst_011CZkZEw1jJdr7oATSiWoB2");
      let params = UserProfileUpdateParams::new("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .policy_attestations([("efs_edc_20261119", attestation)])
          .add_beta(AnthropicBeta::PlatformEfsAttestation2026_11_05);
      let profile = client.beta().user_profiles().update(params).await?;

      println!("{:#?}", profile.policy_attestations);
      Ok(())
  }
  ```
</CodeGroup>

The response shows the mark in `policy_attestations`. To read it later, retrieve the user profile with the same beta header.

Then, [send the user profile’s ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request) on each request for this end customer.

If the update fails, check the status:

| Status | What it means |
| ----- | ----- |
| `400` | The beta header is missing. |
| `400` | The `elst_` ID isn’t a published version, or it’s a [retired version](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#when-theres-a-new-version). |
| `400` | Your organization doesn’t have access to the list. |
| `400` | You sent the `policy` value, but your organization has to name a list version. |
| `403` | The credential lacks the [role it needs](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#which-role-a-credential-needs). |
| `403` | Your organization can’t mark end customers. Check the same things as for a [404 error on the list](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#download-with-the-api). |
| `503` | Anthropic couldn’t check your access. Try again. |

## Rules and special cases

### If you don’t have Legacy ZDR

To see whether you have Legacy ZDR, check a new workspace’s setting on the [Data retention](https://platform.claude.com/data-controls/retention) page. Without Legacy ZDR, your workspaces have standard data retention, which accepting the terms alone doesn’t change. Ask your account team about getting Legacy ZDR before you separate traffic.

### If your organizations are linked

For organizations that are linked in the portal, accept the terms once in one that’s on the Claude API. That covers every linked organization that isn’t [HIPAA-ready](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) and is set to [**Customer use**](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#accept-the-terms-steps). For an organization on a cloud platform, ask your account team to check that setting.

The person who accepts must be an admin of each linked organization, except those on Claude Platform on AWS, Claude Models on Google Cloud (Anthropic managed), or Microsoft Foundry.

### If your end users can’t direct or prompt the model

End users are the people outside your company who use your product or service. If they can’t direct or prompt the model, [classify each offering](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings#classify-an-offering) in your product. If your account team confirms that you have only non-promptable offerings, you don’t need the Platform Zero Data Retention terms for those offerings. Also, ask your account team how this check applies, how to separate traffic, and how many user profiles you need.

### When there’s a new version

Anthropic can add companies to the list and remove them, and each change is a new version. To find out whether there is one, repeat the first request in [Download the list with the API](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#download-with-the-api). Then, compare the ID with the one you hold. When the ID changes, download the new file and use it for end customers you haven’t marked yet.

Anthropic can also retire a version. If you send a retired version’s ID to mark an end customer, the request returns a `400` error. Match the end customer against the newest version and mark them with that version’s ID.

A new or retired version doesn’t change the marks you already made, so you don’t need to send them again. An end customer who was eligible when you first served them with ZDR stays eligible, even if they come off the list. That holds unless Anthropic tells you otherwise. For Claude Opus 5.6, an end customer must be eligible when you first serve them with ZDR on or after February 1, 2027.

To end ZDR for an end customer, stop sending their requests with ZDR. [Remove their mark](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#remove-a-mark) only if they don’t also [have Enterprise Frontier Safeguards through you](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-with-zdr).

### If you replace a user profile

An end customer’s user profile shouldn’t change. If you need to change it, don’t change it more than once in any 30-day period. [Mark the new user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer) before you send its ID.

### If you need to remove a mark

First, stop sending that end customer’s requests with ZDR. Removing the mark doesn’t do this for you. Then, update the user profile with the same beta that you used to [mark the end customer](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#mark-each-eligible-end-customer), and set `efs_edc_20261119` to `null`:

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/user_profiles/uprof_011CZkZCu8hGbp5mYRQgUmz9 \
    -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: platform-efs-attestation-2026-11-05" \
    -H "content-type: application/json" \
    -d '{
      "policy_attestations": {
        "efs_edc_20261119": null
      }
    }'
  ```

  ```bash CLI
  ant beta:user-profiles update \
    --user-profile-id uprof_011CZkZCu8hGbp5mYRQgUmz9 \
    --beta platform-efs-attestation-2026-11-05 <<YAML
  policy_attestations:
    efs_edc_20261119: null
  YAML
  ```

  ```python Python
  client = anthropic.Anthropic()

  profile = client.beta.user_profiles.update(
      "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      policy_attestations={"efs_edc_20261119": None},
      betas=["platform-efs-attestation-2026-11-05"],
  )

  print(profile.policy_attestations)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const profile = await client.beta.userProfiles.update("uprof_011CZkZCu8hGbp5mYRQgUmz9", {
    policy_attestations: { efs_edc_20261119: null },
    betas: ["platform-efs-attestation-2026-11-05"]
  });

  console.log(profile.policy_attestations);
  ```

  ```csharp C#
  using System.Text.Json;
  using Anthropic.Models.Beta.UserProfiles;

  AnthropicClient client = new();

  var profile = await client.Beta.UserProfiles.Update(
      "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      new()
      {
          PolicyAttestations = new Dictionary<string, BetaUserProfilePolicyAttestationParams?>
          {
              ["efs_edc_20261119"] = null,
          },
          Betas = ["platform-efs-attestation-2026-11-05"],
      }
  );

  Console.WriteLine(JsonSerializer.Serialize(profile.PolicyAttestations));
  ```

  ```go Go
  client := anthropic.NewClient()

  profile, err := client.Beta.UserProfiles.Update(
  	context.Background(),
  	"uprof_011CZkZCu8hGbp5mYRQgUmz9",
  	anthropic.BetaUserProfileUpdateParams{
  		PolicyAttestations: map[string]anthropic.BetaUserProfilePolicyAttestationParamsUnion{
  			"efs_edc_20261119": param.NullStruct[anthropic.BetaUserProfilePolicyAttestationParamsUnion](),
  		},
  		Betas: []anthropic.AnthropicBeta{"platform-efs-attestation-2026-11-05"},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(profile.JSON.PolicyAttestations.Raw())
  ```

  ```java Java
  import com.anthropic.core.JsonNull;
  import com.anthropic.models.beta.userprofiles.UserProfileUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var attestations = UserProfileUpdateParams.PolicyAttestations.builder()
          .putAdditionalProperty("efs_edc_20261119", JsonNull.of())
          .build();
      var params = UserProfileUpdateParams.builder()
          .policyAttestations(attestations)
          .addBeta("platform-efs-attestation-2026-11-05")
          .build();
      var profile = client.beta().userProfiles().update("uprof_011CZkZCu8hGbp5mYRQgUmz9", params);

      IO.println(profile.policyAttestations());
  }
  ```

  ```php PHP
  $client = new Client();

  $profile = $client->beta->userProfiles->update(
      userProfileID: 'uprof_011CZkZCu8hGbp5mYRQgUmz9',
      policyAttestations: ['efs_edc_20261119' => null],
      betas: ['platform-efs-attestation-2026-11-05'],
  );

  echo json_encode($profile->policyAttestations, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  profile = client.beta.user_profiles.update(
    "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    policy_attestations: {
      efs_edc_20261119: nil
    },
    betas: ["platform-efs-attestation-2026-11-05"]
  )

  puts profile.policy_attestations
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::{AnthropicBeta, user_profiles::UserProfileUpdateParams},
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let params = UserProfileUpdateParams::new("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .policy_attestations([("efs_edc_20261119", None)])
          .add_beta(AnthropicBeta::PlatformEfsAttestation2026_11_05);
      let profile = client.beta().user_profiles().update(params).await?;

      println!("{:#?}", profile.policy_attestations);
      Ok(())
  }
  ```
</CodeGroup>

The response no longer shows `efs_edc_20261119` in `policy_attestations`.
