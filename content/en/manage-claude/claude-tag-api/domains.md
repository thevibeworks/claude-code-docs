---
title: Manage a Claude Tag Bundle's domains
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domains
description: Allow or block Claude's requests to a host, and read, update, or delete a Bundle's domain entries.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

A domain entry allows or blocks Claude’s network requests to the hosts that it names. Add entries to a [Claude Tag Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles) to control which services Claude can reach.

## When to use domain entries

Use domain entries when you:

* Want Claude to call a service that needs no credential, such as a status API
* Need to stop Claude’s requests to a host
* Must audit which hosts a Bundle allows or blocks

If the service needs a key or password, [add a credential](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credentials#add) instead. Requests that a credential matches need no domain entry.

## How domain entries work

Suppose Claude runs `curl` in your support channel to check `status.example.com`. The request goes through [Agent Proxy](https://claude.com/docs/claude-tag/concepts/glossary#agent-proxy), Claude Tag’s network layer. An allow entry that matches the request lets it through, and a block entry refuses it.

If several entries or credentials match, the [order of precedence](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#order) puts a channel’s Bundles ahead of its workspace’s. At the same level, a block entry wins.

If nothing matches, Agent Proxy follows the network access setting of the [channel’s environment](https://claude.com/docs/claude-tag/concepts/glossary#environment), the sandbox that Claude works in. But if an entry names `status.example.com` and allows only some methods (the default) or paths, Agent Proxy refuses unmatched requests to that host.

## Before you begin

In addition to the [Claude Tag API prerequisites](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites), you need the following:

* **Scopes:** The Enterprise Admin API key in `ANTHROPIC_API_KEY` needs `read:claude_tag` to read and `write:claude_tag` to make changes.
* **A Bundle ID:** [Find a Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#list-bundles) to get its `capp_` ID.
* **An attachment:** [Attach the Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles#attach) to each channel or workspace where its entries should apply.

## Allow a host

Add an allow entry to let Claude reach a host. By default, it allows only `GET`, `HEAD`, and `OPTIONS` requests on port 443.

<Warning>
  If the environment already allows the host, an [allow entry can take access away](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#allow-side-effects), such as by breaking client certificates or refusing `POST` requests. To keep a method or port working, list it in the [match fields](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#match).
</Warning>

Send the hosts with the `allow` action:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/domains" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{
      "match": {"hosts": ["status.example.com"]},
      "action": {"type": "allow"}
    }'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:domains create \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --match '{hosts: [status.example.com]}' \
    --action '{type: allow}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  domain = client.beta.organization.claude_tag.bundles.domains.create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      match={"hosts": ["status.example.com"]},
      action={"type": "allow"},
  )

  print(domain.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const domain = await client.beta.organization.claudeTag.bundles.domains.create(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    {
      match: { hosts: ["status.example.com"] },
      action: { type: "allow" }
    }
  );

  console.log(domain.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Domains;

  AnthropicClient client = new();

  var domain = await client.Beta.Organization.ClaudeTag.Bundles.Domains.Create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new()
      {
          Match = new() { Hosts = ["status.example.com"] },
          Action = new BetaClaudeTagBundleDomainAllow(),
      }
  );

  Console.WriteLine(domain.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  domain, err := client.Beta.Organization.ClaudeTag.Bundles.Domains.New(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleDomainNewParams{
  		Match: anthropic.BetaClaudeTagBundleDomainMatchParam{
  			Hosts: []string{"status.example.com"},
  		},
  		Action: anthropic.BetaClaudeTagBundleDomainActionUnionParam{
  			OfAllow: &anthropic.BetaClaudeTagBundleDomainAllowParam{},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(domain.ID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.BetaClaudeTagBundleDomainAllow;
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.BetaClaudeTagBundleDomainMatchParam;
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.DomainCreateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var match = BetaClaudeTagBundleDomainMatchParam.builder()
          .addHost("status.example.com")
          .build();
      var params = DomainCreateParams.builder()
          .match(match)
          .action(BetaClaudeTagBundleDomainAllow.builder().build())
          .build();
      var domain = client.beta().organization().claudeTag().bundles().domains()
          .create("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      IO.println(domain.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $domain = $client->beta->organization->claudeTag->bundles->domains->create(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      match: ['hosts' => ['status.example.com']],
      action: ['type' => 'allow'],
  );

  echo "{$domain->id}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  domain = client.beta.organization.claude_tag.bundles.domains.create(
    bundle_id,
    match: { hosts: ["status.example.com"] },
    action: { type: :allow }
  )

  puts domain.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::domains::{
          BetaClaudeTagBundleDomainAction, BetaClaudeTagBundleDomainMatchParam, DomainCreateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      // cargo add anthropic --features admin
      let client = Client::from_env()?;

      let params = DomainCreateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .request_match(BetaClaudeTagBundleDomainMatchParam::new([
              "status.example.com",
          ]))
          .action(BetaClaudeTagBundleDomainAction::allow())
          .build();
      let domain = client
          .beta()
          .organization()
          .claude_tag()
          .bundles()
          .domains()
          .create(params)
          .await?;

      println!("{}", domain.id);
      Ok(())
  }
  ```
</CodeGroup>

The response is the entry with its ID and the defaults filled in:

```json Response
{
  "type": "bundle_domain",
  "id": "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "match": {
    "hosts": ["status.example.com"],
    "ports": [443],
    "methods": ["GET", "HEAD", "OPTIONS"],
    "path_patterns": null,
    "condition": null
  },
  "action": { "type": "allow" },
  "read_only": false,
  "created_at": "2026-12-16T10:12:45Z",
  "updated_at": "2026-12-16T10:12:45Z"
}
```

To match subdomains, use a [wildcard host](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#hosts). To match only some paths, add [path patterns](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#path-patterns).

If your request fails, see [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#domain-errors).

## Block a host

Add a block entry to refuse requests to a host that Claude could otherwise reach. By default, it matches every port, method, and path.

<Warning>
  A block entry doesn’t stop every way of reaching a host, such as opening a page with Claude’s fetch tool. Before you rely on one, check the [requests that domain entries don’t cover](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#not-covered).
</Warning>

Send the hosts with the `block` action:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/domains" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{
      "match": {"hosts": ["uploads.example.com"]},
      "action": {"type": "block"}
    }'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:domains create \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --match '{hosts: [uploads.example.com]}' \
    --action '{type: block}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  domain = client.beta.organization.claude_tag.bundles.domains.create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      match={"hosts": ["uploads.example.com"]},
      action={"type": "block"},
  )

  print(domain.id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const domain = await client.beta.organization.claudeTag.bundles.domains.create(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    {
      match: { hosts: ["uploads.example.com"] },
      action: { type: "block" }
    }
  );

  console.log(domain.id);
  ```

  ```csharp C#
  using Anthropic.Models.Beta.Organization.ClaudeTag.Bundles.Domains;

  AnthropicClient client = new();

  var domain = await client.Beta.Organization.ClaudeTag.Bundles.Domains.Create(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new()
      {
          Match = new() { Hosts = ["uploads.example.com"] },
          Action = new BetaClaudeTagBundleDomainBlock(),
      }
  );

  Console.WriteLine(domain.ID);
  ```

  ```go Go
  client := anthropic.NewClient()

  domain, err := client.Beta.Organization.ClaudeTag.Bundles.Domains.New(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleDomainNewParams{
  		Match: anthropic.BetaClaudeTagBundleDomainMatchParam{
  			Hosts: []string{"uploads.example.com"},
  		},
  		Action: anthropic.BetaClaudeTagBundleDomainActionUnionParam{
  			OfBlock: &anthropic.BetaClaudeTagBundleDomainBlockParam{},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(domain.ID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.BetaClaudeTagBundleDomainBlock;
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.BetaClaudeTagBundleDomainMatchParam;
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.DomainCreateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var match = BetaClaudeTagBundleDomainMatchParam.builder()
          .addHost("uploads.example.com")
          .build();
      var params = DomainCreateParams.builder()
          .match(match)
          .action(BetaClaudeTagBundleDomainBlock.builder().build())
          .build();
      var domain = client.beta().organization().claudeTag().bundles().domains()
          .create("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      IO.println(domain.id());
  }
  ```

  ```php PHP
  $client = new Client();

  $domain = $client->beta->organization->claudeTag->bundles->domains->create(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      match: ['hosts' => ['uploads.example.com']],
      action: ['type' => 'block'],
  );

  echo "{$domain->id}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  domain = client.beta.organization.claude_tag.bundles.domains.create(
    bundle_id,
    match: { hosts: ["uploads.example.com"] },
    action: { type: :block }
  )

  puts domain.id
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::domains::{
          BetaClaudeTagBundleDomainAction, BetaClaudeTagBundleDomainMatchParam, DomainCreateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let params = DomainCreateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .request_match(BetaClaudeTagBundleDomainMatchParam::new([
              "uploads.example.com",
          ]))
          .action(BetaClaudeTagBundleDomainAction::block())
          .build();
      let domain = client
          .beta()
          .organization()
          .claude_tag()
          .bundles()
          .domains()
          .create(params)
          .await?;

      println!("{}", domain.id);
      Ok(())
  }
  ```
</CodeGroup>

A channel’s Bundle can allow a host that its workspace’s Bundle blocks, so check every Bundle to [keep a host blocked everywhere](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#blocked-everywhere).

[Blocking only part of a host](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#block-side-effects) is less dependable and can break some tools.

## Read a Bundle’s domain entries

List the entries to audit them or find an ID:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/domains" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:domains list \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq
  ```

  ```python Python
  client = anthropic.Anthropic()

  domains = client.beta.organization.claude_tag.bundles.domains.list(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  )

  # Automatically fetches more pages as needed.
  for domain in domains:
      print(domain.id, domain.match.hosts)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const domains = await client.beta.organization.claudeTag.bundles.domains.list(
    "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  for await (const domain of domains) {
    console.log(domain.id, domain.match.hosts);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Beta.Organization.ClaudeTag.Bundles.Domains.List(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  await foreach (var domain in page.Paginate())
  {
      Console.WriteLine($"{domain.ID} {string.Join(", ", domain.Match.Hosts)}");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  domains := client.Beta.Organization.ClaudeTag.Bundles.Domains.ListAutoPaging(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleDomainListParams{},
  )

  for domains.Next() {
  	domain := domains.Current()
  	fmt.Println(domain.ID, domain.Match.Hosts)
  }
  if err := domains.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var domains = client.beta().organization().claudeTag().bundles().domains()
      .list("capp_011CZkZjLP1cWxj5EtMmdgbq");

  for (var domain : domains.autoPager()) {
      IO.println(domain.id() + " " + domain.match().hosts());
  }
  ```

  ```php PHP
  $client = new Client();

  $domains = $client->beta->organization->claudeTag->bundles->domains->list(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  // Automatically fetches more pages as needed.
  foreach ($domains->pagingEachItem() as $domain) {
      echo "{$domain->id} " . json_encode($domain->match->hosts) . "\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  page = client.beta.organization.claude_tag.bundles.domains.list(bundle_id)

  page.auto_paging_each do |domain|
    puts "#{domain.id} #{domain.match.hosts}"
  end
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = DomainListParams::new("capp_011CZkZjLP1cWxj5EtMmdgbq");
  let mut domains = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .domains()
      .list(params)
      .auto_pager();

  // Automatically fetches more pages as needed.
  while let Some(domain) = domains.try_next().await? {
      println!("{} {}", domain.id, domain.request_match.hosts.join(", "));
  }
  ```
</CodeGroup>

The response is a [paginated list](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#pagination), newest first. It includes entries added in claude.ai. Some can be [read-only entries](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#read-only), which the API can’t update or delete.

The list leaves out hosts that credentials allow, so also [read the Bundle’s credentials](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/credentials#read).

To read one entry, send its ID:

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/domains/apr_01Tk7mWb4XcQ9dF2yLs8Vn3e" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:domains retrieve \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --domain-id apr_01Tk7mWb4XcQ9dF2yLs8Vn3e
  ```

  ```python Python
  client = anthropic.Anthropic()

  domain = client.beta.organization.claude_tag.bundles.domains.retrieve(
      "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
  )

  print(domain.match.hosts)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const domain = await client.beta.organization.claudeTag.bundles.domains.retrieve(
    "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
    { bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  console.log(domain.match.hosts);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var domain = await client.Beta.Organization.ClaudeTag.Bundles.Domains.Retrieve(
      "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
      new() { BundleID = "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  Console.WriteLine(string.Join(", ", domain.Match.Hosts));
  ```

  ```go Go
  client := anthropic.NewClient()

  domain, err := client.Beta.Organization.ClaudeTag.Bundles.Domains.Get(
  	context.Background(),
  	"apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
  	anthropic.BetaOrganizationClaudeTagBundleDomainGetParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(domain.Match.Hosts)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.DomainRetrieveParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = DomainRetrieveParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .build();
      var domain = client.beta().organization().claudeTag().bundles().domains()
          .retrieve("apr_01Tk7mWb4XcQ9dF2yLs8Vn3e", params);

      IO.println(domain.match().hosts());
  }
  ```

  ```php PHP
  $client = new Client();

  $domain = $client->beta->organization->claudeTag->bundles->domains->retrieve(
      domainID: 'apr_01Tk7mWb4XcQ9dF2yLs8Vn3e',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  echo json_encode($domain->match->hosts) . "\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  domain_id = "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e"
  domain = client.beta.organization.claude_tag.bundles.domains.retrieve(
    domain_id,
    bundle_id: bundle_id
  )

  puts domain.match.hosts
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = DomainRetrieveParams::builder()
      .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .domain_id("apr_01Tk7mWb4XcQ9dF2yLs8Vn3e")
      .build();
  let domain = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .domains()
      .retrieve(params)
      .await?;

  println!("{}", domain.request_match.hosts.join(", "));
  ```
</CodeGroup>

## Update a domain entry

Update an entry to change which requests it matches. Fields that you leave out keep their values, and each list that you send replaces the stored list. This request keeps the hosts and adds `POST` to the methods:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/domains/apr_01Tk7mWb4XcQ9dF2yLs8Vn3e" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{"match": {"methods": ["GET", "HEAD", "OPTIONS", "POST"]}}'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:domains update \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --domain-id apr_01Tk7mWb4XcQ9dF2yLs8Vn3e \
    --match '{methods: [GET, HEAD, OPTIONS, POST]}'
  ```

  ```python Python
  client = anthropic.Anthropic()

  domain = client.beta.organization.claude_tag.bundles.domains.update(
      "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
      match={"methods": ["GET", "HEAD", "OPTIONS", "POST"]},
  )

  print(domain.match.methods)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const domain = await client.beta.organization.claudeTag.bundles.domains.update(
    "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
    {
      bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
      match: { methods: ["GET", "HEAD", "OPTIONS", "POST"] }
    }
  );

  console.log(domain.match.methods);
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
              Methods =
              [
                  BetaClaudeTagBundleDomainMethod.Get,
                  BetaClaudeTagBundleDomainMethod.Head,
                  BetaClaudeTagBundleDomainMethod.Options,
                  BetaClaudeTagBundleDomainMethod.Post,
              ],
          },
      }
  );

  Console.WriteLine(string.Join(", ", domain.Match.Methods ?? []));
  ```

  ```go Go
  client := anthropic.NewClient()

  domain, err := client.Beta.Organization.ClaudeTag.Bundles.Domains.Update(
  	context.Background(),
  	"apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
  	anthropic.BetaOrganizationClaudeTagBundleDomainUpdateParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  		Match: anthropic.BetaClaudeTagBundleDomainMatchUpdateParam{
  			Methods: []anthropic.BetaClaudeTagBundleDomainMethod{
  				anthropic.BetaClaudeTagBundleDomainMethodGet,
  				anthropic.BetaClaudeTagBundleDomainMethodHead,
  				anthropic.BetaClaudeTagBundleDomainMethodOptions,
  				anthropic.BetaClaudeTagBundleDomainMethodPost,
  			},
  		},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(domain.Match.Methods)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.BetaClaudeTagBundleDomainMatchUpdate;
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.BetaClaudeTagBundleDomainMethod;
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.DomainUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var match = BetaClaudeTagBundleDomainMatchUpdate.builder()
          .methods(List.of(
              BetaClaudeTagBundleDomainMethod.GET,
              BetaClaudeTagBundleDomainMethod.HEAD,
              BetaClaudeTagBundleDomainMethod.OPTIONS,
              BetaClaudeTagBundleDomainMethod.POST))
          .build();
      var params = DomainUpdateParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .match(match)
          .build();
      var domain = client.beta().organization().claudeTag().bundles().domains()
          .update("apr_01Tk7mWb4XcQ9dF2yLs8Vn3e", params);

      IO.println(domain.match().methods().orElse(null));
  }
  ```

  ```php PHP
  $client = new Client();

  $domain = $client->beta->organization->claudeTag->bundles->domains->update(
      domainID: 'apr_01Tk7mWb4XcQ9dF2yLs8Vn3e',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      match: ['methods' => ['GET', 'HEAD', 'OPTIONS', 'POST']],
  );

  echo json_encode($domain->match->methods) . "\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  domain_id = "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e"
  domain = client.beta.organization.claude_tag.bundles.domains.update(
    domain_id,
    bundle_id: bundle_id,
    match: { http_methods: [:GET, :HEAD, :OPTIONS, :POST] }
  )

  puts domain.match.http_methods
  ```

  ```rust Rust
  use anthropic::{
      Client,
      types::beta::organization::claude_tag::bundles::domains::{
          BetaClaudeTagBundleDomainMatchUpdate, BetaClaudeTagBundleDomainMethod, DomainUpdateParams,
      },
  };

  #[tokio::main]
  async fn main() -> anthropic::Result<()> {
      let client = Client::from_env()?;

      let methods = [
          BetaClaudeTagBundleDomainMethod::Get,
          BetaClaudeTagBundleDomainMethod::Head,
          BetaClaudeTagBundleDomainMethod::Options,
          BetaClaudeTagBundleDomainMethod::Post,
      ];
      let params = DomainUpdateParams::builder()
          .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .domain_id("apr_01Tk7mWb4XcQ9dF2yLs8Vn3e")
          .request_match(BetaClaudeTagBundleDomainMatchUpdate::new().methods(methods))
          .build();
      let domain = client
          .beta()
          .organization()
          .claude_tag()
          .bundles()
          .domains()
          .update(params)
          .await?;

      for method in domain.request_match.methods.iter().flatten() {
          println!("{method}");
      }
      Ok(())
  }
  ```
</CodeGroup>

The entry keeps its ID. [Switching between allow and block](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#updates) requires more fields.

## Delete a domain entry

After you delete an entry, the remaining entries, credentials, and environment determine whether Claude can reach its hosts.

<Warning>
  Deleting either kind of entry can widen Claude’s access, because the environment might allow requests that the entry stopped.
</Warning>

Send the entry’s ID:

<CodeGroup>
  ```bash cURL
  curl -X DELETE "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/domains/apr_01Tk7mWb4XcQ9dF2yLs8Vn3e" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:domains delete \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --domain-id apr_01Tk7mWb4XcQ9dF2yLs8Vn3e
  ```

  ```python Python
  client = anthropic.Anthropic()

  deleted = client.beta.organization.claude_tag.bundles.domains.delete(
      "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
      bundle_id="capp_011CZkZjLP1cWxj5EtMmdgbq",
  )

  print(deleted.bundle_domain_id)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const deleted = await client.beta.organization.claudeTag.bundles.domains.delete(
    "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
    { bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  console.log(deleted.bundle_domain_id);
  ```

  ```csharp C#
  AnthropicClient client = new();

  var deleted = await client.Beta.Organization.ClaudeTag.Bundles.Domains.Delete(
      "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
      new() { BundleID = "capp_011CZkZjLP1cWxj5EtMmdgbq" }
  );

  Console.WriteLine(deleted.BundleDomainID);
  ```

  ```go Go
  client := anthropic.NewClient()

  deleted, err := client.Beta.Organization.ClaudeTag.Bundles.Domains.Delete(
  	context.Background(),
  	"apr_01Tk7mWb4XcQ9dF2yLs8Vn3e",
  	anthropic.BetaOrganizationClaudeTagBundleDomainDeleteParams{
  		BundleID: "capp_011CZkZjLP1cWxj5EtMmdgbq",
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  fmt.Println(deleted.BundleDomainID)
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.domains.DomainDeleteParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = DomainDeleteParams.builder()
          .bundleId("capp_011CZkZjLP1cWxj5EtMmdgbq")
          .build();
      var deleted = client.beta().organization().claudeTag().bundles().domains()
          .delete("apr_01Tk7mWb4XcQ9dF2yLs8Vn3e", params);

      IO.println(deleted.bundleDomainId());
  }
  ```

  ```php PHP
  $client = new Client();

  $deleted = $client->beta->organization->claudeTag->bundles->domains->delete(
      domainID: 'apr_01Tk7mWb4XcQ9dF2yLs8Vn3e',
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  echo "{$deleted->bundleDomainID}\n";
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  domain_id = "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e"
  deleted = client.beta.organization.claude_tag.bundles.domains.delete(
    domain_id,
    bundle_id: bundle_id
  )

  puts deleted.bundle_domain_id
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = DomainDeleteParams::builder()
      .bundle_id("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .domain_id("apr_01Tk7mWb4XcQ9dF2yLs8Vn3e")
      .build();
  let deleted = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .domains()
      .delete(params)
      .await?;

  println!("{}", deleted.bundle_domain_id);
  ```
</CodeGroup>

The response confirms the deletion:

```json Response
{
  "type": "bundle_domain_deleted",
  "bundle_domain_id": "apr_01Tk7mWb4XcQ9dF2yLs8Vn3e"
}
```

## Considerations

Plan for the following:

* **The API can widen Claude’s network access:** An Enterprise Admin API key with the `write:claude_tag` scope can allow hosts and delete block entries that aren’t read-only, whoever added them. Limit who holds such a key.
* **A block entry can prevent new credentials:** If any of your Bundles blocks a host on port 443, adding a credential for that host returns [`credential_host_restricted`](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting#credential-host-restricted). Existing credentials follow the order of precedence.
* **Entries need Agent Proxy:** A [self-hosted environment](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules#self-hosted) might bypass it.
* **Changes affect work in progress:** They reach existing and new Slack threads within about a minute.
* **Some organizations can’t add or update entries:** [Organizations with restricted changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#restricted-organizations) include ones that store data outside the US.
* **Some Bundles change only in claude.ai:** [Bundles that the API can’t change](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundle-rules-and-limits#claude-ai-only) include the one that an [on-call setup](https://claude.com/docs/claude-tag/admins/setup-oncall) attaches.

## Reference

<CardGroup cols={2}>
  <Card title="Claude Tag domain fields and rules" icon="list" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/domain-rules">
    Look up endpoints, match fields, the order of precedence, and limits
  </Card>

  <Card title="Claude Tag Activity Feed events" icon="clock" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/activity-feed-events">
    Look up the events that a domain change records
  </Card>
</CardGroup>
