---
title: Safety Cases API
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api
description: List, read, and respond to Safety Cases over HTTP with the Compliance API.
featureMetadata:
  status: beta
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-mythos-preview
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-haiku-4-5-20251001
    - claude-opus-4-8
    - claude-opus-4-7
    - claude-opus-4-6
    - claude-sonnet-4-6
    - claude-opus-4-5-20251101
  supportedPlatforms:
    Claude API: beta
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
---

Suppose Anthropic sends you a Safety Case, and your team has 7 calendar days to notice it, investigate, and respond. With the Safety Cases API, your own tools can find each new Safety Case, read its flagged messages, and send your team’s response.

The API is in beta and is part of the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api). To learn which Safety Cases you get and how your team reviews them, see [Review Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases).

<Warning>
  Enterprise Frontier Safeguards is in beta. It’s available under your agreement with Anthropic, such as the Internal use only terms, the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms).
</Warning>

## Get access

To get access to the Safety Cases API:

<Where cloud="claude" label="Claude Platform">

1. **Turn on the Compliance API.** If it’s off, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api).
2. **Create a Console Admin API key.** While the Safety Cases API is available to your organization, every such key that you create gets access to it. For that reason, limit who can create and hold these keys. As an organization admin, follow [Create a key for a Claude Console organization](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-console-organization). There are no scopes to select.

A key gets this access only if you create it while the API is available to your organization. An earlier key never gains it, and a test organization’s keys don’t get it.

