---
title: Safety Cases API
url: https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api
description: List, read, and respond to Safety Cases over HTTP with the Compliance API.
---

The Safety Cases API serves Safety Cases over HTTP. It is in beta. You can select a [Case bucket](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq#glossary) for each workspace under **Safety Case and Transcript storage**. Without one, you get no Safety Cases for messages with a user profile. The API is part of the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api), and it’s available only on Claude Platform. To learn how your team reviews and responds to a Safety Case, see [Review Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases).

<Warning>
  Enterprise Frontier Safeguards is in beta. It’s available under your agreement with Anthropic, such as the Internal use only terms, [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms) and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Settings and behavior can change during the beta.
</Warning>

## Get access

To get access to the Safety Cases API:

1. **Turn on the Compliance API.** You must have it on for your organization. If it’s off, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) to turn it on.
2. **Create a Console Admin API key.** As an organization admin, [create the key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-console-organization) in the Claude Console. There are no scopes to select. The key gets access to the Safety Cases API only if you create it while the API is available to your organization. A Console Admin API key that you created earlier never gains this access. If you turn the Compliance API off, the Safety Cases API refuses your key’s requests with a 400 error.

To test the key, [list your Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#poll) with it:

| Response | What it means and what to do |
| ----- | ----- |
| 200, even with an empty list | Your key can list Safety Cases. You get Safety Cases only for workspaces without Anthropic Human Review. |
| 401, 403, or 404 | Your key can’t list Safety Cases. Check that you sent the whole key, then create another Console Admin API key and try again. |
| 403 or 404 with the new key | The API isn’t available to your organization. |
| 403, after your organization joins a parent organization | Keys that you created before then lose access. Create another Console Admin API key. |

Delete any Console Admin API keys that you don’t need.

The key reaches only its own organization’s Safety Cases and messages, even under a parent organization. It’s a full Console Admin API key. While the API is available to your organization, every Console Admin API key that you create gets this access. For that reason, limit who can create and hold these keys. A test organization’s keys don’t get this access.

The key gets all three of the following scopes:

| Scope | What it allows |
| ----- | ----- |
| `read:compliance_review_cases` | List and read Safety Cases and Safety Notices, which never hold a message’s prompt or response. |
| `read:compliance_review_items` | Read the prompt, response, and sender of a flagged message. |
| `write:compliance_review_cases` | Respond to a Safety Case. |

Other keys can also read this data:

* **Safety Cases and Safety Notices:** Where the API is available, keys with [`read:org_audit`](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#across-several-apis) can read only their own organization’s Safety Cases and Safety Notices. They can do this only if that organization has a parent organization.
* **Flagged messages:** In some organizations, keys with `read:org_audit` can also read the flagged messages, and so can keys with `read:compliance_user_data`. Some of these keys reach the flagged messages of every organization under their parent organization.

Send the [`anthropic-version`](https://platform.claude.com/docs/en/api/versioning) header on every request. A request without it can return a 400 error. After a 429 or 503 error, retry the request later.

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

Fetch each `item_id` in `transcripts`. Whether you can read a message that you sent with a user profile depends on the key:

* **A Console Admin API key** can’t read such a message. That request returns a 404 error. Anthropic writes the message’s [Transcript](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-case-files#transcript) to the workspace’s Case bucket, if it has one.
* **Other keys** can read such a message in some organizations (see [Get access](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access)). With such a key, send the user profile’s ID in the `anthropic-user-profile-id` header. For any other message, leave the header out. A missing ID or another user profile’s ID returns a 404 error, and so does an ID on a message that you sent with no user profile.

<CodeGroup>
  ```bash cURL
  curl --fail-with-body -sS \
    "https://api.anthropic.com/v1/compliance/review/items/msg_01XFDUDYJgAACzvnptvVoYEL" \
    -H "x-api-key: $ANTHROPIC_ADMIN_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  ANTHROPIC_API_KEY="$ANTHROPIC_ADMIN_KEY" ant beta:compliance:review:items retrieve \
    --item-id msg_01XFDUDYJgAACzvnptvVoYEL
  ```

  ```python Python
  client = anthropic.Anthropic(api_key=os.environ["ANTHROPIC_ADMIN_KEY"])

  item = client.beta.compliance.review.items.retrieve("msg_01XFDUDYJgAACzvnptvVoYEL")

  print(item.to_json())
  ```

  ```typescript TypeScript
  const client = new Anthropic({ apiKey: process.env.ANTHROPIC_ADMIN_KEY });

  const item = await client.beta.compliance.review.items.retrieve(
    "msg_01XFDUDYJgAACzvnptvVoYEL"
  );

  console.log(JSON.stringify(item, null, 2));
  ```

  ```csharp C#
  AnthropicClient client = new() { ApiKey = Environment.GetEnvironmentVariable("ANTHROPIC_ADMIN_KEY") };

  var item = await client.Beta.Compliance.Review.Items.Retrieve("msg_01XFDUDYJgAACzvnptvVoYEL");

  Console.WriteLine(item);
  ```

  ```go Go
  client := anthropic.NewClient(option.WithAPIKey(os.Getenv("ANTHROPIC_ADMIN_KEY")))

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
  AnthropicClient client = AnthropicOkHttpClient.builder()
      .apiKey(System.getenv("ANTHROPIC_ADMIN_KEY"))
      .build();

  var item = client.beta().compliance().review().items().retrieve("msg_01XFDUDYJgAACzvnptvVoYEL");

  IO.println(item);
  ```

  ```php PHP
  $client = new Client(apiKey: getenv('ANTHROPIC_ADMIN_KEY') ?: null);

  $item = $client->beta->compliance->review->items->retrieve('msg_01XFDUDYJgAACzvnptvVoYEL');

  echo json_encode($item, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new(api_key: ENV.fetch("ANTHROPIC_ADMIN_KEY"))

  item = client.beta.compliance.review.items.retrieve("msg_01XFDUDYJgAACzvnptvVoYEL")

  puts item.to_json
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
    "model": "claude-opus-5-5",
    "content": {
      "type": "create_message",
      "request": {
        "model": "claude-opus-5-5",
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

`details.content` holds the stored request and response. It’s not an exact copy: Anthropic cuts some URLs to their host, redacts MCP server tokens, removes thinking blocks, and can replace an image or a document with resized images or a placeholder. `details.content.response` is `null` if no response was stored.

Anthropic records one sender for each message, in `actor`:

| Sender | `actor` |
| ----- | ----- |
| A [personal key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) or a user’s sign-in | A `user_actor`, with the account’s `user_id` and `email_address` |
| A workspace key | An `api_actor`, with the key’s `api_key_id` |
| A service account | A `service_account_actor`, with its `service_account_id` |
| No sender recorded | `null` |

A `user_actor` identifies the account, not the person who wrote the prompt. To find that person, use your own logs (see [Log message IDs](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#log-message-ids)). `email_address` is always `null` in an organization with no parent organization, and it can be `null` in others.

Anthropic can add other `actor`, `read_reason`, and `content_unavailable_reason` types, so accept the ones you don’t know.

A Safety Case can list a message that you can’t read. This table shows what the request can return:

| Result | What it means | What to do |
| ----- | ----- | ----- |
| A 404 error | For example, the message has expired or is no longer flagged. | A 404 error can be temporary, so try again later before you treat a message as unreadable. |
| A 404 error for every message | This happens if Anthropic hasn’t turned on message reads for your organization, or if your organization no longer has Anthropic’s approval to turn off Anthropic Human Review. | See [Reach out for help](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#get-help). A 404 error can be temporary, so try again later before you treat a message as unreadable. |
| A 503 error | The error can be temporary. | Try again later before you treat a message as unreadable. If the error continues and the workspace has a customer-managed key, check that key. |
| A 400 error with `error.details.error_code` set to `cmek_key_disabled`, `storage_bucket_unreadable`, or `customer_storage_refusal_unattributed` | Your customer-managed key refused the read, your bucket refused it, or Anthropic can’t tell which. | See [`cmek_key_disabled`](https://platform.claude.com/docs/en/manage-claude/cmek-troubleshooting#cmek-key-disabled) or [If your bucket stops working](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/external-storage-manage#if-your-bucket-stops-working), then try again. If nothing changed on your side, see [Reach out for help](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#get-help). |
| The message, with `details.content` set to `null` | Anthropic can’t return the text. `details.content_unavailable_reason.type` is `not_captured` if no copy was stored, or `stored_copy_unavailable` if Anthropic can’t return the stored copy. `details.model` can be `null` too. | Use your own logs (see [Log message IDs](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases#log-message-ids)). |

Read and save each message as soon as the Safety Case arrives, and no later than `content_expires_at`. That time is at most 28 days after `created_at`, and an open Safety Case doesn’t extend it. A message can stop being readable before that time.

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
