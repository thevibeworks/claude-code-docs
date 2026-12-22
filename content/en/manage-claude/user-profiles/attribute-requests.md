---
title: Create user profiles and attribute requests
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests
description: Create a user profile for each end customer and send its ID on every request for them. A safety restriction or ban can then apply to that one user profile.
---

User profiles let Anthropic tell each end customer’s API traffic apart from your own usage and from your other end customers’ traffic. That way, a safety enforcement action, such as a restriction or a ban, can apply to one user profile instead of your whole organization. You don’t need to give Anthropic identifying information about an end customer to create or use a user profile. If you aren’t sure that you need user profiles, see [How user profiles work](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work).

In the code that serves your end customers, you create a user profile for each one with `POST /v1/user_profiles`. You keep the opaque `uprof_` ID it returns and send it on every request you make for them. Then, you check that their requests carry it.

If you use Claude through a cloud platform, that platform determines which organization holds your user profiles and how you send their IDs. Read [Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms) before you create your first user profile.

Instead of writing the code yourself, you can use the `user-profiles` subcommand of the [Claude API skill](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/claude-api-skill) bundled with Claude Code. It edits your code after you approve its plan and asks before it sends API requests to test the changes. Have an engineer review the new code. That code doesn’t send IDs until you turn on the setting that the subcommand names in its final report.

