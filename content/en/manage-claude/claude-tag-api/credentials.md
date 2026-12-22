---
title: Manage a Claude Tag Bundle's credentials
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credentials
description: Add, read, update, and delete the credentials that Claude uses to call outside services through a Bundle.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

A [Claude Tag Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles) can hold credentials for outside services, such as your billing API, so that Claude can work with those services from Slack. With the Claude Tag API, your own systems add those credentials and rotate their secrets.

## When to use Bundle credentials

Use Bundle credentials when you:

* Want Claude to call a service that takes an API key, a password, or a private key
* Rotate secrets from a pipeline or a secrets manager
* Must audit which credentials a Bundle holds
* Need Claude to stop using a credential

If the service uses another method, such as an OAuth sign-in or client secret, [add a connector to the Bundle in claude.ai](https://claude.com/docs/claude-tag/admins/add-connections#create-a-bundle). If it needs no credential, [allow its host](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domains#allow) instead. For GitHub, [add repositories to the Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories).

## How Bundle credentials work

Suppose a Bundle that’s attached to your support channel has a credential for `billing.example.com`. Claude runs a command such as `curl` to call that host over HTTPS. Claude Tag allows the request and adds either the secret or an access token that it gets with the secret.

Claude Tag doesn’t give Claude the secret, and no response from this API holds it. Claude does read the service’s responses, so it sees the secret if the service repeats it.

## Before you begin

In addition to the [Claude Tag API prerequisites](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites), you need the following:

* **Scopes:** The Enterprise Admin API key in `ANTHROPIC_API_KEY` needs `read:claude_tag` to read and `write:claude_tag` to make changes.
* **A Bundle ID:** [Find a Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#list-bundles) to get its `capp_` ID.
* **An attachment:** [Attach the Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#attach) to each Slack channel or workspace where Claude should use its credentials.

## Add a credential

Choose the credential’s type by the secret that you have:

| What you have | Type |
| ----- | ----- |
| An API key or token to send in an HTTP header | [`bearer`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#bearer) |
| A username and password | [`basic`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#basic) |
| The key file of a Google Cloud service account | [`gcp_service_account_key`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#service-account-key) |
| A private key for the OAuth 2.0 JSON Web Token (JWT) bearer flow | [`oauth2_jwt_bearer`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#jwt-bearer) |

Send a name, the service’s hosts, and an `auth` (csharp, go: `Auth`) object with the secret. Claude can use the credential with every HTTP method. It covers every path unless you send [path prefixes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#hosts-and-paths).

<Warning>
  Anyone who can work with Claude where the Bundle is attached can have Claude use the credential. Give the secret only the access that Claude needs.
</Warning>

This request adds a `bearer` credential with the secret from the `BILLING_API_KEY` environment variable. Write the header’s whole value, including any scheme such as `Bearer`:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/credentials" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d @- <<EOF
  {
    "display_name": "Billing API",
    "allowed_hosts": ["billing.example.com"],
    "auth": {
      "type": "bearer",
      "headers": [
        {"name": "Authorization", "value": "Bearer $BILLING_API_KEY"}
      ]
    }
  }
  EOF
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:credentials create \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq <<YAML
  display_name: Billing API
  allowed_hosts: [billing.example.com]
  auth:
    type: bearer
    headers:
      - name: Authorization
        value: "Bearer $BILLING_API_KEY"
  YAML
  ```

  ```python Python
  import os
  # ...

  client = anthropic.Anthropic()

  secret = os.environ["BILLING_API_KEY"]

  credential = client.beta.organization.claude_tag.bundles.credentials.create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      display_name="Billing API",
      allowed_hosts=["billing.example.com"],
      auth={
          "type": "bearer",
          "headers": [{"name": "Authorization", "value": f"Bearer {secret}"}],
      },
  )

  print(credential.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const secret = process.env.BILLING_API_KEY;
  if (!secret) {
    throw new Error("BILLING_API_KEY is not set");
  }

  const credential = await client.beta.organization.claudeTag.bundles.credentials.create(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    {
      display_name: "Billing API",
      allowed_hosts: ["billing.example.com"],
      auth: {
        type: "bearer",
        headers: [{ name: "Authorization", value: `Bearer ${secret}` }]
      }
    }
  );

  console.log(credential.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Credentials;

  AnthropicClient client = new();

  var secret =
      Environment.GetEnvironmentVariable("BILLING_API_KEY")
      ?? throw new InvalidOperationException("Set BILLING_API_KEY.");

  var credential = await client.Beta.Organization.ClaudeTag.Bundles.Credentials.Create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new()
      {
          DisplayName = "Billing API",
          AllowedHosts = ["billing.example.com"],
          Auth = new BetaClaudeTagBundleCredentialBearerAuthParam
          {
              Headers = [new() { Name = "Authorization", Value = $"Bearer {secret}" }],
          },
      }
  );

  Console.WriteLine(credential.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  billingKey, ok := os.LookupEnv("BILLING_API_KEY")
  if !ok {
  	log.Fatal("BILLING_API_KEY is not set")
  }

  credential, err := client.Beta.Organization.ClaudeTag.Bundles.Credentials.New(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleCredentialNewParams{
  		DisplayName:  "Billing API",
  		AllowedHosts: []string{"billing.example.com"},
  		Auth: anthropic.BetaClaudeTagBundleCredentialAuthParamUnion{
  			OfBearer: &anthropic.BetaClaudeTagBundleCredentialBearerAuthParam{
  				Headers: []anthropic.BetaClaudeTagBundleCredentialHeaderParam{
  					{Name: "Authorization", Value: "Bearer " + billingKey},
  				},
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(credential.ID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.BetaClaudeTagBundleCredentialHeaderParam;
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.CredentialCreateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var billingApiKey = Objects.requireNonNull(System.getenv("BILLING_API_KEY"));
      var header = BetaClaudeTagBundleCredentialHeaderParam.builder()
          .name("Authorization")
          .value("Bearer " + billingApiKey)
          .build();
      var params = CredentialCreateParams.builder()
          .displayName("Billing API")
          .addAllowedHost("billing.example.com")
          .bearerAuth(List.of(header))
          .build();
      var credential = client.beta().organization().claudeTag().bundles().credentials()
          .create("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      IO.println(credential.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $apiKey = getenv('BILLING_API_KEY')
      ?: throw new \RuntimeException('BILLING_API_KEY is not set');

  $credential = $client->beta->organization->claudeTag->bundles->credentials->create(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      displayName: 'Billing API',
      allowedHosts: ['billing.example.com'],
      auth: [
          'type' => 'bearer',
          'headers' => [
              ['name' => 'Authorization', 'value' => "Bearer {$apiKey}"],
          ],
      ],
  );

  echo "{$credential->id}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  credential = client.beta.organization.claude_tag.bundles.credentials.create(
    bundle_id,
    display_name: "Billing API",
    allowed_hosts: ["billing.example.com"],
    auth: {
      type: :bearer,
      headers: [
        { name: "Authorization", value: "Bearer #{ENV.fetch("BILLING_API_KEY")}" }
      ]
    }
  )

  puts credential.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::credentials::{
          BetaClaudeTagBundleCredentialAuthParam, BetaClaudeTagBundleCredentialHeaderParam,
          CredentialCreateParams,
      },
  };
  use anyhow::Context;

  #[tokio::main]
  async fn main() -> anyhow::Result<()> {
      // cargo add anthropic --features admin
      let client = Client::from_env()?;

      let api_key = std::env::var("BILLING_API_KEY").context("BILLING_API_KEY is not set")?;
      let header = BetaClaudeTagBundleCredentialHeaderParam::builder()
          .name("Authorization")
          .value(format!("Bearer {api_key}"))
          .build();
      let params = CredentialCreateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .display_name("Billing API")
          .allowed_hosts(["billing.example.com"])
          .auth(BetaClaudeTagBundleCredentialAuthParam::bearer([header]))
          .build();
      let credential = client
          .beta()
          .organization()
          .claude_tag()
          .bundles()
          .credentials()
          .create(params)
          .await?;

      println!("{}", credential.id);
      Ok(())
  }
  ```
</CodeGroup>

The response is the credential without the secret. Later requests need its ID:

```json Response
{
  "type": "bundle_credential",
  "id": "apc_01SvpyRQK3nN6eH9uhRA7n1q",
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "display_name": "Billing API",
  "allowed_hosts": ["billing.example.com"],
  "path_prefixes": [],
  "auth": {
    "type": "bearer",
    "headers": [{ "name": "Authorization" }]
  },
  "read_only": false,
  "last_used_at": null,
  "created_at": "2026-12-10T09:30:12Z",
  "updated_at": "2026-12-10T09:30:12Z"
}
```

The API doesn’t try the secret against the service. To test it, wait about a minute and then ask Claude to use the service in a channel where the Bundle is attached.

If the API returns an error, see [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#credential-errors).

## Read a Bundle’s credentials

List a Bundle’s credentials to audit them or to find an ID:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/credentials" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:credentials list \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq
  ```

  ```python Python
  client = anthropic.Anthropic()

  credentials = client.beta.organization.claude_tag.bundles.credentials.list(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  )

  # Automatically fetches more pages as needed.
  for credential in credentials:
      print(credential.id, credential.display_name)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const credentials = await client.beta.organization.claudeTag.bundles.credentials.list(
    "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  for await (const credential of credentials) {
    console.log(credential.id, credential.display_name);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Beta.Organization.ClaudeTag.Bundles.Credentials.List(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  await foreach (var credential in page.Paginate())
  {
      Console.WriteLine($"{credential.ID} {credential.DisplayName}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  credentials := client.Beta.Organization.ClaudeTag.Bundles.Credentials.ListAutoPaging(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleCredentialListParams{},
  )

  for credentials.Next() {
  	credential := credentials.Current()
  	fmt.Println(credential.ID, credential.DisplayName)
  }
  if err := credentials.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var credentials = client.beta().organization().claudeTag().bundles().credentials()
      .list("capp_011CZkZjLP1cWxj5EtMmdgbq");

  for (var credential : credentials.autoPager()) {
      IO.println(credential.id() + " " + credential.displayName());
  }
  ```

  ```php PHP
  $client = new Client();

  $credentials = $client->beta->organization->claudeTag->bundles->credentials->list(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  // Automatically fetches more pages as needed.
  foreach ($credentials->pagingEachItem() as $credential) {
      echo "{$credential->id} {$credential->displayName}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  page = client.beta.organization.claude_tag.bundles.credentials.list(bundle_id)

  page.auto_paging_each do |credential|
    puts "#{credential.id} #{credential.display_name}"
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = CredentialListParams::new("capp_011CZkZjLP1cWxj5EtMmdgbq");
  let mut credentials = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .credentials()
      .list(params)
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(credential) = credentials.try_next().await? {
      println!("{} {}", credential.id, credential.display_name);
  }
  ```
</CodeGroup>

The response is a [paginated list](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#pagination), newest first. It includes credentials that people added outside this API, such as in claude.ai.

The API can’t update or delete [read-only credentials](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#read-only), such as ones of a type that it can’t add. Their `read_only` (java, php: `readOnly`; csharp, go: `ReadOnly`) is `true`.

To read one credential, send its ID:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/credentials/apc_01SvpyRQK3nN6eH9uhRA7n1q" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:credentials retrieve \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --credential-id apc_01SvpyRQK3nN6eH9uhRA7n1q
  ```

  ```python Python
  client = anthropic.Anthropic()

  credential = client.beta.organization.claude_tag.bundles.credentials.retrieve(
      "apc_01SvpyRQK3nN6eH9uhRA7n1q",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
  )

  print(credential.display_name)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const credential = await client.beta.organization.claudeTag.bundles.credentials.retrieve(
    "apc_01SvpyRQK3nN6eH9uhRA7n1q",
    { bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  console.log(credential.display_name);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var credential = await client.Beta.Organization.ClaudeTag.Bundles.Credentials.Retrieve(
      "apc_01SvpyRQK3nN6eH9uhRA7n1q",
      new() { BundleID = "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  Console.WriteLine(credential.DisplayName);
  ```

  ```go Go
  client := anthropic.NewClient()

  credential, err := client.Beta.Organization.ClaudeTag.Bundles.Credentials.Get(
  	context.Background(),
  	"apc_01SvpyRQK3nN6eH9uhRA7n1q",
  	anthropic.BetaOrganizationClaudeTagBundleCredentialGetParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(credential.DisplayName)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.CredentialRetrieveParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = CredentialRetrieveParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .build();
      var credential = client.beta().organization().claudeTag().bundles().credentials()
          .retrieve("apc_01SvpyRQK3nN6eH9uhRA7n1q", params);

      IO.println(credential.displayName());
  }
  ```

  ```php PHP
  $client = new Client();

  $credential = $client->beta->organization->claudeTag->bundles->credentials->retrieve(
      credentialID: 'apc_01SvpyRQK3nN6eH9uhRA7n1q',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  echo "{$credential->displayName}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  credential_id = "apc_01SvpyRQK3nN6eH9uhRA7n1q"
  credential = client.beta.organization.claude_tag.bundles.credentials.retrieve(
    credential_id,
    bundle_id: bundle_id
  )

  puts credential.display_name
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = CredentialRetrieveParams::builder()
      .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .credential_id("apc_01SvpyRQK3nN6eH9uhRA7n1q")
      .build();
  let credential = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .credentials()
      .retrieve(params)
      .await?;

  println!("{}", credential.display_name);
  ```
</CodeGroup>

## Update a credential

Update a credential to rotate its secret or to change its name, hosts, or paths. Fields that you leave out keep their values, and each list that you send replaces the stored list. Some [credential updates](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#updates), such as adding a host, must also send the secret.

<Warning>
  Before you rotate, read the credential and check its hosts and settings, including any [token endpoint](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#jwt-bearer). They apply to the new secret, and someone else might have changed them.
</Warning>

This request rotates a `bearer` secret. Send every header that the credential needs:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/credentials/apc_01SvpyRQK3nN6eH9uhRA7n1q" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d @- <<EOF
  {
    "auth": {
      "type": "bearer",
      "headers": [
        {"name": "Authorization", "value": "Bearer $NEW_BILLING_API_KEY"}
      ]
    }
  }
  EOF
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:credentials update \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --credential-id apc_01SvpyRQK3nN6eH9uhRA7n1q <<YAML
  auth:
    type: bearer
    headers:
      - name: Authorization
        value: "Bearer $NEW_BILLING_API_KEY"
  YAML
  ```

  ```python Python
  import os
  # ...

  client = anthropic.Anthropic()

  secret = os.environ["NEW_BILLING_API_KEY"]

  credential = client.beta.organization.claude_tag.bundles.credentials.update(
      "apc_01SvpyRQK3nN6eH9uhRA7n1q",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
      auth={
          "type": "bearer",
          "headers": [{"name": "Authorization", "value": f"Bearer {secret}"}],
      },
  )

  print(credential.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const secret = process.env.NEW_BILLING_API_KEY;
  if (!secret) {
    throw new Error("NEW_BILLING_API_KEY is not set");
  }

  const credential = await client.beta.organization.claudeTag.bundles.credentials.update(
    "apc_01SvpyRQK3nN6eH9uhRA7n1q",
    {
      bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
      auth: {
        type: "bearer",
        headers: [{ name: "Authorization", value: `Bearer ${secret}` }]
      }
    }
  );

  console.log(credential.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Credentials;

  AnthropicClient client = new();

  var secret =
      Environment.GetEnvironmentVariable("NEW_BILLING_API_KEY")
      ?? throw new InvalidOperationException("Set NEW_BILLING_API_KEY.");

  var credential = await client.Beta.Organization.ClaudeTag.Bundles.Credentials.Update(
      "apc_01SvpyRQK3nN6eH9uhRA7n1q",
      new()
      {
          BundleID = "capp_011CZkZjLP1cWxj5EtMmdgbq",
          Auth = new BetaClaudeTagBundleCredentialBearerAuthParam
          {
              Headers = [new() { Name = "Authorization", Value = $"Bearer {secret}" }],
          },
      }
  );

  Console.WriteLine(credential.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  billingKey, ok := os.LookupEnv("NEW_BILLING_API_KEY")
  if !ok {
  	log.Fatal("NEW_BILLING_API_KEY is not set")
  }

  credential, err := client.Beta.Organization.ClaudeTag.Bundles.Credentials.Update(
  	context.Background(),
  	"apc_01SvpyRQK3nN6eH9uhRA7n1q",
  	anthropic.BetaOrganizationClaudeTagBundleCredentialUpdateParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  		Auth: anthropic.BetaClaudeTagBundleCredentialAuthUpdateUnionParam{
  			OfBearer: &anthropic.BetaClaudeTagBundleCredentialBearerAuthParam{
  				Headers: []anthropic.BetaClaudeTagBundleCredentialHeaderParam{
  					{Name: "Authorization", Value: "Bearer " + billingKey},
  				},
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(credential.ID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.BetaClaudeTagBundleCredentialHeaderParam;
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.CredentialUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var billingApiKey = Objects.requireNonNull(System.getenv("NEW_BILLING_API_KEY"));
      var header = BetaClaudeTagBundleCredentialHeaderParam.builder()
          .name("Authorization")
          .value("Bearer " + billingApiKey)
          .build();
      var params = CredentialUpdateParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .bearerAuth(List.of(header))
          .build();
      var credential = client.beta().organization().claudeTag().bundles().credentials()
          .update("apc_01SvpyRQK3nN6eH9uhRA7n1q", params);

      IO.println(credential.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $apiKey = getenv('NEW_BILLING_API_KEY')
      ?: throw new \RuntimeException('NEW_BILLING_API_KEY is not set');

  $credential = $client->beta->organization->claudeTag->bundles->credentials->update(
      credentialID: 'apc_01SvpyRQK3nN6eH9uhRA7n1q',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      auth: [
          'type' => 'bearer',
          'headers' => [
              ['name' => 'Authorization', 'value' => "Bearer {$apiKey}"],
          ],
      ],
  );

  echo "{$credential->id}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  credential_id = "apc_01SvpyRQK3nN6eH9uhRA7n1q"
  credential = client.beta.organization.claude_tag.bundles.credentials.update(
    credential_id,
    bundle_id: bundle_id,
    auth: {
      type: :bearer,
      headers: [
        { name: "Authorization", value: "Bearer #{ENV.fetch("NEW_BILLING_API_KEY")}" }
      ]
    }
  )

  puts credential.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::credentials::{
          BetaClaudeTagBundleCredentialAuthUpdate, BetaClaudeTagBundleCredentialHeaderParam,
          CredentialUpdateParams,
      },
  };
  use anyhow::Context;

  #[tokio::main]
  async fn main() -> anyhow::Result<()> {
      let client = Client::from_env()?;

      let api_key = std::env::var("NEW_BILLING_API_KEY").context("NEW_BILLING_API_KEY is not set")?;
      let header = BetaClaudeTagBundleCredentialHeaderParam::builder()
          .name("Authorization")
          .value(format!("Bearer {api_key}"))
          .build();
      let params = CredentialUpdateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .credential_id("apc_01SvpyRQK3nN6eH9uhRA7n1q")
          .auth(BetaClaudeTagBundleCredentialAuthUpdate::bearer([header]))
          .build();
      let credential = client
          .beta()
          .organization()
          .claude_tag()
          .bundles()
          .credentials()
          .update(params)
          .await?;

      println!("{}", credential.id);
      Ok(())
  }
  ```
</CodeGroup>

An API update keeps the credential’s ID. Claude Tag starts using the new secret within about a minute, including in work that’s in progress. Wait a few minutes before you revoke the old secret at the service.

## Delete a credential

Deleting a credential ends the access that it gave Claude within about a minute. The secret still works at the service, so if it leaked, revoke it there too.

<Warning>
  You can’t undo deleting a credential. To add it again, you need your own copy of the secret.
</Warning>

Delete a read-only credential in claude.ai. For any other, send its ID:

<CodeGroup>
  ```bash cURL
  curl -X DELETE "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/credentials/apc_01SvpyRQK3nN6eH9uhRA7n1q" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:credentials delete \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --credential-id apc_01SvpyRQK3nN6eH9uhRA7n1q
  ```

  ```python Python
  client = anthropic.Anthropic()

  deleted = client.beta.organization.claude_tag.bundles.credentials.delete(
      "apc_01SvpyRQK3nN6eH9uhRA7n1q",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
  )

  print(deleted.bundle_credential_id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const deleted = await client.beta.organization.claudeTag.bundles.credentials.delete(
    "apc_01SvpyRQK3nN6eH9uhRA7n1q",
    { bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  console.log(deleted.bundle_credential_id);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var deleted = await client.Beta.Organization.ClaudeTag.Bundles.Credentials.Delete(
      "apc_01SvpyRQK3nN6eH9uhRA7n1q",
      new() { BundleID = "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  Console.WriteLine(deleted.BundleCredentialID);
  ```

  ```go Go
  client := anthropic.NewClient()

  deleted, err := client.Beta.Organization.ClaudeTag.Bundles.Credentials.Delete(
  	context.Background(),
  	"apc_01SvpyRQK3nN6eH9uhRA7n1q",
  	anthropic.BetaOrganizationClaudeTagBundleCredentialDeleteParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(deleted.BundleCredentialID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.CredentialDeleteParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = CredentialDeleteParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .build();
      var deleted = client.beta().organization().claudeTag().bundles().credentials()
          .delete("apc_01SvpyRQK3nN6eH9uhRA7n1q", params);

      IO.println(deleted.bundleCredentialId());
  }
  ```

  ```php PHP
  $client = new Client();

  $deleted = $client->beta->organization->claudeTag->bundles->credentials->delete(
      credentialID: 'apc_01SvpyRQK3nN6eH9uhRA7n1q',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  echo "{$deleted->bundleCredentialID}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  credential_id = "apc_01SvpyRQK3nN6eH9uhRA7n1q"
  deleted = client.beta.organization.claude_tag.bundles.credentials.delete(
    credential_id,
    bundle_id: bundle_id
  )

  puts deleted.bundle_credential_id
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = CredentialDeleteParams::builder()
      .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .credential_id("apc_01SvpyRQK3nN6eH9uhRA7n1q")
      .build();
  let deleted = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .credentials()
      .delete(params)
      .await?;

  println!("{}", deleted.bundle_credential_id);
  ```
</CodeGroup>

The response holds the deleted credential’s ID in `bundle_credential_id` (java: `bundleCredentialId`; php: `bundleCredentialID`; csharp, go: `BundleCredentialID`).

## Considerations

Plan for the following:

* **The API can change credentials that people added:** Any key with the `write:claude_tag` scope can update or delete them unless they’re read-only, so limit who holds one.
* **A credential’s ID can change:** When a person replaces a secret in claude.ai, the credential gets a new ID, and the old one returns `404`. List the credentials to find the new one.
* **Some organizations can’t add or update credentials:** [Organizations with restricted changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#restricted-organizations) include ones that store data outside the US.
* **Some Bundles change only in claude.ai:** [Bundles that the API can’t change](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#claude-ai-only) include the one that an [on-call setup](https://claude.com/docs/claude-tag/admins/setup-oncall) attaches.

## Reference

<CardGroup cols={2}>
  <Card title="Claude Tag credential fields and rules" icon="list" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules">
    Look up endpoints, fields, credential types, and limits
  </Card>

  <Card title="Claude Tag Activity Feed events" icon="clock" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/activity-feed-events">
    Look up the events that a credential change records
  </Card>
</CardGroup>
