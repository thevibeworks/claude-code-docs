---
title: Claude Tag credential fields and rules
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules
description: Endpoints, fields, and types for a Bundle's credentials, with limits and the rules for hosts, paths, updates, and read-only credentials.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

These fields and rules apply when you [manage a Claude Tag Bundle’s credentials](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credentials). For each error code and its fix, use [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#credential-errors).

## Credential endpoints

Each URL starts with `https://api.anthropic.com/v1/organizations/claude_tag/bundles/{bundle_id}`. Send an [Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#scopes) and the [Claude Tag API headers](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#clients-and-headers).

| Request | What it does |
| ----- | ----- |
| `POST /credentials` | Adds a credential and returns it |
| `GET /credentials` | Returns the Bundle’s credentials as a [paginated list](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#pagination) |
| `GET /credentials/{credential_id}` | Returns one credential |
| `POST /credentials/{credential_id}` | Updates a credential and returns it |
| `DELETE /credentials/{credential_id}` | Deletes a credential and returns its ID in `bundle_credential_id` (java: `bundleCredentialId`; php: `bundleCredentialID`; csharp, go: `BundleCredentialID`) |

## Credential fields

A request that adds a credential takes these fields. If the API refuses any field, it stores nothing.

| Field | Type | Description |
| ----- | ----- | ----- |
| `display_name` (java, php: `displayName`; csharp, go: `DisplayName`) | String | Required. A name on one line. It can’t be blank or contain `sk-ant-`. |
| `allowed_hosts` (java, php: `allowedHosts`; csharp, go: `AllowedHosts`) | List of strings | Required. The [hosts that get the credential](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#hosts-and-paths). |
| `path_prefixes` (java, php: `pathPrefixes`; csharp, go: `PathPrefixes`) | List of strings | Optional. The paths that get the credential. Defaults to every path. |
| `auth` (csharp, go: `Auth`) | Object | Required. The secret and settings for one of the [credential types](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#types). |

A credential in a response holds the same fields, but its `auth` (csharp, go: `Auth`) leaves out each field that this page marks as secret. It also holds these fields:

| Field | Type | Description |
| ----- | ----- | ----- |
| `type` (csharp, go: `Type`; java: `_type()`) | String | Always `bundle_credential`. |
| `id` (csharp, go: `ID`) | String | The credential’s ID, which starts with `apc_`. |
| `bundle_id` (java: `bundleId`; php: `bundleID`; csharp, go: `BundleID`) | String | The Bundle’s ID. |
| `read_only` (java, php: `readOnly`; csharp, go: `ReadOnly`) | Boolean | `true` for a [read-only credential](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#read-only). |
| `last_used_at` (java, php: `lastUsedAt`; csharp, go: `LastUsedAt`) | RFC 3339 timestamp | When the credential was last used. It’s `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`; go: `time.Time{}`) before the first use and can lag behind the latest one. |
| `created_at` (java, php: `createdAt`; csharp, go: `CreatedAt`), `updated_at` (java, php: `updatedAt`; csharp, go: `UpdatedAt`) | RFC 3339 timestamp | When the credential was added and last changed. |

## Credential types

The API can add, update, and delete four types of credentials. Set `auth.type` to the type’s name, and put the type’s fields beside it in `auth` (csharp, go: `Auth`).

When Claude’s request matches one of these credentials, Claude Tag removes any `Authorization` header that Claude sent, even if the credential uses another header.

### `bearer`

A `bearer` credential adds HTTP headers to Claude’s request, replacing any with the same name. Its `headers` (csharp, go: `Headers`) field is a list of objects with these fields:

| Field | Description |
| ----- | ----- |
| `name` (csharp, go: `Name`) | Required. The header’s name, such as `Authorization`. |
| `value` (csharp, go: `Value`) | Required, secret. The header’s whole value, including any scheme, such as `Bearer YOUR_TOKEN`. It can’t start or end with a space. |

The API ignores case in names, and a credential can’t repeat one. It also can’t set these headers:

* `Connection`
* `Content-Length`
* `Host`
* `Keep-Alive`
* `TE`
* `Trailer`
* `Transfer-Encoding`
* `Upgrade`
* Any header that starts with `Proxy-`

For a sample, see [Add a credential](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credentials#add).

### `basic`

A `basic` credential sends a username and password with HTTP Basic authentication.

| Field | Description |
| ----- | ----- |
| `username` (csharp, go: `Username`) | Required, secret. Some services take their API key here. |
| `password` (csharp, go: `Password`) | Required, secret. It can be an empty string. |

### `gcp_service_account_key`

With a `gcp_service_account_key` credential, Claude Tag gets an access token from Google and adds it to Claude’s request. In `allowed_hosts` (java, php: `allowedHosts`; csharp, go: `AllowedHosts`), list the hosts of the Google APIs that Claude calls. You don’t need to list Google’s token host.

| Field | Description |
| ----- | ----- |
| `key` (csharp, go: `Key`) | Required, secret. The text of a Google Cloud service account’s JSON key file as a string. |
| `scope` (csharp, go: `Scope`) | Required. One or more OAuth scopes, separated by spaces. |
| `subject` (csharp, go: `Subject`) | Optional. The email address of a Google Workspace user to act as. Without it, Claude acts as the service account. |

To use `subject` (csharp, go: `Subject`), the service account needs domain-wide delegation, which a Google Workspace administrator grants.

This request adds a service account key from the file `service-account-key.json`:

<CodeGroup>
  ```bash cURL
  # Requires jq, which turns the key file into a JSON string
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/credentials" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d @- <<EOF
  {
    "display_name": "Cloud Storage reports",
    "allowed_hosts": ["storage.googleapis.com"],
    "auth": {
      "type": "gcp_service_account_key",
      "key": $(jq -Rs . service-account-key.json),
      "scope": "https://www.googleapis.com/auth/devstorage.read_only"
    }
  }
  EOF
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:credentials create \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq <<'YAML'
  display_name: Cloud Storage reports
  allowed_hosts: [storage.googleapis.com]
  auth:
    type: gcp_service_account_key
    key: "@./service-account-key.json"
    scope: https://www.googleapis.com/auth/devstorage.read_only
  YAML
  ```

  ```python Python
  from pathlib import Path
  # ...

  client = anthropic.Anthropic()

  credential = client.beta.organization.claude_tag.bundles.credentials.create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      display_name="Cloud Storage reports",
      allowed_hosts=["storage.googleapis.com"],
      auth={
          "type": "gcp_service_account_key",
          "key": Path("service-account-key.json").read_text(),
          "scope": "https://www.googleapis.com/auth/devstorage.read_only",
      },
  )

  print(credential.id)
  ```

  ```typescript TypeScript
  import { readFile } from "node:fs/promises";

  const client = new Anthropic();

  const credential = await client.beta.organization.claudeTag.bundles.credentials.create(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    {
      display_name: "Cloud Storage reports",
      allowed_hosts: ["storage.googleapis.com"],
      auth: {
        type: "gcp_service_account_key",
        key: await readFile("service-account-key.json", "utf8"),
        scope: "https://www.googleapis.com/auth/devstorage.read_only"
      }
    }
  );

  console.log(credential.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Credentials;

  AnthropicClient client = new();

  var credential = await client.Beta.Organization.ClaudeTag.Bundles.Credentials.Create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new()
      {
          DisplayName = "Cloud Storage reports",
          AllowedHosts = ["storage.googleapis.com"],
          Auth = new BetaClaudeTagBundleCredentialGcpServiceAccountKeyAuthParam
          {
              Key = await File.ReadAllTextAsync("service-account-key.json"),
              Scope = "https://www.googleapis.com/auth/devstorage.read_only",
          },
      }
  );

  Console.WriteLine(credential.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  key, err := os.ReadFile("service-account-key.json")
  if err != nil {
  	log.Fatal(err)
  }

  credential, err := client.Beta.Organization.ClaudeTag.Bundles.Credentials.New(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleCredentialNewParams{
  		DisplayName:  "Cloud Storage reports",
  		AllowedHosts: []string{"storage.googleapis.com"},
  		Auth: anthropic.BetaClaudeTagBundleCredentialAuthParamUnion{
  			OfGCPServiceAccountKey: &anthropic.BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam{
  				Key:   string(key),
  				Scope: "https://www.googleapis.com/auth/devstorage.read_only",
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
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.BetaClaudeTagBundleCredentialGcpServiceAccountKeyAuthParam;
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.CredentialCreateParams;

  void main() throws IOException {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var auth = BetaClaudeTagBundleCredentialGcpServiceAccountKeyAuthParam.builder()
          .key(Files.readString(Path.of("service-account-key.json")))
          .scope("https://www.googleapis.com/auth/devstorage.read_only")
          .build();
      var params = CredentialCreateParams.builder()
          .displayName("Cloud Storage reports")
          .addAllowedHost("storage.googleapis.com")
          .auth(auth)
          .build();
      var credential = client.beta().organization().claudeTag().bundles().credentials()
          .create("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      IO.println(credential.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $key = file_get_contents('service-account-key.json')
      ?: throw new \RuntimeException('Could not read the key file');

  $credential = $client->beta->organization->claudeTag->bundles->credentials->create(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      displayName: 'Cloud Storage reports',
      allowedHosts: ['storage.googleapis.com'],
      auth: [
          'type' => 'gcp_service_account_key',
          'key' => $key,
          'scope' => 'https://www.googleapis.com/auth/devstorage.read_only',
      ],
  );

  echo "{$credential->id}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  credential = client.beta.organization.claude_tag.bundles.credentials.create(
    bundle_id,
    display_name: "Cloud Storage reports",
    allowed_hosts: ["storage.googleapis.com"],
    auth: {
      type: :gcp_service_account_key,
      key: File.read("service-account-key.json"),
      scope: "https://www.googleapis.com/auth/devstorage.read_only"
    }
  )

  puts credential.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::credentials::{
          BetaClaudeTagBundleCredentialGcpServiceAccountKeyAuthParam, CredentialCreateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      // cargo add anthropic --features admin
      let client = Client::from_env()?;

      let key = tokio::fs::read_to_string("service-account-key.json").await?;
      let auth = BetaClaudeTagBundleCredentialGcpServiceAccountKeyAuthParam::builder()
          .key(key)
          .scope("https://www.googleapis.com/auth/devstorage.read_only")
          .build();
      let params = CredentialCreateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .display_name("Cloud Storage reports")
          .allowed_hosts(["storage.googleapis.com"])
          .auth(auth)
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

### `oauth2_jwt_bearer`

With an `oauth2_jwt_bearer` credential, Claude Tag signs a JSON Web Token (JWT) with RS256 and exchanges it for an access token, as [RFC 7523](https://www.rfc-editor.org/rfc/rfc7523) describes. It adds that token in the `Authorization` header.

| Field | Description |
| ----- | ----- |
| `private_key` (java, php: `privateKey`; csharp, go: `PrivateKey`) | Required, secret. An unencrypted RSA private key in PEM format. |
| `token_endpoint` (java, php: `tokenEndpoint`; csharp, go: `TokenEndpoint`) | Required. The HTTPS URL that exchanges the JWT. It can’t have an IP address, username, query, or fragment. |
| `issuer` (csharp, go: `Issuer`) | Required. The JWT’s `iss` claim. |
| `audience` (csharp, go: `Audience`) | Required. The JWT’s `aud` claim. |
| `subject` (csharp, go: `Subject`) | Optional. The JWT’s `sub` claim. |
| `scope` (csharp, go: `Scope`) | Optional. The JWT’s `scope` claim. |
| `jwt_lifetime_seconds` (java, php: `jwtLifetimeSeconds`; csharp: `JwtLifetimeSeconds`; go: `JWTLifetimeSeconds`) | Optional. How long the JWT is valid, as an integer. Defaults to 300. |

These rules apply to the exchange:

* **Hosts:** `allowed_hosts` (java, php: `allowedHosts`; csharp, go: `AllowedHosts`) doesn’t need the token endpoint’s host, because Claude Tag sends that request, not Claude.
* **Scope:** `scope` (csharp, go: `Scope`) is sent only in the JWT. If the service doesn’t read it there, the access token can have more or less access than you asked for.
* **Instance URL:** If the token response has an `instance_url`, as Salesforce’s does, the access token goes only to that URL’s host. List that host in `allowed_hosts` (java, php: `allowedHosts`; csharp, go: `AllowedHosts`), or no request gets the token.

This request adds a JWT bearer credential with the key from the file `private-key.pem`:

<CodeGroup>
  ```bash cURL
  # Requires jq, which turns the key file into a JSON string
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/credentials" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d @- <<EOF
  {
    "display_name": "Customer records",
    "allowed_hosts": ["crm.example.com"],
    "auth": {
      "type": "oauth2_jwt_bearer",
      "private_key": $(jq -Rs . private-key.pem),
      "token_endpoint": "https://login.example.com/oauth2/token",
      "issuer": "crm-client",
      "audience": "https://login.example.com"
    }
  }
  EOF
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:credentials create \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq <<'YAML'
  display_name: Customer records
  allowed_hosts: [crm.example.com]
  auth:
    type: oauth2_jwt_bearer
    private_key: "@./private-key.pem"
    token_endpoint: https://login.example.com/oauth2/token
    issuer: crm-client
    audience: https://login.example.com
  YAML
  ```

  ```python Python
  from pathlib import Path
  # ...

  client = anthropic.Anthropic()

  credential = client.beta.organization.claude_tag.bundles.credentials.create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      display_name="Customer records",
      allowed_hosts=["crm.example.com"],
      auth={
          "type": "oauth2_jwt_bearer",
          "private_key": Path("private-key.pem").read_text(),
          "token_endpoint": "https://login.example.com/oauth2/token",
          "issuer": "crm-client",
          "audience": "https://login.example.com",
      },
  )

  print(credential.id)
  ```

  ```typescript TypeScript
  import { readFile } from "node:fs/promises";

  const client = new Anthropic();

  const credential = await client.beta.organization.claudeTag.bundles.credentials.create(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    {
      display_name: "Customer records",
      allowed_hosts: ["crm.example.com"],
      auth: {
        type: "oauth2_jwt_bearer",
        private_key: await readFile("private-key.pem", "utf8"),
        token_endpoint: "https://login.example.com/oauth2/token",
        issuer: "crm-client",
        audience: "https://login.example.com"
      }
    }
  );

  console.log(credential.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Credentials;

  AnthropicClient client = new();

  var credential = await client.Beta.Organization.ClaudeTag.Bundles.Credentials.Create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new()
      {
          DisplayName = "Customer records",
          AllowedHosts = ["crm.example.com"],
          Auth = new BetaClaudeTagBundleCredentialOAuth2JwtBearerAuthParam
          {
              PrivateKey = await File.ReadAllTextAsync("private-key.pem"),
              TokenEndpoint = "https://login.example.com/oauth2/token",
              Issuer = "crm-client",
              Audience = "https://login.example.com",
          },
      }
  );

  Console.WriteLine(credential.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  privateKey, err := os.ReadFile("private-key.pem")
  if err != nil {
  	log.Fatal(err)
  }

  credential, err := client.Beta.Organization.ClaudeTag.Bundles.Credentials.New(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleCredentialNewParams{
  		DisplayName:  "Customer records",
  		AllowedHosts: []string{"crm.example.com"},
  		Auth: anthropic.BetaClaudeTagBundleCredentialAuthParamUnion{
  			OfOAuth2JWTBearer: &anthropic.BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam{
  				PrivateKey:    string(privateKey),
  				TokenEndpoint: "https://login.example.com/oauth2/token",
  				Issuer:        "crm-client",
  				Audience:      "https://login.example.com",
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
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.BetaClaudeTagBundleCredentialOAuth2JwtBearerAuthParam;
  import com.anthropic.models.beta.organization.claudetag.bundles.credentials.CredentialCreateParams;

  void main() throws IOException {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var auth = BetaClaudeTagBundleCredentialOAuth2JwtBearerAuthParam.builder()
          .privateKey(Files.readString(Path.of("private-key.pem")))
          .tokenEndpoint("https://login.example.com/oauth2/token")
          .issuer("crm-client")
          .audience("https://login.example.com")
          .build();
      var params = CredentialCreateParams.builder()
          .displayName("Customer records")
          .addAllowedHost("crm.example.com")
          .auth(auth)
          .build();
      var credential = client.beta().organization().claudeTag().bundles().credentials()
          .create("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      IO.println(credential.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $privateKey = file_get_contents('private-key.pem')
      ?: throw new \RuntimeException('Could not read the key file');

  $credential = $client->beta->organization->claudeTag->bundles->credentials->create(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      displayName: 'Customer records',
      allowedHosts: ['crm.example.com'],
      auth: [
          'type' => 'oauth2_jwt_bearer',
          'privateKey' => $privateKey,
          'tokenEndpoint' => 'https://login.example.com/oauth2/token',
          'issuer' => 'crm-client',
          'audience' => 'https://login.example.com',
      ],
  );

  echo "{$credential->id}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  credential = client.beta.organization.claude_tag.bundles.credentials.create(
    bundle_id,
    display_name: "Customer records",
    allowed_hosts: ["crm.example.com"],
    auth: {
      type: :oauth2_jwt_bearer,
      private_key: File.read("private-key.pem"),
      token_endpoint: "https://login.example.com/oauth2/token",
      issuer: "crm-client",
      audience: "https://login.example.com"
    }
  )

  puts credential.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::credentials::{
          BetaClaudeTagBundleCredentialOAuth2JwtBearerAuthParam, CredentialCreateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let private_key = tokio::fs::read_to_string("private-key.pem").await?;
      let auth = BetaClaudeTagBundleCredentialOAuth2JwtBearerAuthParam::builder()
          .private_key(private_key)
          .token_endpoint("https://login.example.com/oauth2/token")
          .issuer("crm-client")
          .audience("https://login.example.com")
          .build();
      let params = CredentialCreateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .display_name("Customer records")
          .allowed_hosts(["crm.example.com"])
          .auth(auth)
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

## Credential hosts and paths

A credential that you add applies when Claude’s request matches both its hosts and its path prefixes. The request must use HTTPS on port 443 and can use any method.

| Field | Example entry | What it matches |
| ----- | ----- | ----- |
| `allowed_hosts` | `api.example.com` | That host only |
| `allowed_hosts` | `*.example.com` | Every host under `example.com` at any depth, but not `example.com` itself |
| `path_prefixes` | `/v1/data` | Every path that starts with that text, including `/v1/data-2` |
| `path_prefixes` | `/v1/data/` | Paths under `/v1/data/`, but not `/v1/data` itself |

An empty `path_prefixes` (java, php: `pathPrefixes`; csharp, go: `PathPrefixes`) list matches every path. Sending JSON `null` stores an empty list.

The API refuses these entries:

* An IP address, a name with no dot, a host with a scheme or port, or `*` alone
* A `*.` entry that covers hosts of unrelated owners, such as `*.com` or `*.github.io`
* A host that no credential can reach, such as one of Anthropic’s own
* A host or wildcard that overlaps a [block entry](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domains#block) for port 443 in any of your Bundles, even for only some methods or paths
* A path prefix that is `/` alone or doesn’t start with `/`

Path prefixes don’t replace the service’s own permissions, so limit the secret at the service too.

Credentials don’t apply to [requests that domain entries don’t cover](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#not-covered), even though the API accepts their hosts. In an [environment that Anthropic hosts](https://claude.com/docs/claude-tag/concepts/glossary#environment), these include requests to GitHub and from Claude’s fetch tool.

### Overlapping credentials

Adding or updating a credential returns `409` if it would create one of these overlaps within a Bundle:

* The credential has exactly the same hosts and path prefixes, in any order, as another that isn’t read-only.
* The credential covers a host that a read-only credential covers, whatever their paths.

The API accepts other overlaps, with these results for Claude’s requests:

* **Several credentials match:** Claude Tag sends the one that comes first in the [order of precedence](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#order). If they’re at the same level, you can’t choose which.
* **A credential and an [allow entry](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domains#allow) match:** The [request can lose its credential](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#allow-side-effects) in some channels, so don’t add an allow entry for the same requests.

## Credential updates

An update keeps each field that you leave out. Fields that you send have these results:

| Field | Result |
| ----- | ----- |
| `display_name` | Replaces the name |
| `allowed_hosts`, `path_prefixes` | Replaces the whole list |
| `auth` for `bearer` or `basic` | Replaces the whole object |
| `auth` for `gcp_service_account_key` or `oauth2_jwt_bearer` | Changes only the fields that you send in it, and `null` resets an optional field |

If you send `auth` (csharp, go: `Auth`), it must hold the credential’s `type`, which can’t change. To use another type, delete the credential and add another.

An update that does either of the following must send the secret, or it returns `400` with `credential_auth_required`:

* Lets the credential match requests that it didn’t match before, such as by adding or replacing a host
* Changes a setting in `auth` (csharp, go: `Auth`), such as `scope` (csharp, go: `Scope`) or `token_endpoint` (java, php: `tokenEndpoint`; csharp, go: `TokenEndpoint`)

The secret that you send replaces the stored one:

| Type | Secret to send in `auth` |
| ----- | ----- |
| `bearer` | `headers` with every header and its value |
| `basic` | `username` and `password` |
| `gcp_service_account_key` | `key` |
| `oauth2_jwt_bearer` | `private_key` |

## Read-only credentials

The API can read a credential whose `read_only` (java, php: `readOnly`; csharp, go: `ReadOnly`) is `true`, but an update or delete returns `400` with `credential_read_only`. People change and delete it in claude.ai. Read-only describes what this API can change, not what Claude can do.

A credential is read-only in these cases:

* Its `auth.type` isn’t one of the four [credential types](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credential-rules#types) that the API can add. Examples are `aws_sigv4` and `oauth2_authorization_code`.
* It has a setting that this API doesn’t have, such as a limit on HTTP methods, another port, or extra JWT claims.
* Claude can’t use it because it’s waiting for approval or isn’t enabled in claude.ai.

A change in claude.ai can make a credential that you added read-only. The API then can’t rotate its secret.

The API doesn’t show which paths a read-only credential matches. Its `path_prefixes` (java, php: `pathPrefixes`; csharp, go: `PathPrefixes`) is always `null` (python, rust: `None`; ruby, go: `nil`; java: `Optional.empty()`), so check its paths in claude.ai.

## Credential limits

You can add credentials until a Bundle holds 100, including any that people added. After that, adding one returns `400` with `credential_limit_exceeded`.

A request outside any of these limits returns `400` with no error code:

| Field | Limit |
| ----- | ----- |
| `display_name` | 255 characters |
| `allowed_hosts` | 1–100 entries |
| `path_prefixes` | 8 entries of up to 128 bytes each |
| `headers` | 1–16 entries |
| A header’s `name` | 128 bytes |
| A header’s `value` | 8,192 bytes |
| `username` | 1–512 bytes |
| `password` | 8,192 bytes |
| `key`, `private_key` | 65,536 bytes |
| `jwt_lifetime_seconds` | 1–3,600 |
| `token_endpoint`, `issuer`, `audience`, `subject`, `scope` | 4,096 bytes each |