To test the key, set `ANTHROPIC_ADMIN_KEY` to it and [list your Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#poll):

| Response | What it means and what to do |
| ----- | ----- |
| 200, even with an empty list | Your key can list Safety Cases. |
| 401, 403, or 404 | Your key can’t list Safety Cases. Check that you sent the whole key, then create another Console Admin API key and try again. |
| 403 or 404 with the new key | The API isn’t available to your organization. |
| 403, after your organization joins a parent organization | Keys that you created before then lose access. Create another Console Admin API key. |

Delete any Console Admin API keys that you don’t need.

The key reaches only its own organization’s Safety Cases, even under a parent organization. It also does [everything else that a Console Admin API key does](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#what-a-console-admin-api-key-works-with), such as managing members. It gets these scopes automatically:

| Scope | What it allows |
| ----- | ----- |
| `read:compliance_review_cases` | List and read Safety Cases and Safety Notices, which never hold a message’s prompt or response. |
| `write:compliance_review_cases` | Respond to a Safety Case. |

To [read a flagged message](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message), get an access token.

Some other keys can read Safety Cases, Safety Notices, or flagged messages:

* **Safety Cases and Safety Notices:** Where the API is available, keys with [`read:org_audit`](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#across-several-apis) can read only their own organization’s Safety Cases and Safety Notices. They can do this only if that organization has a parent organization.
* **Flagged messages:** In some organizations, keys with `read:org_audit` can also read the flagged messages, and so can keys with `read:compliance_user_data`. Some of these keys reach the flagged messages of every organization under their parent organization.

</Where>

<Where cloud="aws" label="Claude Platform on AWS">

1. **Turn on the Compliance API.** If it’s off, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api).
2. **Allow the IAM actions.** The calling IAM principal needs the [IAM actions for Safety Cases](https://platform.claude.com/docs/en/api/claude-platform-on-aws-iam-actions#safety-cases) and the [two AWS STS actions](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#iam-policies) that every caller needs. The Safety Case actions cover every workspace, so limit who gets them.
3. **Choose a base URL.** Use any region’s [base URL](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#making-requests), because each one returns the Safety Cases of every region.
4. **Authenticate with your [AWS credentials](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#authentication).** You don’t need the `anthropic-workspace-id` header.
5. **Adapt the samples.** This page’s samples send Claude API credentials to `https://api.anthropic.com`. Use your own credentials and base URL in each one, as the samples in [Making requests on Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#making-requests) do.

To test your access, [list your Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#poll). A 200 response means that you can list them, even if the list is empty.

</Where>

<Where cloud="gcp" label="Claude Models on Google Cloud (Anthropic managed)">

1. **Turn on the Compliance API.** If it’s off, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api).
2. **Grant the IAM permissions.** The caller needs the [permissions for Safety Cases](https://platform.claude.com/docs/en/api/claude-models-on-google-cloud-anthropic-managed-iam-permissions#compliance), which `roles/claude.admin` includes. The permissions cover every workspace, so limit who gets them.
3. **Use the [base URL without the workspace](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#making-requests).** Append the API’s path to it, such as `/v1/compliance/review/cases`.
4. **Authenticate with your [Google Cloud credentials](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#authentication).**
5. **Adapt the samples.** This page’s samples send Claude API credentials to `https://api.anthropic.com`. Use your own credentials and base URL in each one, as the samples in [Making requests on Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#making-requests) do.

To test your access, [list your Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#poll). A 200 response means that you can list them, even if the list is empty.

</Where>

Send the [`anthropic-version`](https://platform.claude.com/docs/en/api/versioning) header on every request. If a request fails, see [Safety Cases API troubleshooting](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting).

## Poll for Safety Cases

Check the Safety Cases API regularly for new Safety Cases, so that you can respond promptly.

On your first run, leave `updated_at[gte]` out. Then, store the largest `updated_at` you have read, and send it as `updated_at[gte]` on the next run:

<CodeGroup>
  ```bash cURL
  curl --fail-with-body -sS -G \
    "https://api.anthropic.com/v1/compliance/review/cases" \
    --data-urlencode "updated_at[gte]=2026-11-23T18:15:34Z" \
    -d "order_by=updated_at" \
    -d "order=asc" \
    -d "limit=100" \
    -H "x-api-key: $ANTHROPIC_ADMIN_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  # Fetches more pages as needed, so `--limit` sets the page size, not the total.
  ANTHROPIC_API_KEY="$ANTHROPIC_ADMIN_KEY" ant beta:compliance:review:cases list \
    --updated-at-gte 2026-11-23T18:15:34Z \
    --order-by updated_at \
    --order asc \
    --limit 100
  ```

  ```python Python
  client = anthropic.Anthropic(api_key=os.environ["ANTHROPIC_ADMIN_KEY"])

  cases = client.beta.compliance.review.cases.list(
      updated_at_gte="2026-11-23T18:15:34Z",
      order_by="updated_at",
      order="asc",
      limit=100,
  )

  # Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  for case in cases:
      print(case.id, case.status.type, case.updated_at)
  ```

  ```typescript TypeScript
  const client = new Anthropic({ apiKey: process.env.ANTHROPIC_ADMIN_KEY });

  const cases = await client.beta.compliance.review.cases.list({
    "updated_at[gte]": "2026-11-23T18:15:34Z",
    order_by: "updated_at",
    order: "asc",
    limit: 100
  });

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  for await (const reviewCase of cases) {
    console.log(reviewCase.id, reviewCase.status.type, reviewCase.updated_at);
  }
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Compliance.Review;
  using Anthropic.Models.Beta.Compliance.Review.Cases;

  AnthropicClient client = new() { ApiKey = Environment.GetEnvironmentVariable("ANTHROPIC_ADMIN_KEY") };

  var page = await client.Beta.Compliance.Review.Cases.List(
      new()
      {
          UpdatedAtGte = DateTimeOffset.Parse("2026-11-23T18:15:34Z"),
          OrderBy = BetaComplianceReviewCaseOrderBy.UpdatedAt,
          Order = BetaComplianceReviewOrder.Asc,
          Limit = 100,
      }
  );

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  await foreach (var reviewCase in page.Paginate())
  {
      Console.WriteLine($"{reviewCase.ID} {reviewCase.Status.Type.Raw()} {reviewCase.UpdatedAt}");
  }
  ```

  ```go Go
  client := anthropic.NewClient(option.WithAPIKey(os.Getenv("ANTHROPIC_ADMIN_KEY")))

  cases := client.Beta.Compliance.Review.Cases.ListAutoPaging(
  	context.Background(),
  	anthropic.BetaComplianceReviewCaseListParams{
  		UpdatedAtGte: anthropic.Time(time.Date(2026, time.November, 23, 18, 15, 34, 0, time.UTC)),
  		OrderBy:      anthropic.BetaComplianceReviewCaseOrderByUpdatedAt,
  		Order:        anthropic.BetaComplianceReviewOrderAsc,
  		Limit:        anthropic.Int(100),
  	},
  )

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  for cases.Next() {
  	reviewCase := cases.Current()
  	fmt.Println(reviewCase.ID, reviewCase.Status.Type, reviewCase.UpdatedAt)
  }
  if err := cases.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.compliance.review.BetaComplianceReviewOrder;
  import com.anthropic.models.beta.compliance.review.cases.BetaComplianceReviewCaseOrderBy;
  import com.anthropic.models.beta.compliance.review.cases.CaseListParams;
  import java.time.OffsetDateTime;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.builder()
          .apiKey(System.getenv("ANTHROPIC_ADMIN_KEY"))
          .build();

      var params = CaseListParams.builder()
          .updatedAtGte(OffsetDateTime.parse("2026-11-23T18:15:34Z"))
          .orderBy(BetaComplianceReviewCaseOrderBy.UPDATED_AT)
          .order(BetaComplianceReviewOrder.ASC)
          .limit(100)
          .build();
      var cases = client.beta().compliance().review().cases().list(params);

      // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
      for (var reviewCase : cases.autoPager()) {
          IO.println(reviewCase.id() + " " + reviewCase.status().type() + " " + reviewCase.updatedAt());
      }
  }
  ```

  ```php PHP
  $client = new Client(apiKey: getenv('ANTHROPIC_ADMIN_KEY') ?: null);

  $cases = $client->beta->compliance->review->cases->list(
      updatedAtGte: new \DateTimeImmutable('2026-11-23T18:15:34Z'),
      orderBy: 'updated_at',
      order: 'asc',
      limit: 100,
  );

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  foreach ($cases->pagingEachItem() as $case) {
      echo $case->id, ' ', $case->status->type, ' ', $case->updatedAt->format(\DateTimeInterface::ATOM), PHP_EOL;
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new(api_key: ENV.fetch("ANTHROPIC_ADMIN_KEY"))

  cases = client.beta.compliance.review.cases.list(
    updated_at_gte: Time.utc(2026, 11, 23, 18, 15, 34),
    order_by: :updated_at,
    order: :asc,
    limit: 100
  )

  # Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  cases.auto_paging_each do |review_case|
    puts "#{review_case.id} #{review_case.status.type} #{review_case.updated_at}"
  end
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  use anthropic::{
      ClientBuilder, Timestamp,
      types::beta::compliance::review::{
          BetaComplianceReviewOrder,
          cases::{BetaComplianceReviewCaseOrderBy, CaseListParams},
      },
  };

  #[tokio::main]
  async fn main() -> anyhow::Result<()> {
      let admin_key = std::env::var("ANTHROPIC_ADMIN_KEY")?;
      let client = ClientBuilder::from_env().api_key(admin_key).build()?;

      let review = client.beta().compliance().review();
      let params = CaseListParams::new()
          .updated_at_gte("2026-11-23T18:15:34Z".parse::<Timestamp>()?)
          .order_by(BetaComplianceReviewCaseOrderBy::UpdatedAt)
          .order(BetaComplianceReviewOrder::Asc)
          .limit(100);

      // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
      let mut cases = review.cases().list(params).auto_pager();
      while let Some(case) = cases.try_next().await? {
          println!("{} {} {}", case.id, case.status.kind(), case.updated_at);
      }
      Ok(())
  }
  ```
</CodeGroup>

```json Response
{
  "data": [
    {
      "type": "compliance_review_case",
      "id": "rvc_01Hq3Zt8KpWv5NcR2yLbXs7D",
      "organization_id": "abcdef01-2345-6789-abcd-ef0123456789",
      "status": { "type": "open" },
      "created_at": "2026-11-23T18:42:07.106255Z",
      "updated_at": "2026-11-23T18:42:07.106255Z",
      "workspace_id": "wrkspc_01AbCdEfGhJkLmNpQrStUvWx",
      "policy_categories": ["cyber"],
      "enforcement_action": null,
      "transcripts": [
        {
          "item_id": "msg_01XFDUDYJgAACzvnptvVoYEL",
          "user_profile_id": null
        }
      ]
    }
  ],
  "next_page": null
}
```

This request returns Safety Cases that opened, closed, or got a Safety Notice since that time. To read one Safety Case, send `GET /v1/compliance/review/cases/{case_id}`.

Follow these recommendations when you build a polling job:

* **Read every page.** To read the next page, send `next_page` as `page` until the request returns `next_page` as `null`. A page can be short or empty while `next_page` is set.
* **Don’t keep `next_page` between runs.** It works only within one list result, and the API refuses it with a 400 error if the filters or the order differ.
* **Update your copy of each Safety Case by `id`.** The API also returns Safety Cases slightly older than the time you send, and returns one again when it closes or gets a Safety Notice.
* **Filter on `updated_at`, not `created_at`.** A filter on `created_at` misses a Safety Case that closes or gets a Safety Notice after you first read it, and it can miss a new one.

A closed Safety Case has `status.type` set to `closed`, and `status.reason.type` says why:

| `status.reason.type` | What it means |
| ----- | ----- |
| `responded` | Anthropic has your response. |
| `window_ended` | Anthropic got no valid response within 7 calendar days of `created_at`. |
| `ended_by_anthropic` | Anthropic ended the Safety Case before that. |

Anthropic can add fields, `policy_categories` values, `enforcement_action` types, and close reasons, so accept the ones you don’t know.

### Poll for Safety Notices

A Safety Notice is a message from Anthropic about one or more of your Safety Cases or about your organization as a whole. It can ask for an answer by a set time. Its `kind.type` says what kind it is:

| `kind.type` | What it is |
| ----- | ----- |
| `response_requested` | A request to respond. To answer, [respond to the Safety Case](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#respond). |
| `warning` | A warning. |
| `question` | A question. To answer, contact your Anthropic account team. |

Anthropic can add other kinds, so accept the ones you don’t know. Don’t rely on a Safety Notice to remind you of an open Safety Case: one with no file in your Case bucket gets no automatic reminder.

To read Safety Notices, poll `GET /v1/compliance/review/notices`:

* **Send `created_at[gte]` and `order=asc`,** and store the largest `created_at` you have read. Safety Notices have no `updated_at` or `order_by`, and they never change.
* **Read every page,** as you do for Safety Cases.
* **Match Safety Notices by `id`,** because results can repeat.

A list of Safety Notices looks like this:

```json Response
{
  "data": [
    {
      "type": "compliance_review_notice",
      "id": "rvn_01Jt5Yw2MnQx8VbK4zRcHd6F",
      "organization_id": "abcdef01-2345-6789-abcd-ef0123456789",
      "case_ids": ["rvc_01Hq3Zt8KpWv5NcR2yLbXs7D"],
      "kind": { "type": "response_requested" },
      "created_at": "2026-11-27T18:00:00Z",
      "message": "Anthropic has found no valid response to the Case in case_ids. Review the Case and write your response file before the time in respond_by. If you wrote a valid response file in the last hour, ignore this notice.",
      "respond_by": "2026-11-30T18:42:07Z"
    }
  ],
  "next_page": null
}
```

`respond_by` is `null` if the Safety Notice has no deadline. A [Safety Notice file](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#notice) has the same fields, without `type` and `organization_id`, and with `schema_version`.

### How the fields differ from the file

Anthropic can also write Safety Cases to a bucket in your own cloud account, as [Safety Case files](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files). The files are another way to read and respond to Safety Cases. The files use the API’s field names, with these differences:

| In the API | In the [Safety Case file](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#safety-case-file) |
| ----- | ----- |
| `type`, `organization_id` | Not in the file |
| `transcripts[].user_profile_id` is `null` if there’s none or if the message is more than 28 days old | The key is left out if there’s none |
| Not in the API | `schema_version`, `transcripts[].object_key`, `derived_data_object_keys` |
| A closed Safety Case always has a `status.reason` | `status.reason` can be `null` |
| `updated_at` also changes when a Safety Notice names the Safety Case | `updated_at` changes only when Anthropic writes the file |
| Times with fractions of a second | Times in whole seconds. `created_at` can be slightly earlier. |

## Read a message

To investigate a Safety Case, read the flagged messages that it lists in `transcripts`.

Messages expire, so read and save each one as soon as the Safety Case arrives. A read returns the message’s expiry time in `content_expires_at`. That time is at most 28 days after the message’s own `created_at`, and an open Safety Case doesn’t extend it. A message can stop being readable before that time.

<Where cloud="claude" label="Claude Platform">

To read a message, get an access token with the `flagged_messages:read` scope. You need the [admin role](https://platform.claude.com/docs/en/manage-claude/admin-api#organization-roles-and-permissions) in your Claude Console organization. Get the token in one of these ways:

* **CLI sign-in on your own computer:** Signing in makes `flagged-messages` the [active profile](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication#interactive-login) for every client on your computer. Its token only reads flagged messages, so other requests that use it fail. To sign in, run `ant auth login --profile flagged-messages --scope flagged_messages:read`.
* **Workload Identity Federation for a workload:** In the Claude Console, [create a federation rule](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#set-up-federation) with that scope. Match the rule to one exact workload identity. The rule’s service account also needs the admin role.

The token covers every workspace in its organization, even if you got it for one workspace.

The CLI and the SDK get the token from your sign-in or your federation settings. Unset `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, and any other variable that [overrides the token](https://platform.claude.com/docs/en/manage-claude/wif-reference#credential-precedence).

</Where>

To read a message, send its `item_id`:

<CodeGroup>
  <CodeGroupItem>
    On the Claude API, this request sends the token from [CLI sign-in](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message). A workload sends its [federation token](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) after `Bearer` instead. On a cloud platform, send that platform’s credentials.

    ```bash cURL
    curl --fail-with-body -sS \
      "https://api.anthropic.com/v1/compliance/review/items/msg_01XFDUDYJgAACzvnptvVoYEL" \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21"
    ```
  </CodeGroupItem>

  ```bash CLI
  ant beta:compliance:review:items retrieve --item-id msg_01XFDUDYJgAACzvnptvVoYEL
  ```

  ```python Python
  client = anthropic.Anthropic()

  item = client.beta.compliance.review.items.retrieve("msg_01XFDUDYJgAACzvnptvVoYEL")

  print(item.to_json())
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const item = await client.beta.compliance.review.items.retrieve(
    "msg_01XFDUDYJgAACzvnptvVoYEL"
  );

  console.log(JSON.stringify(item, null, 2));
  ```

  ```csharp C#
  AnthropicClient client = new();

  var item = await client.Beta.Compliance.Review.Items.Retrieve("msg_01XFDUDYJgAACzvnptvVoYEL");

  Console.WriteLine(item);
  ```

  ```go Go
  client := anthropic.NewClient()

  item, err := client.Beta.Compliance.Review.Items.Get(
  	context.Background(),
  	"msg_01XFDUDYJgAACzvnptvVoYEL",
  	anthropic.BetaComplianceReviewItemGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(item.RawJSON())
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var item = client.beta().compliance().review().items().retrieve("msg_01XFDUDYJgAACzvnptvVoYEL");

  IO.println(item);
  ```

  ```php PHP
  $client = new Client();

  $item = $client->beta->compliance->review->items->retrieve('msg_01XFDUDYJgAACzvnptvVoYEL');

  echo json_encode($item, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  item = client.beta.compliance.review.items.retrieve("msg_01XFDUDYJgAACzvnptvVoYEL")

  puts item.to_json
  ```

  ```rust Rust
  #[tokio::main]
  async fn main() -> anyhow::Result<()> {
      let client = Client::from_env()?;

      let items = client.beta().compliance().review().items();
      let item = items.retrieve("msg_01XFDUDYJgAACzvnptvVoYEL").await?;

      println!("{}", serde_json::to_string_pretty(&item)?);
      Ok(())
  }
  ```
</CodeGroup>

The response holds the message and the sender that Anthropic recorded:

```json Response
{
  "type": "compliance_review_item",
  "id": "msg_01XFDUDYJgAACzvnptvVoYEL",
  "organization_id": "abcdef01-2345-6789-abcd-ef0123456789",
  "created_at": "2026-11-23T17:58:12.482913Z",
  "content_expires_at": "2026-12-21T17:58:12.482913Z",
  "workspace_id": "wrkspc_01AbCdEfGhJkLmNpQrStUvWx",
  "actor": {
    "type": "user_actor",
    "user_id": "user_01JkWm4Rt7YpXc2NvBq9sZdH",
    "email_address": "user@example.com"
  },
  "user_profile_id": null,
  "read_reason": { "type": "safeguards_review" },
  "details": {
    "type": "message",
    "message_id": "msg_01XFDUDYJgAACzvnptvVoYEL",
    "model": "claude-opus-5-6",
    "content": {
      "type": "create_message",
      "request": {
        "model": "claude-opus-5-6",
        "max_tokens": 1024,
        "messages": [{ "role": "user", "content": "Hello, Claude" }]
      },
      "response": {
        "id": "msg_01XFDUDYJgAACzvnptvVoYEL",
        "type": "message",
        "role": "assistant",
        "content": [{ "type": "text", "text": "Hello! How can I help you today?" }]
      }
    },
    "content_unavailable_reason": null
  }
}
```

`details.content` holds the stored request and response. Its `response` is `null` if no response was stored. The content isn’t an exact copy, because Anthropic makes these changes:

* Cuts some URLs to their host
* Redacts MCP server tokens
* Removes thinking blocks
* Can replace an image or a document with resized images or a placeholder

Anthropic can add other `actor`, `read_reason`, and `content_unavailable_reason` types, so accept the ones you don’t know. If a read returns an error or no content, see [Safety Cases API troubleshooting](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting).

<Where cloud="claude" label="Claude Platform">

When you finish with CLI sign-in, run `ant auth logout --profile flagged-messages` and [switch back to your previous CLI profile](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication#switch-between-workspaces). If you have no other profile, run `ant auth logout --all` instead.

</Where>

### Identify the sender

Anthropic records at most one sender for each message, in `actor`. If Anthropic recorded no sender, `actor` is `null`.

<Where cloud="claude" label="Claude Platform">

The type of `actor` depends on the sender:

| Sender | `actor` |
| ----- | ----- |
| A [personal key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) or a user’s sign-in | A `user_actor`, with the account’s `user_id` and `email_address` |
| A workspace key | An `api_actor`, with the key’s `api_key_id` |
| A service account | A `service_account_actor`, with its `service_account_id` |

A `user_actor` identifies the account, not the person who wrote the prompt. `email_address` is always `null` in an organization with no parent organization, and it can be `null` in others.

</Where>

<Where cloud="aws" label="Claude Platform on AWS">

The sender is a `federated_actor`, which names the AWS caller:

| Field | What it holds |
| ----- | ----- |
| `provider.signed_principal` | The IAM principal’s ARN, which AWS signs. |
| `subject` | The caller’s identifier. If it’s a role session’s ARN, the caller might have chosen the session name. |

</Where>

<Where cloud="gcp" label="Claude Models on Google Cloud (Anthropic managed)">

The sender is a `federated_actor`, which names the Google Cloud caller:

| Field | What it holds |
| ----- | ----- |
| `subject` | The caller’s identifier |
| `provider.project_number` | The project’s number |

</Where>

To find the person who wrote the prompt, use your own logs (see [Log message IDs](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#log-message-ids)).

### Limits on message reads

<Where cloud="claude" label="Claude Platform">

An access token can read a message only if one of your Safety Cases lists it.

Whether you can read a message that you sent with a [user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles) depends on the credential:

* **An access token** can’t read such a message. That request returns a 404 error. Anthropic writes the message’s [Transcript file](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#transcript) to the workspace’s [Case bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq#glossary), if it has one.
* **Some Enterprise Admin API keys** can read such a message in some organizations (see [Get access](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access)).

With a key that can read such a message, what you send in the `anthropic-user-profile-id` header depends on the message:

* **A message with a user profile:** Send the user profile’s ID. A missing ID or another user profile’s ID returns a 404 error.
* **Any other message:** Leave the header out. A read that sends an ID returns a 404 error.

</Where>

<Where cloud="aws gcp" label="Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed)">

These limits apply to every read:

* **Listed messages:** You can read a message only if one of your Safety Cases lists it.
* **User profiles:** You can’t read a message that you sent with a user profile. If the workspace has a Case bucket, use the message’s [Transcript file](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#transcript) in that bucket.
* **Rate limit:** Your organization can send 40 message reads per minute. Reads over that limit return a 429 error.

Leave the `anthropic-user-profile-id` header out of every message read, because a read that sends it fails.

</Where>

## Respond to a Safety Case

After you investigate a Safety Case, respond to tell Anthropic what you found. [Respond to a Safety Case](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#respond-to-a-case) says what a response confirms, and [If you don’t respond](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#if-you-dont-respond) says what happens without one.

<Warning>
  A response closes the Safety Case, so you can’t change your response later.
</Warning>

Send one request within 7 calendar days of the Safety Case’s `created_at`:

<CodeGroup>
  ```bash cURL
  curl --fail-with-body -sS \
    "https://api.anthropic.com/v1/compliance/review/cases/rvc_01Hq3Zt8KpWv5NcR2yLbXs7D/respond" \
    -H "x-api-key: $ANTHROPIC_ADMIN_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{
      "determination": "violation",
      "policy_categories": ["cyber"]
    }'
  ```

  ```bash CLI
  ANTHROPIC_API_KEY="$ANTHROPIC_ADMIN_KEY" ant beta:compliance:review:cases respond \
    --case-id rvc_01Hq3Zt8KpWv5NcR2yLbXs7D \
    --determination violation \
    --policy-category cyber
  ```

  ```python Python
  client = anthropic.Anthropic(api_key=os.environ["ANTHROPIC_ADMIN_KEY"])

  case = client.beta.compliance.review.cases.respond(
      "rvc_01Hq3Zt8KpWv5NcR2yLbXs7D",
      determination="violation",
      policy_categories=["cyber"],
  )

  print(case.status.type)
  ```

  ```typescript TypeScript
  const client = new Anthropic({ apiKey: process.env.ANTHROPIC_ADMIN_KEY });

  const reviewCase = await client.beta.compliance.review.cases.respond(
    "rvc_01Hq3Zt8KpWv5NcR2yLbXs7D",
    { determination: "violation", policy_categories: ["cyber"] }
  );

  console.log(reviewCase.status.type);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Compliance.Review.Cases;

  AnthropicClient client = new() { ApiKey = Environment.GetEnvironmentVariable("ANTHROPIC_ADMIN_KEY") };

  var reviewCase = await client.Beta.Compliance.Review.Cases.Respond(
      "rvc_01Hq3Zt8KpWv5NcR2yLbXs7D",
      new()
      {
          Determination = BetaComplianceReviewDetermination.Violation,
          PolicyCategories = [BetaComplianceReviewViolatedPolicyCategory.Cyber],
      }
  );

  Console.WriteLine(reviewCase.Status.Type.Raw());
  ```

  ```go Go
  client := anthropic.NewClient(option.WithAPIKey(os.Getenv("ANTHROPIC_ADMIN_KEY")))

  reviewCase, err := client.Beta.Compliance.Review.Cases.Respond(
  	context.Background(),
  	"rvc_01Hq3Zt8KpWv5NcR2yLbXs7D",
  	anthropic.BetaComplianceReviewCaseRespondParams{
  		Determination: anthropic.BetaComplianceReviewDeterminationViolation,
  		PolicyCategories: []anthropic.BetaComplianceReviewViolatedPolicyCategory{
  			anthropic.BetaComplianceReviewViolatedPolicyCategoryCyber,
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(reviewCase.Status.Type)
  ```

  ```java Java
  import com.anthropic.models.beta.compliance.review.cases.BetaComplianceReviewDetermination;
  import com.anthropic.models.beta.compliance.review.cases.BetaComplianceReviewViolatedPolicyCategory;
  import com.anthropic.models.beta.compliance.review.cases.CaseRespondParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.builder()
          .apiKey(System.getenv("ANTHROPIC_ADMIN_KEY"))
          .build();

      var params = CaseRespondParams.builder()
          .caseId("rvc_01Hq3Zt8KpWv5NcR2yLbXs7D")
          .determination(BetaComplianceReviewDetermination.VIOLATION)
          .addPolicyCategory(BetaComplianceReviewViolatedPolicyCategory.CYBER)
          .build();
      var reviewCase = client.beta().compliance().review().cases().respond(params);

      IO.println(reviewCase.status().type());
  }
  ```

  ```php PHP
  $client = new Client(apiKey: getenv('ANTHROPIC_ADMIN_KEY') ?: null);

  $case = $client->beta->compliance->review->cases->respond(
      'rvc_01Hq3Zt8KpWv5NcR2yLbXs7D',
      determination: 'violation',
      policyCategories: ['cyber'],
  );

  echo $case->status->type, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new(api_key: ENV.fetch("ANTHROPIC_ADMIN_KEY"))

  review_case = client.beta.compliance.review.cases.respond(
    "rvc_01Hq3Zt8KpWv5NcR2yLbXs7D",
    determination: :violation,
    policy_categories: [:cyber]
  )

  puts review_case.status.type
  ```

  ```rust Rust
  use anthropic::{
      ClientBuilder,
      types::beta::compliance::review::cases::{
          BetaComplianceReviewDetermination, BetaComplianceReviewViolatedPolicyCategory,
          CaseRespondParams,
      },
  };

  #[tokio::main]
  async fn main() -> anyhow::Result<()> {
      let admin_key = std::env::var("ANTHROPIC_ADMIN_KEY")?;
      let client = ClientBuilder::from_env().api_key(admin_key).build()?;

      let review = client.beta().compliance().review();
      let params = CaseRespondParams::builder()
          .case_id("rvc_01Hq3Zt8KpWv5NcR2yLbXs7D")
          .determination(BetaComplianceReviewDetermination::Violation)
          .policy_categories([BetaComplianceReviewViolatedPolicyCategory::Cyber])
          .build();
      let case = review.cases().respond(params).await?;

      println!("{}", case.status.kind());
      Ok(())
  }
  ```
</CodeGroup>

`determination` is required, `policy_categories` is required with `violation`, and `verdicts` is optional:

| Field | What to send |
| ----- | ----- |
| `determination` | `violation` or `no_violation`, for the Safety Case as a whole |
| `policy_categories` | With `violation`, one to four categories that you confirmed, such as `cyber`, or `other` if none fits. `benign` and `undetermined` return a 400 error. With `no_violation`, leave it out or send an empty list. |
| `verdicts` | To judge messages separately, a list with an `item_id`, a `determination`, and a `policy_category` (a category or `null`, and always `null` with `no_violation`) for each. |

A 200 response returns the closed Safety Case, with `status.reason.type` set to `responded`. That confirms that Anthropic has received your response.

Anthropic counts the first response, whether it arrives through the API or as a file:

| What you send next | What the API returns |
| ----- | ----- |
| The same response again | A 200 response. Nothing changes, so it’s safe to retry. |
| Any other valid response to a closed Safety Case | A 400 error with `error.details.error_code` set to `case_closed`. |

## Availability

The Safety Cases API is in beta on every model.

### API support

#### Claude API, [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws), [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed)

| API | Status | Models |
| ----- | ----- | ----- |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | Beta | [All models](https://platform.claude.com/docs/en/models/overview) |
