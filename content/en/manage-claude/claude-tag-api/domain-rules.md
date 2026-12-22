---
title: Claude Tag domain fields and rules
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules
description: Endpoints and fields for a Bundle's domain entries, with the order of precedence and the requests that entries don't cover.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

These fields and rules apply when you [manage a Claude Tag Bundle’s domains](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domains). For each error code and its fix, use [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#domain-errors).

## Domain endpoints

Each URL starts with `https://api.anthropic.com/v1/organizations/claude_tag/bundles/{bundle_id}`. Send an [Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#scopes) and the [Claude Tag API headers](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#clients-and-headers).

| Request | What it does |
| ----- | ----- |
| `POST /domains` | Adds a domain entry and returns it |
| `GET /domains` | Returns the Bundle’s domain entries as a [paginated list](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#pagination) |
| `GET /domains/{domain_id}` | Returns one domain entry |
| `POST /domains/{domain_id}` | Updates a domain entry and returns it |
| `DELETE /domains/{domain_id}` | Deletes a domain entry and returns its ID in `bundle_domain_id` (java: `bundleDomainId`; php: `bundleDomainID`; csharp, go: `BundleDomainID`) |

## Domain entry fields

The API reference and error messages call a domain entry a Bundle Domain. A request that adds one takes these fields:

| Field | Type | Description |
| ----- | ----- | ----- |
| `match` (csharp, go: `Match`; rust: `request_match`) | Object | Required. The [match fields](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#match), which select requests. |
| `action` (csharp, go: `Action`) | Object | Required. `{"type": "allow"}` for an allow entry or `{"type": "block"}` for a block entry. |

A domain entry in a response holds the same fields and these:

| Field | Type | Description |
| ----- | ----- | ----- |
| `type` (csharp, go: `Type`; java: `_type()`) | String | Always `bundle_domain`. |
| `id` (csharp, go: `ID`) | String | The entry’s ID, which starts with `apr_`. |
| `bundle_id` (java: `bundleId`; php: `bundleID`; csharp, go: `BundleID`) | String | The Bundle’s ID. |
| `match.condition` (csharp, go: `Match.Condition`; rust: `request_match.condition`) | String | An extra condition on the request in Common Expression Language (CEL). It’s `null` (python, rust: `None`; ruby: `nil`; java: `Optional.empty()`; go: `""`) if there is none. The API can’t set it. |
| `read_only` (java, php: `readOnly`; csharp, go: `ReadOnly`) | Boolean | `true` for a [read-only entry](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#read-only). |
| `created_at` (java, php: `createdAt`; csharp, go: `CreatedAt`), `updated_at` (java, php: `updatedAt`; csharp, go: `UpdatedAt`) | RFC 3339 timestamp | When the entry was added and last changed. |

## Match fields

The fields that you can send in `match` (csharp, go: `Match`; rust: `request_match`) are lists. A domain entry matches a request that fits at least one item in every list. When you add an entry, a field that you leave out gets its default:

| Field | What it lists | Default for allow | Default for block |
| ----- | ----- | ----- | ----- |
| `hosts` (csharp, go: `Hosts`) | [Hosts](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#hosts) | Required | Required |
| `ports` (csharp, go: `Ports`) | Port numbers from 1 to 65,535 | `443` | Every port |
| `methods` (csharp, go: `Methods`; ruby: `http_methods`) | [HTTP methods](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#methods) | `GET`, `HEAD`, `OPTIONS` | Every method |
| `path_patterns` (java, php: `pathPatterns`; csharp, go: `PathPatterns`) | [Path patterns](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#path-patterns) | Every path | Every path |

To match every method or path, send `null` for that field. To make a block entry match every port, set `ports` (csharp, go: `Ports`) to `null`. An allow entry’s ports must be a list. [Domain entry updates](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#updates) has a sample.

In an [environment that Anthropic hosts](https://claude.com/docs/claude-tag/concepts/glossary#environment), an allow entry can’t give Claude access to these:

* HTTPS on a port other than 443
* A non-HTTP protocol, such as SSH
* A private network address

### Hosts

A host can’t have a scheme, port, or path. Write it in one of these forms:

| Form | What it matches |
| ----- | ----- |
| `example.com` | That host only |
| `*.example.com` | Every host under `example.com` at any depth, but not `example.com` itself |
| `*` | Every host |

You can use `*` only in an allow entry that has no other host. Before you do, read [Allow all hosts](https://claude.com/docs/claude-tag/admins/add-connections#allow-all-hosts) in the Claude Tag documentation.

The API refuses a name with no dot, such as `localhost`, and a wildcard over a top-level domain, such as `*.com`.

### HTTP methods

`methods` (csharp, go: `Methods`; ruby: `http_methods`) takes `GET`, `HEAD`, `POST`, `PUT`, `PATCH`, `DELETE`, and `OPTIONS`.

A block entry blocks only the methods that it lists. One that lists all seven still doesn’t block another method, such as `PROPFIND`. To block every method, set `methods` (csharp, go: `Methods`; ruby: `http_methods`) to `null`.

To let only some methods through, list them in an allow entry that names the host. Other methods still go through if a credential or another allow entry matches them.

### Path patterns

Each path pattern is an [RE2 regular expression](https://github.com/google/re2/wiki/Syntax), compared with the request’s decoded path without its query string.

A pattern can match anywhere in the path, so start it with `^` to match from the beginning:

| Pattern | What it matches |
| ----- | ----- |
| `/docs` | `/docs`, `/docs-old`, and `/private/docs/plan` |
| `^/docs/` | Paths under `/docs/`, but not `/docs` itself |

## Order of precedence

In an environment that Anthropic hosts, [Agent Proxy](https://claude.com/docs/claude-tag/concepts/glossary#agent-proxy) checks these levels in order. It stops at the first level that has a domain entry or a [Bundle credential](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credentials) that matches the request:

1. Bundles attached to the Slack channel, including by a rule in claude.ai that applies a Bundle in many channels.
2. Bundles attached to the channel’s workspace.
3. Bundles attached to your Slack defaults, which cover every workspace.
4. Bundles attached more widely, such as to your organization.

The result depends on what matches at that level:

* **A block entry:** The request is refused, even if an allow entry or a credential at the same level also matches.
* **Only an allow entry or a credential:** The request goes through.

If nothing matches the request, the result depends on its host:

* **A host that an allow entry limits to some methods or paths:** The request is refused. The entry can be at any of these levels. An entry for `*` or one limited only by port doesn’t count.
* **Any other host:** The request goes through only if the environment’s network access setting allows it.

This order has these exceptions:

* A request that an allow entry lets through [usually still gets a matching credential](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#allow-side-effects) from a wider level.
* [Read-only entries](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#read-only) can have a priority that the API doesn’t show.
* A channel with [channel-only access](https://claude.com/docs/claude-tag/admins/restrict-access#how-channel-only-works) can’t use credentials from its workspace or a wider level.

### Keeping a host blocked everywhere

Suppose a workspace’s Bundle blocks `api.example.com`. A channel can still reach that host if a Bundle attached to the channel allows it. To find every exception, check the following:

* The allow entries of each Bundle, including entries for `*` and `*.example.com`
* The credentials of each Bundle
* Each [channel’s own Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#claude-tag-managed) in claude.ai, because the API can’t read it
* Each channel’s environment, which controls some [requests that domain entries don’t cover](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#not-covered)

### When an allow entry takes access away

An allow entry can have these effects on requests that already work:

* **Requests that only the environment allowed can be refused:** By default, an allow entry limits its hosts to `GET`, `HEAD`, and `OPTIONS`. A `POST` request to one of them is then refused, unless another allow entry or a credential matches it.
* **Requests can lose their credential:** A request that matches both an allow entry and a credential usually gets the credential. In some channels, such as those with channel-only access, it can go out without it. Don’t add an allow entry for requests that a credential already matches.
* **Some tools can fail:** Agent Proxy decrypts requests to the entry’s hosts, which breaks client certificates and certificate pinning. For some Anthropic and GitHub hosts, such as `ghcr.io`, it also removes an `Authorization` header that Claude sets itself.

### Blocking part of a host

Block the whole host when you can. Blocking only some methods or paths has two drawbacks:

* **It’s less dependable:** The service might offer the same action through another method or path.
* **Some tools can fail:** Agent Proxy decrypts requests to the rest of the host, [as it does for an allow entry](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#allow-side-effects).

## Requests that domain entries don’t cover

Domain entries apply only to requests that go through [Agent Proxy](https://claude.com/docs/claude-tag/concepts/glossary#agent-proxy). In an environment that Anthropic hosts, they don’t allow or block requests such as these:

| Request | What controls it |
| ----- | ----- |
| Pages that Claude opens with its fetch tool | The environment’s network access setting |
| Plain HTTP requests and some package installs | The environment’s network access setting |
| API requests and Git operations on GitHub | The [repositories that Claude can use](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories) |
| Web search | No network setting, because it runs on Anthropic’s servers |

To keep the fetch tool and plain HTTP requests from reaching a blocked host, you must also use an [environment that doesn’t allow the host](https://claude.com/docs/claude-tag/admins/add-connections#broad-web-access-through-the-environment).

### Self-hosted environments

In an environment that you host, domain entries apply only if its sessions send their requests through an Agent Proxy. For a proxy that you run, see [Self-hosted Agent Proxy](https://code.claude.com/docs/en/self-hosted-agent-proxy) in the Claude Code documentation.

## Domain entry updates

An update takes `match` (csharp, go: `Match`; rust: `request_match`), `action` (csharp, go: `Action`), or both, and follows these rules:

* **Fields that you leave out:** They keep their values, including fields inside `match` (csharp, go: `Match`; rust: `request_match`).
* **Lists that you send:** Each replaces the stored list.
* **Switching between allow and block:** Send `ports` (csharp, go: `Ports`), `methods` (csharp, go: `Methods`; ruby: `http_methods`), and `path_patterns` (java, php: `pathPatterns`; csharp, go: `PathPatterns`) in the same request as the new `action` (csharp, go: `Action`). Otherwise, the request returns `400` with no error code.
* **Sending back an entry that you read:** Send only `match` (csharp, go: `Match`; rust: `request_match`) and `action` (csharp, go: `Action`), and leave out `match.condition` (csharp, go: `Match.Condition`; rust: `request_match.condition`), which the API can’t set.

This request turns an allow entry into a block entry for every request to its hosts:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/domains/apr_01Tk7mWb4XcQ9dF2yLs8Vn3e" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{
      "match": {"ports": null, "methods": null, "path_patterns": null},
      "action": {"type": "block"}
    }'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:domains update \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --domain-id apr_01Tk7mWb4XcQ9dF2yLs8Vn3e \
    --match '{ports: null, methods: null, path_patterns: null}' \
    --action '{type: block}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  domain = client.beta.organization.claude_tag.bundles.domains.update(
      "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
      match={"ports": None, "methods": None, "path_patterns": None},
      action={"type": "block"},
  )

  print(domain.action.type)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const domain = await client.beta.organization.claudeTag.bundles.domains.update(
    "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
    {
      bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
      match: { ports: null, methods: null, path_patterns: null },
      action: { type: "block" }
    }
  );

  console.log(domain.action.type);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Domains;

  AnthropicClient client = new();

  var domain = await client.Beta.Organization.ClaudeTag.Bundles.Domains.Update(
      "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
      new()
      {
          BundleID = "capp_011CZkZjLP1cWxj5EtMmdgbq",
          Match = new()
          {
              Ports = null,
              Methods = null,
              PathPatterns = null,
          },
          Action = new BetaClaudeTagBundleDomainBlock(),
      }
  );

  Console.WriteLine(domain.Action.Type);
  ```

  ```go Go
  client := anthropic.NewClient()

  domain, err := client.Beta.Organization.ClaudeTag.Bundles.Domains.Update(
  	context.Background(),
  	"apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
  	anthropic.BetaOrganizationClaudeTagBundleDomainUpdateParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  		Match: anthropic.BetaClaudeTagBundleDomainMatchUpdateParam{
  			Ports:        param.NullSlice[[]int64](),
  			Methods:      param.NullSlice[[]anthropic.BetaClaudeTagBundleDomainMethod](),
  			PathPatterns: param.NullSlice[[]string](),
  		},
  		Action: anthropic.BetaClaudeTagBundleDomainActionUnionParam{
  			OfBlock: &anthropic.BetaClaudeTagBundleDomainBlockParam{},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(domain.Action.Type)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.BetaClaudeTagBundleDomainBlock;
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.BetaClaudeTagBundleDomainMatchUpdate;
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.DomainUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var match = BetaClaudeTagBundleDomainMatchUpdate.builder()
          .ports(Optional.empty())
          .methods(Optional.empty())
          .pathPatterns(Optional.empty())
          .build();
      var params = DomainUpdateParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .match(match)
          .action(BetaClaudeTagBundleDomainBlock.builder().build())
          .build();
      var domain = client.beta().organization().claudeTag().bundles().domains()
          .update("apr_01Tk7mWb4XcQ9dF2yLs8Vn3e", params);

      IO.println(domain.action().type());
  }
  ```

  ```php PHP
  $client = new Client();

  $domain = $client->beta->organization->claudeTag->bundles->domains->update(
      domainID: 'apr_01Tk7mWb4XcQ9dF2yLs8Vn3e',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      match: ['ports' => null, 'methods' => null, 'pathPatterns' => null],
      action: ['type' => 'block'],
  );

  echo "{$domain->action->type}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  domain_id = "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e"
  domain = client.beta.organization.claude_tag.bundles.domains.update(
    domain_id,
    bundle_id: bundle_id,
    match: { ports: nil, http_methods: nil, path_patterns: nil },
    action: { type: :block }
  )

  puts domain.action.type
  ```

  ```rust Rust
  use anthropic::{
      Client, Nullable,
      types::beta::organization::claude_tag::bundles::domains::{
          BetaClaudeTagBundleDomainAction, BetaClaudeTagBundleDomainMatchUpdate, DomainUpdateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      // cargo add anthropic --features admin
      let client = Client::from_env()?;

      let every_request = BetaClaudeTagBundleDomainMatchUpdate::new()
          .ports(Nullable::Null)
          .methods(Nullable::Null)
          .path_patterns(Nullable::Null);
      let params = DomainUpdateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .domain_id("apr_01Tk7mWb4XcQ9dF2yLs8Vn3e")
          .request_match(every_request)
          .action(BetaClaudeTagBundleDomainAction::block())
          .build();
      let domain = client
          .beta()
          .organization()
          .claude_tag()
          .bundles()
          .domains()
          .update(params)
          .await?;

      println!("{}", domain.action.kind());
      Ok(())
  }
  ```
</CodeGroup>

## Read-only entries

The API can read a domain entry whose `read_only` (java, php: `readOnly`; csharp, go: `ReadOnly`) is `true`, but an update or delete returns `400` with [`domain_read_only`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#domain-read-only). An entry is read-only if it has a setting that this API can’t set, such as these:

* A condition, which appears in `match.condition` (csharp, go: `Match.Condition`; rust: `request_match.condition`)
* Its own priority, which changes its place in the [order of precedence](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#order)
* An approval requirement

An entry that requires approval appears as a block entry and refuses requests like one. No field tells it apart from other read-only block entries.

`read_only` (java, php: `readOnly`; csharp, go: `ReadOnly`) is unrelated to [Claude Tag read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode) and to the **Read-only** label in claude.ai. That label describes an entry’s allowed methods.

## Domain limits

You can add domain entries until a Bundle holds 500, including any that people added. A request to add another returns `400` with `domain_limit_exceeded`.

A request outside either of these limits returns `400` with no error code:

| Field | Limit |
| ----- | ----- |
| Each list in `match` | 1–100 items |
| Each path pattern | 1–1,024 bytes |