When you have what [Before you begin](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#before-you-begin) lists, run `claude update`. Then, run the subcommand in Claude Code in the repository that builds your requests:

Let Claude Code add user profiles to your code

```text
/claude-api user-profiles
```

## Before you begin

You need the following:

* **An organization for end-customer traffic:** You create user profiles in the organization that serves your end customers. To find out whether your own usage needs an organization of its own, ask your account team or, if you don’t have one, [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support).
* **Credentials to create and manage user profiles:** Use that organization’s [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation) token or OAuth token with the `workspace:developer` scope. The credential also needs the [developer role or higher](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#which-role-a-credential-needs). You don’t need an Admin API key.
* **Credentials to send user profile IDs:** Any credential from that organization that can call the Messages API works.

## Decide who gets a user profile

Each end customer gets one user profile, so a company gets a single one rather than one for each person in it. Send its ID on every request you make for anyone at the company. To let Anthropic also tell apart requests from different people at one company, see [Identify one person within a company](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#identify-individual-users-within-a-company).

The `access_type` you set depends on whether the end customer uses your product or buys API access from you, such as through your gateway:

| The end customer | `access_type` |
| ----- | ----- |
| Uses your product | `application` (the default, set when you leave `access_type` out) |
| Is a company that buys API access from you | `passthrough` (not the default, so you have to send it) |

Your own usage doesn’t need a user profile.

Don’t create a user profile for a workspace. A user profile belongs to your whole organization, so its ID works on requests through any workspace in the organization. The exception is a [workspace that has a different user profile attached](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-workspace-has-a-profile-attached). You can’t replace or remove that attachment.

## Create a user profile for each end customer

Create one user profile for each end customer before the first request that you send with its ID. Onboarding is a common place to do it. Because `POST /v1/user_profiles` isn’t idempotent, every call creates a new user profile, even when `reference_id` (your own ID for the end customer) matches an existing one. Store the ID it returns and reuse it.

If you already have end customers without user profiles, see [Register an existing customer base](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#register-existing-end-customers).

### Details that a user profile can hold

Every field is optional, except that an end customer who buys API access from you needs `access_type` set to `passthrough`. Besides `access_type`, you can send `name`, `metadata`, and these fields in `external_user_details`: `entity_type`, `country`, `reference_id`, `onboarded_at`, `account_status`, `name_hash`, and `email_hash`. For each field’s type, format, and length limit, see the [Create a user profile](https://platform.claude.com/docs/en/api/user_profiles/create) reference.

Follow these rules as you fill them in:

* **Names:** If you send `name`, use the end customer’s real-world name. For a company, that’s its legal name, if you know it.
* **Names you can’t share:** Leave out `name` and send `external_user_details.name_hash` instead.
* **Email addresses:** Send `external_user_details.email_hash`, because a user profile has no field for the address itself.
* **Hashes:** Compute the hashes yourself with a function you choose. They let Anthropic see which of your user profiles share a name or email address. Because only values computed the same way match, use the same function for every user profile and handle case and whitespace the same way.
* **Country:** `country` is the end customer’s country, not yours.
* **Your own ID:** `reference_id` takes your own stable identifier for the end customer, and it doesn’t have to be unique.
* **Health information:** Don’t include protected health information (PHI) in a user profile, because the user profiles API [isn’t a HIPAA-eligible service](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility).

For more, see [What a user profile contains and how Anthropic uses it](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work#what-a-profile-contains-and-how-anthropic-uses-it).

<Warning>
  If you don’t know a value, leave it out instead of sending a placeholder. You can replace a value in `external_user_details` later, but you can’t clear it.
</Warning>

### Send the create request

This example creates a user profile for a company that buys API access from you, so it sets `access_type` to `passthrough`. For an `application` user profile, leave `access_type` out.

<CodeGroup>
  <CodeGroupItem>
    This sample and others like it on this page send an access token from `ANTHROPIC_AUTH_TOKEN`, such as a [Workload Identity Federation token](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload). Set that variable only in the shell where you run them. The SDK and the CLI also read it, and it takes precedence over federation environment variables and federation profiles.

    ```bash cURL
    curl https://api.anthropic.com/v1/user_profiles \
      -H "Authorization: Bearer $ANTHROPIC_AUTH_TOKEN" \
      -H "anthropic-version: 2026-10-21" \
      -H "content-type: application/json" \
      -d '{
        "access_type": "passthrough",
        "external_user_details": {
          "reference_id": "cust-8f2a1c",
          "country": "US"
        }
      }'
    ```
  </CodeGroupItem>

  ```bash CLI
  ant user-profiles create \
    --access-type passthrough \
    --external-user-details '{reference_id: cust-8f2a1c, country: US}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  profile = client.user_profiles.create(
      access_type="passthrough",
      external_user_details={"reference_id": "cust-8f2a1c", "country": "US"},
  )

  print(profile.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const profile = await client.userProfiles.create({
    access_type: "passthrough",
    external_user_details: { reference_id: "cust-8f2a1c", country: "US" }
  });

  console.log(profile.id);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var profile = await client.UserProfiles.Create(new()
  {
      AccessType = UserProfileAccessType.Passthrough,
      ExternalUserDetails = new()
      {
          ReferenceID = "cust-8f2a1c",
          Country = "US"
      }
  });

  Console.WriteLine(profile.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  profile, err := client.UserProfiles.New(context.Background(), anthropic.UserProfileNewParams{
  	AccessType: anthropic.UserProfileAccessTypePassthrough,
  	ExternalUserDetails: anthropic.UserProfileExternalUserDetailsParams{
  		ReferenceID: anthropic.String("cust-8f2a1c"),
  		Country:     anthropic.String("US"),
  	},
  })
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(profile.ID)
  ```

  ```java Java
  import com.anthropic.models.userprofiles.UserProfileAccessType;
  import com.anthropic.models.userprofiles.UserProfileCreateParams;
  import com.anthropic.models.userprofiles.UserProfileExternalUserDetailsParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = UserProfileCreateParams.builder()
          .accessType(UserProfileAccessType.PASSTHROUGH)
          .externalUserDetails(UserProfileExternalUserDetailsParams.builder()
              .referenceId("cust-8f2a1c")
              .country("US")
              .build())
          .build();
      var profile = client.userProfiles().create(params);

      IO.println(profile.id());
      // ...
  }
  ```

  ```php PHP
  $client = new Client();

  $profile = $client->userProfiles->create(
      accessType: 'passthrough',
      externalUserDetails: ['referenceID' => 'cust-8f2a1c', 'country' => 'US'],
  );

  echo $profile->id, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  profile = client.user_profiles.create(
    access_type: :passthrough,
    external_user_details: { reference_id: "cust-8f2a1c", country: "US" }
  )

  puts profile.id
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let details = UserProfileExternalUserDetailsParams::new()
      .reference_id("cust-8f2a1c")
      .country("US");
  let params = UserProfileCreateParams::new()
      .access_type(UserProfileAccessType::Passthrough)
      .external_user_details(details);
  let profile = client.user_profiles().create(params).await?;

  println!("{}", profile.id);
  ```
</CodeGroup>

You get the new user profile back, abridged here:

```json
{
  "type": "user_profile",
  "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  "name": null,
  "access_type": "passthrough",
  "external_user_details": {
    "reference_id": "cust-8f2a1c",
    "onboarded_at": null,
    "account_status": null,
    "entity_type": null,
    "country": "US",
    "name_hash": null,
    "email_hash": null
  },
  "metadata": {},
  "programs": {
    "cyber": null
  },
  "enforcement_status": "unrestricted",
  "enforcement_actions": [],
  "created_at": "2026-03-15T10:00:00Z",
  "updated_at": "2026-03-15T10:00:00Z"
}
```

Store the `id` on your customer record and have your service instances read it from there, rather than each creating its own user profile.

Anthropic sets the following fields itself, so leave them out of your request:

* `programs`: The end customer’s status in each Anthropic program that the API reports, such as the Cyber Verification Program. Attribution doesn’t use this field. For what its values mean, see a [user profile’s program statuses](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#after-the-end-customer-links-the-profile).
* `enforcement_status` and `enforcement_actions`: Restrictions or bans that Anthropic has open on the user profile. See [Check whether Anthropic has restricted or banned a user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#check-whether-anthropic-has-restricted-or-banned-a-profile).

### Register an existing customer base

An organization can hold any number of user profiles, but creating them is rate limited. If you go over the limit, the API returns a `429` error with a `retry-after` header. Before you register an existing customer base in bulk, contact your Anthropic account team, who can raise the limit for it.

## Attribute each request

Send the user profile’s `uprof_` ID, not your own ID for the end customer, in the `anthropic-user-profile-id` header on every request you make for them. The SDK and the [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart) add the header for you when you set `user_profile_id` (java: `.userProfileId()`; php: `userProfileID`; csharp, go: `UserProfileID`; cli: `--user-profile-id`).

Take the ID from your own record of the signed-in end customer, never from a value their client sends. Otherwise, one end customer could send requests under another’s user profile. Set the ID in one shared place, such as your gateway or API client wrapper.

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/messages \
    -H "Authorization: Bearer $ANTHROPIC_AUTH_TOKEN" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-user-profile-id: $PROFILE_ID" \
    -H "content-type: application/json" \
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
    --message '{role: user, content: "Hello, Claude"}' \
    --user-profile-id "$PROFILE_ID"
  ```

  ```python Python
  client = anthropic.Anthropic()

  message = client.messages.create(
      model="claude-opus-5-6",
      max_tokens=1024,
      messages=[{"role": "user", "content": "Hello, Claude"}],
      user_profile_id=profile_id,
  )

  print(message)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const message = await client.messages.create({
    model: "claude-opus-5-6",
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    user_profile_id: profileId
  });

  console.log(message);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var parameters = new MessageCreateParams
  {
      Model = Model.ClaudeOpus5_6,
      MaxTokens = 1024,
      Messages = [new UserMessageParam { Content = "Hello, Claude" }],
      UserProfileID = profileId
  };
  var message = await client.Messages.Create(parameters);

  Console.WriteLine(message);
  ```

  ```go Go
  client := anthropic.NewClient()

  message, err := client.Messages.New(context.Background(), anthropic.MessageNewParams{
  	Model:     anthropic.ModelClaudeOpus5_6,
  	MaxTokens: 1024,
  	Messages: []anthropic.MessageParam{
  		anthropic.NewUserMessage(anthropic.NewTextBlock("Hello, Claude")),
  	},
  	UserProfileID: anthropic.String(profileID),
  })
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(message)
  ```

  ```java Java
  import com.anthropic.models.messages.MessageCreateParams;
  import com.anthropic.models.messages.Model;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = MessageCreateParams.builder()
          .model(Model.CLAUDE_OPUS_5_6)
          .maxTokens(1024L)
          .addUserMessage("Hello, Claude")
          .userProfileId(profileId)
          .build();
      var message = client.messages().create(params);

      IO.println(message);
  }
  ```

  ```php PHP
  $client = new Client();

  $message = $client->messages->create(
      maxTokens: 1024,
      messages: [['role' => 'user', 'content' => 'Hello, Claude']],
      model: Model::CLAUDE_OPUS_5_6,
      userProfileID: $profileId,
  );

  echo json_encode($message, JSON_PRETTY_PRINT), PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  message = client.messages.create(
    model: Anthropic::Model::CLAUDE_OPUS_5_6,
    max_tokens: 1024,
    messages: [{ role: "user", content: "Hello, Claude" }],
    user_profile_id: profile_id
  )

  puts message
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let question = MessageParam::user("Hello, Claude");
  let params = MessageCreateParams::builder()
      .model(Model::ClaudeOpus5_6)
      .max_tokens(1024)
      .messages([question])
      .user_profile_id(&profile_id)
      .build();
  let message = client.messages().create(params).await?;

  println!("{message:#?}");
  ```
</CodeGroup>

Send the header the same way on [token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting), [Message Batches](https://platform.claude.com/docs/en/build-with-claude/batch-processing), and [OpenAI SDK compatibility](https://platform.claude.com/docs/en/cli-sdks-libraries/libraries/openai-sdk) requests. On `/v1/chat/completions`, the API ignores `user_profile_id` in the request body, so use the header there too. A batch’s header applies to every request in it, so put only one end customer’s requests in each batch.

On Amazon Bedrock, the [ID goes in the request body](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#amazon-bedrock) instead. For other cloud platforms, see [Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms). To send the ID from the Claude Agent SDK or Claude Code, see [If you use the Claude Agent SDK or Claude Code](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-you-use-the-agent-sdk-or-claude-code). Claude Managed Agents sessions [ignore user profile IDs](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-you-use-claude-managed-agents).

Here’s how the API handles the ID:

* **No ID:** The request isn’t attributed to any end customer.
* **A malformed or unrecognized ID:** The Claude API rejects the request with a `400`. See [If a request returns a `400`](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-request-returns-a-400).
* **A mid-conversation switch to or from a `passthrough` ID:** The conversation can lose its earlier thinking blocks. See [If the ID changes during a conversation](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-the-id-changes-during-a-conversation).

To bill a user profile’s requests to that customer’s own Claude organization, see [Linked billing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing).

### Identify one person within a company

A company’s user profile stands for the company, not the person a request comes from. If a request comes from one person you can identify, also set [`metadata.user_id`](https://platform.claude.com/docs/en/api/messages/create) on the Messages request to an identifier for them. That field sits in the request’s own `metadata` object, not in the user profile’s `metadata` field. The identifier is optional.

## Check that your end customers’ requests carry a user profile ID

A successful response doesn’t prove that the user profile ID reached the API, because the response doesn’t repeat the ID. A code path you missed can leave the ID out, and a proxy or gateway can drop the header.

On the Claude API and Claude Models on Google Cloud (Anthropic managed), you can measure what Anthropic received with a usage report. Call the [usage endpoint](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api#usage-endpoint) with `group_by[]=user_profile_id`, `limit=1000`, no `time_bucket_width`, and a short, recent range, such as one day. The [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api) is in beta, so check its page for the beta header and the credentials to send.

The report has a row for each user profile with usage. One more row, whose `user_profile_id` is `null`, covers the usage that named no user profile. Page through the whole report, then compare that row’s `requests` with the total across all rows. Before you trust the result, see [If you measure with the usage report](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-you-measure-with-the-usage-report).

You can also check in these ways, which don’t need the usage report:

* **Count in your own logs:** Log the ID with each request, and then count the end-customer requests that went out without it. Your logs show what you sent, though, not what arrived.
* **Test each code path:** Send one request with a malformed ID, such as `not-a-profile`, and the same request with a real ID. If the first returns a `400` and the second succeeds, the API reads the ID on that path. If the first succeeds, it doesn’t.
* **Spot-check one request:** On the Claude API, open a request on the [**Logs**](https://platform.claude.com/messages/logs) page in the Claude Console. If it carried a user profile ID, it shows the ID as **User profile**. The page lists Messages API requests from the last 30 days, but not batch, Claude Code, Claude Agent SDK, or Claude Managed Agents requests.
* **Ask for confirmation:** Ask your account team what share of your end-customer requests carry a user profile ID.

If you want to offer zero data retention, continue with [Offer zero data retention to your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention).

## Rules and special cases

### Which role a credential needs

These rules apply to a credential that creates or manages user profiles. If the credential belongs to a person, they need the developer, admin, owner, or primary owner role in the organization. If the credential belongs to a service account, the developer or admin role in the organization or the workspace works.

### If a workspace has a user profile attached

Once a workspace has a user profile attached, every inference request through it must carry that user profile’s ID. The API rejects a request with a different ID or none.

To [delete the user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#delete-a-profile), you first have to archive the workspace, and archiving can’t be undone. See [If the user profile is attached to a workspace](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#if-the-user-profile-is-attached-to-a-workspace).

You attach a user profile by setting `user_profile_id` in [Create Workspace](https://platform.claude.com/docs/en/api/organization/workspaces/create) or [Update Workspace](https://platform.claude.com/docs/en/api/organization/workspaces/update).

### If the ID changes during a conversation

Send the same `passthrough` user profile ID on every request in a conversation. A switch between that ID and any other ID, or no ID, has these effects:

* **Thinking blocks:** The API can drop earlier blocks, as it does [blocks from another account](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#account-bound-thinking). Claude then answers without that reasoning.
* **Token counting:** The count can leave out those blocks, so send the ID when you count tokens too.
* **Message threads:** If you use a [message thread](https://platform.claude.com/docs/en/build-with-claude/message-threads), a request to continue it returns a `404` error. The SDK thread helper then [replays the conversation in a new thread](https://platform.claude.com/docs/en/build-with-claude/message-threads#recover).

When you first start sending an end customer’s `passthrough` ID, expect these effects in their conversations already in progress. Send the ID anyway.

### If a request returns a `400`

The Claude API and Claude Platform on AWS check the ID on every request. So do Claude Models on Google Cloud (Anthropic managed) and Microsoft Foundry deployments [hosted on Anthropic](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options). If the check fails, they return a `400` error of type `invalid_request_error`. The check can fail in cases such as these:

* The ID is malformed.
* Outside Microsoft Foundry, the request and the user profile come from different organizations. Both can be yours, such as one on the Claude API and one on Claude Platform on AWS. Your Anthropic account team can have one share its user profiles with the other.
* On a Microsoft Foundry deployment hosted on Anthropic, the [organization that holds your Foundry resource isn’t linked](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#microsoft-foundry) to the one that created the user profile.

For Claude Models on Google Cloud (Google managed) and Amazon Bedrock, see [How each platform checks the ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#how-each-platform-checks-the-id).

### If you send a batch

Unless the workspace has a [user profile attached](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-workspace-has-a-profile-attached), creating a message batch checks only the ID’s format. If a well-formed ID would fail the [rest of the check](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#if-a-request-returns-a-400), the batch is still created. Each request in it then fails with an `errored` result that contains an `invalid_request_error`.

### If a create call times out

Because the SDK can retry a request that times out, one create call can leave you with two user profiles. Store and send only the ID the response returns. The other user profile is harmless, and you can delete it.

### If you measure with the usage report

Keep these limits of the report in mind:

* **Only a `null` row:** The report might leave out your user profiles, so [use the other checks](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#check-your-traffic).
* **Other usage in the `null` row:** This row also counts usage that isn’t a request, such as code execution container time. To separate it out, also group by `product` and ignore the rows whose `product` is `null`.
* **Range:** A long range can time out, and it also counts traffic from before you started sending user profile IDs.
* **Delay:** Data typically appears within 4 hours and can take up to 24 hours. See [Data freshness](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api#data-freshness).

### If you use Claude Managed Agents

[Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) sessions ignore the user profile ID header, so their usage isn’t attributed to an end customer. If you use them to serve end customers, contact your account team.

### If you use the Claude Agent SDK or Claude Code

Add `anthropic-user-profile-id` as a [custom header](https://code.claude.com/docs/en/env-vars) on the requests that the Claude Agent SDK or Claude Code makes. A custom header applies to the whole process, so run a separate process for each end customer. Use a credential from the organization that created the user profile, not a claude.ai login. On Amazon Bedrock, contact your account team instead.
