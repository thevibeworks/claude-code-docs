---
title: Let end customers apply for zero data retention
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications
description: Send end customers a link to apply to Anthropic for zero data retention (ZDR) and move their traffic after Anthropic approves them.
---

Follow these steps if Anthropic told you that your customers (“end customers”) apply to Anthropic directly for zero data retention (ZDR) on [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements). Each end customer applies in the [Verification Portal](https://portal.anthropic.com) from an enrollment link that you send. Anthropic reviews each application, which can take several weeks.

Your Legacy ZDR arrangement provides ZDR, and the terms in step 2 extend it to the Covered Models they cover. Anthropic’s approval sets which end customers can use ZDR on those models.

You do steps 1 and 2 once and steps 3–6 for each end customer.

Some cases take a different route:

* **You check and mark end customers yourself:** Follow [Check which end customers are eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility) instead.
* **Your end users can’t direct or prompt the model:** Read [If your end users can’t direct or prompt the model](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#if-your-end-users-cant-prompt-the-model) first.
* **You use a cloud platform:** Read [If you use a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications#cloud-platforms) first.
* **An end customer wants Enterprise Frontier Safeguards too:** Follow this page for ZDR. For Enterprise Frontier Safeguards, follow [Onboard a customer who applies to Anthropic](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-onboard#customers-who-apply).

## Who can apply

Refer only end customers who need ZDR and are likely to qualify.

The application is for an end customer that meets all of these conditions:

* It’s an established company that Anthropic can verify from public records.
* It has a direct agreement with you.
* It uses your product for its own internal business use.

A company that buys API access from you (a `passthrough` user profile) can’t get ZDR this way. See [Decide who gets a user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#decide-who-gets-a-profile).

End customers fill in the Enterprise Frontier Safeguards application under **Programs** in the portal, even if they need only ZDR.

## Before you begin

You need the following:

* **A Legacy ZDR arrangement:** The organization that serves end customers needs a [Legacy ZDR arrangement](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope). If it has none, ask your account team.
* **Your company’s approval:** Anthropic must approve your company for [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview). You don’t have to set it up, and you can accept the terms in step 2 before you’re approved. If your company isn’t approved, [apply for Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/apply).
* **An organization that creates user profiles and links:** It’s on the Claude API and set to [**Customer use**](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#accept-the-terms-steps) in the portal. It’s usually the organization that serves end customers. If you have none, ask your account team.
* **An admin who can accept the terms:** Find out [who can accept the terms](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms) and how to open the Verification Portal.

## 1. Separate your traffic

You need two workspaces: one with ZDR for approved end customers, and one with 30-day retention for all others. Create and test them with the steps in [Separate eligible traffic](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#separate-eligible-traffic). On this path, “eligible” means that Anthropic approved the end customer.

Until Anthropic approves an end customer, send all their requests to the models that your terms cover through the workspace with 30-day retention.

If Anthropic has given you a later date for a specific model, separate that model’s traffic by that date instead. To use that model with ZDR before that date, accept the terms in step 2. If you also use other models that the terms cover, separate their traffic before you accept.

## 2. Accept the terms

<Warning>
  Finish step 1 first, unless you use only a model that has a later date. Accepting the terms turns on ZDR access to the models they cover in every workspace without 30-day retention, including the Default Workspace. End customers who aren’t approved would get ZDR there.
</Warning>

Have the admin [accept the **Platform Zero Data Retention terms**](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#accept-the-terms) in the Verification Portal. The Enterprise Frontier Safeguards terms don’t replace them. If the terms don’t show, ask your account team.

Then, [check that access is on](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#check-access). Don’t move any end customer’s traffic until step 6.

## 3. Create user profiles

[Create a user profile for each end customer](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#create-a-profile-for-each-end-customer) with `access_type` (java, php: `accessType`; csharp, go: `AccessType`; cli: `--access-type`) set to `application`, the default. Then, [attribute each request](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#attribute-each-request) for that end customer with the user profile’s ID.

## 4. Send the enrollment link

Send links only to the end customers that [Who can apply](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications#who-can-apply) describes.

First, send the end customer [Apply from a vendor’s link](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/apply-from-a-link), so that they can gather what the application asks for.

When they’re ready, [create an enrollment link](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#create-the-link) for their user profile. Only an admin of their Anthropic organization can apply. If they have no organization, they create one from the link. An end customer that Anthropic already approved links the user profile and doesn’t apply again.

If creating the link returns a `404` and the user profile ID is right, check that you accepted the terms and that the organization is set to **Customer use**. Access can take a few minutes. If the error continues, ask your account team.

## 5. Check for approval

Don’t send a beta whose name starts with `user-profiles-`, because some of them leave the status out. [Retrieve each user profile](https://platform.claude.com/docs/en/api/user_profiles/retrieve) by its ID, because the list call doesn’t return the status:

<CodeGroup>
  <CodeGroupItem>
    This sample gets an access token from [CLI sign-in](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/authentication). A workload sends its [federation token](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#authenticate-from-your-workload) instead, and a key holder sends a Developer API key in the `x-api-key` header.

    ```bash cURL
    curl "https://api.anthropic.com/v1/user_profiles/$PROFILE_ID" \
      -H "Authorization: Bearer $(ant auth print-credentials --access-token)" \
      -H "anthropic-version: 2026-10-21"
    ```
  </CodeGroupItem>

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

In the response, read the status of the data retention exemption. For an approved end customer, it looks like this:

```json
{
  "programs": {
    "efs": {
      "features": {
        "data_retention_exemption": {
          "status": "active"
        }
      }
    }
  }
}
```

Then, act on the status:

* **`active`:** Anthropic approved the end customer. Go to step 6.
* **Anything else, or no status:** The user profile isn’t linked, the application is in review or declined, or the approval no longer applies, and the response doesn’t say which. Keep their requests in the workspace with 30-day retention. Ask the end customer where their application stands.

## 6. Move the traffic

When the status is `active`, send the end customer’s requests through the workspace with ZDR. If the end customer serves Claude to their own customers, only their internal use gets ZDR. Keep their other requests in the workspace with 30-day retention. Tell the end customer that ZDR applies only after you move their traffic.

## Keep checking approvals

Anthropic can withdraw an approval, and a request through the wrong workspace returns no error. Check each status on a schedule. If it’s no longer `active`, move the end customer’s requests back to the workspace with 30-day retention.

## Stop offering ZDR to an end customer

Tell the end customer first. Then, move their requests to the workspace with 30-day retention.

## If you use a cloud platform

Contact your account team before step 2, because they might need to set up access first. You still create user profiles and links from an organization on the Claude API. On Claude Models on Google Cloud (Google managed), [keep ZDR off the project](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#keep-zdr-off-a-google-cloud-project) that serves end customers who aren’t approved.

On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, you also need linked Google Cloud projects or AWS accounts, which you can’t unlink yourself. Link the ones that [Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms) names. On Microsoft Foundry, ask your account team to [link your Foundry organization](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms#microsoft-foundry). On all three, ZDR can cover the whole account, project, or subscription, so ask your account team how to send approved traffic. To turn on ZDR on Amazon Bedrock, see [Set up ZDR for your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention?cloud=aws_bedrock#set-up-zdr).
