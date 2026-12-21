---
title: Send an end customer a link to the Verification Portal
url: https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal
description: Send an end customer a Verification Portal link so a program they're approved for, such as the Cyber Verification Program, can apply through your platform.
---

Anthropic runs programs that give approved organizations more access. For example, the [Cyber Verification Program](https://support.claude.com/en/articles/14604842) lets vetted security teams work with reduced cyber safeguards. An end customer can use a program through your platform if their own organization is approved. You create an enrollment link for their user profile and give it to them. They then link the user profile to their own Anthropic organization in the Verification Portal, where organizations apply to programs. On some cloud platforms, you also have to [link your cloud accounts](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#link-an-aws-account-or-google-cloud-project).

[User profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles) let Anthropic tell each end customer’s traffic apart from your own and from your other end customers’ traffic. A restriction or a ban can then apply to one user profile. You send a user profile’s ID on every request you make for its end customer. The user profile must exist before you can create a link for it. To create one, see [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests).

You can skip creating an enrollment link if none of your end customers needs an Anthropic program through your platform. You can also skip it if creating enrollment links isn’t enabled for your organization.

If Anthropic told you that your end customers apply for zero data retention (ZDR) from this link, start at [Let end customers apply for zero data retention](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications). ZDR has its own conditions and status field.

## Create the link

To create an enrollment link for a user profile, call [`POST /v1/user_profiles/{id}/action_urls`](https://platform.claude.com/docs/en/api/user_profiles/action_urls/create) with the user profile’s ID in the path. In the request body, set `action.type` to `enroll_end_user`.

<CodeGroup>
  ```bash cURL
  curl https://api.anthropic.com/v1/user_profiles/uprof_011CZkZCu8hGbp5mYRQgUmz9/action_urls \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "content-type: application/json" \
    -d '{"action": {"type": "enroll_end_user"}}'
  ```

  ```bash CLI
  ant user-profiles:action-urls create \
    --user-profile-id uprof_011CZkZCu8hGbp5mYRQgUmz9 \
    --action '{type: enroll_end_user}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  action_url = client.user_profiles.action_urls.create(
      "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      action={"type": "enroll_end_user"},
  )

  print(action_url.url)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const actionURL = await client.userProfiles.actionURLs.create(
    "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    { action: { type: "enroll_end_user" } }
  );

  console.log(actionURL.url);
  ```

  ```csharp C#
  using Anthropic.Models.UserProfiles.ActionUrls;

  AnthropicClient client = new();

  var actionUrl = await client.UserProfiles.ActionUrls.Create(
      "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      new() { Action = new UserProfileEnrollEndUserAction() }
  );

  Console.WriteLine(actionUrl.Url);
  ```

  ```go Go
  client := anthropic.NewClient()

  actionURL, err := client.UserProfiles.ActionURLs.New(
  	context.Background(),
  	"uprof_011CZkZCu8hGbp5mYRQgUmz9",
  	anthropic.UserProfileActionURLNewParams{
  		Action: anthropic.UserProfileActionUnionParam{
  			OfEnrollEndUser: &anthropic.UserProfileEnrollEndUserActionParam{},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(actionURL.URL)
  ```

  ```java Java
  import com.anthropic.models.userprofiles.actionurls.ActionUrlCreateParams;
  import com.anthropic.models.userprofiles.actionurls.UserProfileEnrollEndUserAction;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = ActionUrlCreateParams.builder()
          .userProfileId("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .action(UserProfileEnrollEndUserAction.builder().build())
          .build();
      var actionUrl = client.userProfiles().actionUrls().create(params);

      IO.println(actionUrl.url());
  }
  ```

  ```php PHP
  $client = new Client();

  $actionURL = $client->userProfiles->actionURLs->create(
      'uprof_011CZkZCu8hGbp5mYRQgUmz9',
      action: ['type' => 'enroll_end_user'],
  );

  echo $actionURL->url, PHP_EOL;
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  action_url = client.user_profiles.action_urls.create(
    "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    action: { type: :enroll_end_user }
  )

  puts action_url.url
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::user_profiles::action_urls::{ActionUrlCreateParams, UserProfileAction},
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let params = ActionUrlCreateParams::builder()
          .user_profile_id("uprof_011CZkZCu8hGbp5mYRQgUmz9")
          .action(UserProfileAction::enroll_end_user())
          .build();
      let action_url = client.user_profiles().action_urls().create(params).await?;

      println!("{}", action_url.url);
      Ok(())
  }
  ```
</CodeGroup>

The response contains the link and the time it stops working:

```json
{
  "type": "user_profile_action_url",
  "url": "https://portal.anthropic.com/enroll?enrollment_token=...",
  "expires_at": "2026-03-15T11:00:00Z"
}
```

The link works until the time in `expires_at`, about an hour after you create it. Create it when the end customer asks for it, such as when they click a button in your product. Don’t create it ahead of time and send it in an email they might read later. They can open the link more than once until it expires. If it has expired, create a new one: each call returns a fresh link. Creating a new link doesn’t cancel earlier ones.

Anyone who has the link can use it until it expires, so give it only to the end customer it’s for. Send it to an admin or owner of the end customer’s Anthropic organization, because only an admin or owner can link a user profile. Don’t parse the URL or build one yourself. Its format can change.

The call returns a `404` if creating enrollment links isn’t enabled for your organization. That’s the same status as for a user profile ID it can’t find, so check the ID first.

If you’re using Claude Platform on AWS, create the link with `POST /v1/user_profiles/{id}/enrollment_url` instead, and send the `anthropic-beta: user-profiles-2026-08-18` header. That request takes no body, and the response has the same `url` and `expires_at` fields. In the SDK and the CLI, that call is in the beta namespace: `client.beta.user_profiles.create_enrollment_url()` (typescript: `client.beta.userProfiles.createEnrollmentURL()`; csharp: `client.Beta.UserProfiles.CreateEnrollmentUrl()`; go: `client.Beta.UserProfiles.NewEnrollmentURL()`; java: `client.beta().userProfiles().createEnrollmentUrl()`; php: `$client->beta->userProfiles->createEnrollmentURL()`; cli: `ant beta:user-profiles create-enrollment-url`; rust: `client.beta().user_profiles().create_enrollment_url()`).

If you use a Microsoft Foundry deployment hosted on Anthropic, create the link from the Claude API organization that created the user profile. `POST /v1/user_profiles/{id}/action_urls` is not available on Microsoft Foundry.

## What the end customer sees

The link opens Anthropic’s Verification Portal at `portal.anthropic.com`. After the end customer logs in, the portal shows them the name of your Anthropic organization and the user profile’s ID.

<Steps>
  <Step title="Log in">
    The end customer logs in with an Anthropic account. If they don’t already have one for the Claude Console or claude.ai, they create one at this step. The portal keeps its own login session, separate from the Claude Console and claude.ai. If they belong to more than one organization, they pick the one to link.

    <Frame caption="Before logging in, the end customer sees why they were sent to the portal.">
      ![Verification Portal card titled Link your account to apply for trusted access, with a Continue to log in button.](https://platform.claude.com/docs/images/user-profiles/portal-log-in.png)
    </Frame>
  </Step>

  <Step title="Link the user profile">
    The portal shows a card titled **Link your partner profile**. It names your platform, the user profile’s ID, the end customer’s organization, and when the invitation expires. The end customer selects **Link profile** to accept or **Skip for now** to continue to the portal without linking.

    <Frame caption="The end customer confirms which organization the user profile links to.">
      ![Verification Portal card titled Link your partner profile, with the partner, profile ID, organization, and expiry shown.](https://platform.claude.com/docs/images/user-profiles/portal-link-profile.png)
    </Frame>

    Only an admin or owner of the organization can link a user profile. Anyone else sees **Admin access needed** and can’t link it. They can switch to an organization where they are an admin or owner. Otherwise, tell the end customer that an admin or owner of their Anthropic organization has to open the link.
  </Step>

  <Step title="See the confirmation">
    The portal confirms with **Profile linked**. The end customer stays in the portal, where they can view the programs available to their organization and apply for them.

    <Frame caption="After linking, the end customer stays in the portal.">
      ![Verification Portal confirmation titled Profile linked, with View programs and View linked accounts buttons.](https://platform.claude.com/docs/images/user-profiles/portal-profile-linked.png)
    </Frame>
  </Step>
</Steps>

If the link expires before an admin or owner opens it and logs in, the portal shows **This invitation has expired**. It also tells them to ask you for a new one.

A user profile links to one organization. If it’s already linked to a different one, the portal says **This partner profile is already linked to a different organization** and doesn’t link it. An admin or owner of the organization it’s linked to can unlink it under **Linked accounts** in the portal. After that, create a new link and send it to the end customer.

## After the end customer links the user profile

The portal doesn’t send the end customer back to your product, and Anthropic doesn’t tell you that the user profile was linked. Tell the end customer in your own interface to return when they have finished.

Linking doesn’t approve anything by itself. It connects the user profile to the end customer’s organization. Programs the organization is approved for then apply to requests that carry the user profile’s ID. The exception is Cyber Verification Program access levels. The end customer turns them on for each linked user profile on the program’s page in the portal. A level applies only where Anthropic allows it for your platform. The user profile has no field that says it is linked.

To see which programs apply to a user profile, [retrieve the user profile](https://platform.claude.com/docs/en/api/user_profiles/retrieve) and read `programs`. It has a key for each program, such as `cyber`, and every user profile has every key. Each key’s value is one of the following:

* `null`: Anthropic has no status to report for that program. Every key is `null` if Anthropic hasn’t enabled programs for your organization.
* An object: Its `status` is `active` when the program applies to the user profile, otherwise `pending` or `rejected`.

The end customer can see the linked user profile under **Linked accounts** in the portal.

## Link an AWS account or Google Cloud project

If you send user profile IDs to Claude Models on Google Cloud (Google managed) or Amazon Bedrock, you have to link your cloud accounts too. If an account or project isn’t linked, Anthropic can’t tie the user profile IDs on its requests to your user profiles. The [programs that apply to a user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#after-the-end-customer-links-the-profile) don’t take effect on those requests.

Link each account or project that sends requests with user profile IDs. Keep your own usage in a separate account or project, which you don’t need to link.

<Warning>
  You can’t unlink an account or project yourself, and linking can change its access:

  * It can end access that Anthropic already gave it, such as a data retention exemption.
  * On Claude Models on Google Cloud (Google managed), it can give every end customer in the project ZDR once your company accepts ZDR terms: see [Keep ZDR off a Google Cloud project](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility#keep-zdr-off-a-google-cloud-project).
</Warning>

Link only to the organization that creates your user profiles. If the account or project already has access of its own, ask your Anthropic account team before you link it. If you want [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) or ZDR for an AWS account, always start its link from AWS instead, and ask your account team how.

Linking an account or project has these steps:

<Steps>
  <Step title="Start the link">
    Have an admin or owner of the organization that creates your user profiles go to **Linked accounts** in Anthropic’s Verification Portal at `portal.anthropic.com`. Then, they start linking the account or project.

    If that organization is on Claude Platform on AWS, they open the portal from the Claude Console instead. They [sign in from AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#signing-in) with the **Admin** role and click **Open Verification Portal** on the [Grants or Programs](https://platform.claude.com/settings/grants) page.
  </Step>

  <Step title="Follow the portal’s instructions">
    Have someone who can manage IAM in the AWS account or Google Cloud project follow the instructions that the portal provides.
  </Step>

  <Step title="Complete the verification">
    Have the person who started the link return to the portal. It might ask what the account or project is used for. Changing the answer later might require [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support). If the account or project serves end customers, they select **Customer use**.
  </Step>

  <Step title="Check the link">
    The link is complete when the portal shows the account or project as **Linked**.
  </Step>
</Steps>

## Next steps

For each field that a retrieved user profile contains, see the [Retrieve a user profile](https://platform.claude.com/docs/en/api/user_profiles/retrieve) reference.

To create user profiles and send their IDs on your requests, see [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests). To keep them current, see [Manage user profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles). On a cloud platform, see [Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms).
