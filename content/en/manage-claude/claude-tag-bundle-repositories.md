---
title: Manage a Claude Tag Bundle's repositories
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories
description: Read and replace the GitHub repositories that a Claude Tag Access bundle lets Claude write to or only read.
---

[Claude Tag](https://claude.com/docs/claude-tag/overview) is Claude working as a teammate in Slack. A Bundle, which claude.ai calls an [Access bundle](https://claude.com/docs/claude-tag/admins/add-connections), is a named set of access that Claude can use there. A Bundle has two lists of GitHub repositories:

* **`repositories` (csharp, go: `Repositories`):** Claude can read and write to these.
* **`read_only_repositories` (java, php: `readOnlyRepositories`; csharp, go: `ReadOnlyRepositories`):** Claude can only read these.

The endpoints on this page are part of the [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api), which is in beta and available to Claude Enterprise organizations only. Its scopes, required headers, rate limits, and error format apply here too.

## Before you begin

To call these endpoints, you need the following:

* **A key:** Use an Enterprise Admin API key with `read:claude_tag` to read and `write:claude_tag` to replace. See [Claude Tag API prerequisites](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites). The samples read the key from `ANTHROPIC_API_KEY`.
* **A connected GitHub organization:** You add repositories from it. On github.com, it has Claude’s GitHub App installed and is connected in claude.ai. On a GitHub Enterprise host that is set up in claude.ai, every GitHub organization that has the host’s App installed is connected. A personal account or a suspended installation does not count.
* **A Bundle ID:** It starts with `capp_`. To find it, see [List Bundles](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#list-bundles).

## Read a Bundle’s repositories

`GET /v1/organizations/claude_tag/bundles/{bundle_id}/repositories` returns both lists in one response. There is no pagination.

<CodeGroup>
  ```bash cURL
  curl "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/repositories" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21"
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:repositories retrieve \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq
  ```

  ```python Python
  client = anthropic.Anthropic()

  result = client.beta.organization.claude_tag.bundles.repositories.retrieve(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  )

  for repository in result.repositories:
      print(repository)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const result = await client.beta.organization.claudeTag.bundles.repositories.retrieve(
    "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  for (const repository of result.repositories) {
    console.log(repository);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var result = await client.Beta.Organization.ClaudeTag.Bundles.Repositories.Retrieve(
      "capp_011CZkZjLP1cWxj5EtMmdgbq"
  );

  foreach (var repository in result.Repositories)
  {
      Console.WriteLine(repository);
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  result, err := client.Beta.Organization.ClaudeTag.Bundles.Repositories.Get(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleRepositoryGetParams{},
  )
  if err != nil {
  	log.Fatal(err)
  }

  for _, repository := range result.Repositories {
  	fmt.Println(repository)
  }
  ```

  ```java Java
  AnthropicClient client = AnthropicOkHttpClient.fromEnv();

  var result = client.beta().organization().claudeTag().bundles().repositories()
      .retrieve("capp_011CZkZjLP1cWxj5EtMmdgbq");

  result.repositories().forEach(IO::println);
  ```

  ```php PHP
  $client = new Client();

  $result = $client->beta->organization->claudeTag->bundles->repositories->retrieve(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
  );

  foreach ($result->repositories as $repository) {
      echo "{$repository}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  result = client.beta.organization.claude_tag.bundles.repositories.retrieve(bundle_id)

  puts result.repositories
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let result = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .repositories()
      .retrieve("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .await?;

  for repository in result.repositories {
      println!("{repository}");
  }
  ```
</CodeGroup>

```json Response
{
  "type": "bundle_repositories",
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "repositories": ["acme-labs/*", "acme/api"],
  "read_only_repositories": ["acme/docs"]
}
```

Each entry in `repositories` (csharp, go: `Repositories`) has one of the following forms:

| Entry | Grants access to |
| ----- | ----- |
| `owner/repo` | One repository on github.com. |
| `owner/*` | Every repository that the App reaches in the GitHub organization `owner`, including repositories that it reaches later. |
| `host/owner/repo` or `host/owner/*` | The same, on a GitHub Enterprise host. `host` is never `github.com`. |

Entries in `read_only_repositories` (java, php: `readOnlyRepositories`; csharp, go: `ReadOnlyRepositories`) always have the form `owner/repo`. A repository with write access is listed only in `repositories` (csharp, go: `Repositories`).

The App reaches the repositories that its installation on GitHub covers. Entries use the names that GitHub has at the time of the request, so an entry changes when a repository or GitHub organization is renamed. Each list is sorted by Unicode code point, ignoring case.

The lists are not a full audit of the Bundle’s GitHub access, and two empty lists do not mean that it grants none. They leave out the following:

* Access to a personal account’s repositories, which can be write access.
* Access through a GitHub Enterprise host that uses a port other than 443 or is set up twice, which can be write access.
* Access to a GitHub organization that is no longer connected or to a repository that the App no longer reaches. This access can work again, and be listed again, if the connection or the repository comes back.

## Replace a Bundle’s repositories

`POST /v1/organizations/claude_tag/bundles/{bundle_id}/repositories` replaces each list that you send and returns both.

<Warning>
  The request removes every repository that you leave out of a list you send, including one that a person added in claude.ai after you read the list.
</Warning>

The request can leave Claude some access to a repository that you remove, and a stored name can grant a different repository. See [Access that a removal leaves](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#access-that-a-removal-leaves) and [Send a list that you store](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#send-a-list-that-you-store).

To add one repository, read the current list and send it back with the new entry. This request adds `acme/web` to the list in the previous response:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/repositories" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{
      "repositories": ["acme-labs/*", "acme/api", "acme/web"]
    }'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:repositories update \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --repository 'acme-labs/*' \
    --repository 'acme/api' \
    --repository 'acme/web'
  ```

  ```python Python
  client = anthropic.Anthropic()

  result = client.beta.organization.claude_tag.bundles.repositories.update(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      repositories=["acme-labs/*", "acme/api", "acme/web"],
  )

  for repository in result.repositories:
      print(repository)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const result = await client.beta.organization.claudeTag.bundles.repositories.update(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    { repositories: ["acme-labs/*", "acme/api", "acme/web"] }
  );

  for (const repository of result.repositories) {
    console.log(repository);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var result = await client.Beta.Organization.ClaudeTag.Bundles.Repositories.Update(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new() { Repositories = ["acme-labs/*", "acme/api", "acme/web"] }
  );

  foreach (var repository in result.Repositories)
  {
      Console.WriteLine(repository);
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  result, err := client.Beta.Organization.ClaudeTag.Bundles.Repositories.Update(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleRepositoryUpdateParams{
  		// To clear the list, use []string{}. A nil slice is left out, which changes nothing.
  		Repositories: []string{"acme-labs/*", "acme/api", "acme/web"},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  for _, repository := range result.Repositories {
  	fmt.Println(repository)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.repositories.RepositoryUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = RepositoryUpdateParams.builder()
          .repositories(List.of("acme-labs/*", "acme/api", "acme/web"))
          .build();
      var result = client.beta().organization().claudeTag().bundles().repositories()
          .update("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      result.repositories().forEach(IO::println);
  }
  ```

  ```php PHP
  $client = new Client();

  $result = $client->beta->organization->claudeTag->bundles->repositories->update(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      repositories: ['acme-labs/*', 'acme/api', 'acme/web'],
  );

  foreach ($result->repositories as $repository) {
      echo "{$repository}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  result = client.beta.organization.claude_tag.bundles.repositories.update(
    bundle_id,
    repositories: ["acme-labs/*", "acme/api", "acme/web"]
  )

  puts result.repositories
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = RepositoryUpdateParams::new("capp_011CZkZjLP1cWxj5EtMmdgbq").repositories([
      "acme-labs/*",
      "acme/api",
      "acme/web",
  ]);
  let result = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .repositories()
      .update(params)
      .await?;

  for repository in result.repositories {
      println!("{repository}");
  }
  ```
</CodeGroup>

```json Response
{
  "type": "bundle_repositories",
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "repositories": ["acme-labs/*", "acme/api", "acme/web"],
  "read_only_repositories": ["acme/docs"]
}
```

The body takes `repositories` (csharp, go: `Repositories`), `read_only_repositories` (java, php: `readOnlyRepositories`; csharp, go: `ReadOnlyRepositories`), or both. What you send in each field determines the result:

| Value | Result |
| ----- | ----- |
| A list of entries | Replaces the list. Order and letter case are ignored, and an entry sent twice counts once. |
| An empty list or a `null` in the request body | Clears the list. |
| Left out | Leaves the list unchanged. |

To clear `repositories` (csharp, go: `Repositories`), send `[]` (go: `[]string{}`; java: `List.of()`; cli: `--repository '[]'`). To clear `read_only_repositories` (java, php: `readOnlyRepositories`; csharp, go: `ReadOnlyRepositories`), send `[]` (go: `[]string{}`; java: `List.of()`; cli: `--read-only-repository '[]'`).

An **added** entry is one that a read does not return now in the same list. Narrowing `acme/*` to `acme/api` adds an entry, and so does sending a name that a read no longer returns. These rules apply:

* Each added entry must be either `owner/*` for a connected GitHub organization or a repository that the App reaches in one.
* `repositories` (csharp, go: `Repositories`) cannot hold both `owner/*` and a repository of that same owner.
* `read_only_repositories` (java, php: `readOnlyRepositories`; csharp, go: `ReadOnlyRepositories`) takes only repositories on github.com, named one by one. It cannot name one that `repositories` (csharp, go: `Repositories`) in the same request covers.
* If any entry is refused, nothing is stored.

The change also reaches Claude’s sessions that are already running, but not at once. A session keeps what it has already copied from a repository that you removed.

Some changes are refused:

* **In some Claude organizations:** They cannot add repositories or cannot change the lists. See [Organizations with restricted changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#organizations-with-restricted-changes).
* **For some Bundles:** They can be changed only in claude.ai. See `bundle_on_call` and `bundle_attachment_not_supported` in [Error responses](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#error-responses).

### Access that a removal leaves

Removing entries does not always remove all access:

* The access that the lists leave out (see [Read a Bundle’s repositories](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#read-a-bundles-repositories)) stays in the Bundle, even when you clear both lists. Change it in claude.ai. The one exception is that adding `owner/*` drops the Bundle’s grants to repositories that the App no longer reaches in that GitHub organization.
* A repository that a person gave both write and read-only access in claude.ai keeps read-only access if you remove it from `repositories` (csharp, go: `Repositories`) alone. A read then lists it in `read_only_repositories` (java, php: `readOnlyRepositories`; csharp, go: `ReadOnlyRepositories`). To remove that access too, [send both lists](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#change-between-write-and-read-only-access) without it.
* When a session can use several Bundles, it can write to a repository if any of them grants write access. This holds even if another Bundle grants only read-only access to it. One of them can be a [channel’s own Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#bundles), which this API does not list.

### Change between write and read-only access

To move a repository from one list to the other, send both lists in one request. After the previous request, this one makes `acme/api` read-only:

<CodeGroup>
  ```bash cURL
  curl -X POST "https://api.anthropic.com/v1/organizations/claude_tag/bundles/capp_011CZkZjLP1cWxj5EtMmdgbq/repositories" \
    -H "content-type: application/json" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: experimental-claude-tag-2026-10-21" \
    -d '{
      "repositories": ["acme-labs/*", "acme/web"],
      "read_only_repositories": ["acme/api", "acme/docs"]
    }'
  ```

  ```bash CLI
  ant beta:organization:claude-tag:bundles:repositories update \
    --bundle-id capp_011CZkZjLP1cWxj5EtMmdgbq \
    --repository 'acme-labs/*' \
    --repository 'acme/web' \
    --read-only-repository 'acme/api' \
    --read-only-repository 'acme/docs'
  ```

  ```python Python
  client = anthropic.Anthropic()

  result = client.beta.organization.claude_tag.bundles.repositories.update(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      repositories=["acme-labs/*", "acme/web"],
      read_only_repositories=["acme/api", "acme/docs"],
  )

  for repository in result.read_only_repositories:
      print(repository)
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const result = await client.beta.organization.claudeTag.bundles.repositories.update(
    "capp_011CZkZjLP1cWxj5EtMmdgbq",
    {
      repositories: ["acme-labs/*", "acme/web"],
      read_only_repositories: ["acme/api", "acme/docs"]
    }
  );

  for (const repository of result.read_only_repositories) {
    console.log(repository);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var result = await client.Beta.Organization.ClaudeTag.Bundles.Repositories.Update(
      "capp_011CZkZjLP1cWxj5EtMmdgbq",
      new()
      {
          Repositories = ["acme-labs/*", "acme/web"],
          ReadOnlyRepositories = ["acme/api", "acme/docs"],
      }
  );

  foreach (var repository in result.ReadOnlyRepositories)
  {
      Console.WriteLine(repository);
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  result, err := client.Beta.Organization.ClaudeTag.Bundles.Repositories.Update(
  	context.Background(),
  	"capp_011CZkZjLP1cWxj5EtMmdgbq",
  	anthropic.BetaOrganizationClaudeTagBundleRepositoryUpdateParams{
  		Repositories:         []string{"acme-labs/*", "acme/web"},
  		ReadOnlyRepositories: []string{"acme/api", "acme/docs"},
  	},
  )
  if err != nil {
  	log.Fatal(err)
  }

  for _, repository := range result.ReadOnlyRepositories {
  	fmt.Println(repository)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.organization.claudetag.bundles.repositories.RepositoryUpdateParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = RepositoryUpdateParams.builder()
          .repositories(List.of("acme-labs/*", "acme/web"))
          .readOnlyRepositories(List.of("acme/api", "acme/docs"))
          .build();
      var result = client.beta().organization().claudeTag().bundles().repositories()
          .update("capp_011CZkZjLP1cWxj5EtMmdgbq", params);

      result.readOnlyRepositories().forEach(IO::println);
  }
  ```

  ```php PHP
  $client = new Client();

  $result = $client->beta->organization->claudeTag->bundles->repositories->update(
      bundleID: 'capp_011CZkZjLP1cWxj5EtMmdgbq',
      repositories: ['acme-labs/*', 'acme/web'],
      readOnlyRepositories: ['acme/api', 'acme/docs'],
  );

  foreach ($result->readOnlyRepositories as $repository) {
      echo "{$repository}\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  bundle_id = "capp_011CZkZjLP1cWxj5EtMmdgbq"
  result = client.beta.organization.claude_tag.bundles.repositories.update(
    bundle_id,
    repositories: ["acme-labs/*", "acme/web"],
    read_only_repositories: ["acme/api", "acme/docs"]
  )

  puts result.read_only_repositories
  ```

  ```rust Rust
  let client = Client::from_env()?;

  let params = RepositoryUpdateParams::new("capp_011CZkZjLP1cWxj5EtMmdgbq")
      .repositories(["acme-labs/*", "acme/web"])
      .read_only_repositories(["acme/api", "acme/docs"]);
  let result = client
      .beta()
      .organization()
      .claude_tag()
      .bundles()
      .repositories()
      .update(params)
      .await?;

  for repository in result.read_only_repositories {
      println!("{repository}");
  }
  ```
</CodeGroup>

```json Response
{
  "type": "bundle_repositories",
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "repositories": ["acme-labs/*", "acme/web"],
  "read_only_repositories": ["acme/api", "acme/docs"]
}
```

If an `owner/*` entry covers the repository, replace that entry with the repositories that should keep write access. Write access then no longer extends to repositories that the App reaches later. Another Bundle can also still grant write access (see [Access that a removal leaves](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#access-that-a-removal-leaves)).

### Send a list that you store

Access follows the names you send. A name that moved to another repository can grant that repository instead, so compare a stored list with a fresh read before you send it. See [If a repository is renamed on GitHub](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#if-a-repository-is-renamed-on-github).

A person can also change a Bundle’s repositories in claude.ai, which [read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#read-only-mode) does not prevent. The later change wins.

## Limits

These limits apply only to a request that adds an entry. A request over a limit returns `400` with `error_code: "repository_limit_exceeded"`.

| Limit | Maximum |
| ----- | ----- |
| Distinct entries in each list that gains an entry | 1,000 |
| GitHub organizations and personal accounts in which the Bundle holds access | 32 |
| Repositories with write access, named one by one in a single GitHub organization or personal account | 5,000 |
| Repositories with read-only access in a single GitHub organization or personal account | 5,000 |

An `owner/*` entry counts as one entry. The other limits also count access that a read leaves out.

A Bundle that was filled in claude.ai can hold more than 1,000 entries in a list. You can read that list, send it back, and remove entries from it. To add an entry, bring the list down to 1,000 in the same request.

## Organizations with restricted changes

If more than one row describes your Claude organization, the first one determines the response.

| Your organization | A request that adds | A request that only removes |
| ----- | ----- | ----- |
| Has a restricted compliance configuration, such as zero data retention | `403` `compliance_configuration_restricted` | The same `403`, as for every `POST` |
| Uses a [customer-managed encryption key](https://platform.claude.com/docs/en/manage-claude/cmek) (CMEK) | `403` `compliance_configuration_restricted`, `400` `cmek_operation_unsupported`, or `400` `cmek_not_ruled_out` | Can return `403` |
| Is approved for CMEK or has a setup in which Anthropic cannot rule out such a key | `400` `cmek_not_ruled_out` | Allowed |
| Stores its data outside the US | `503` on every try | Allowed |
| Is not enabled to run Claude’s sessions in the cloud | Can return `403` `remote_sessions_not_enabled` | Allowed |

A request that both adds and removes is refused whole. These checks do not apply to reads, but an organization that uses CMEK can get a `403` with no `error_code` on any request. To find out what your organization can change, ask your Anthropic account team.

## Troubleshooting

The Claude Tag API’s [Error responses](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#error-responses) apply. A replace request can also return `400` with one of these values in `error.details.error_code`:

| `error_code` | Meaning | What to do |
| ----- | ----- | ----- |
| `repository_not_available` | An added entry names nothing that the App reaches in a connected GitHub organization. | Check each entry in `error.details.repositories` against the connection in claude.ai and the App’s installation. |
| `repository_read_only` | You sent only `repositories` (csharp, go: `Repositories`), and an added entry covers a repository that this Bundle grants read-only access to. | To give write access, [send both lists](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#change-between-write-and-read-only-access). Otherwise, drop the entries in `error.details.repositories`. |
| `repository_writable` | You sent only `read_only_repositories` (java, php: `readOnlyRepositories`; csharp, go: `ReadOnlyRepositories`), and an added entry names a repository that this Bundle grants write access to. | To make it read-only, [send both lists](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#change-between-write-and-read-only-access). Otherwise, drop the entries in `error.details.repositories`. |
| `repository_renamed` | An added entry is a former name. | See [If a repository is renamed on GitHub](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#if-a-repository-is-renamed-on-github). |
| `repository_limit_exceeded` | The request is over a limit. | See [Repository limits](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#limits). |

These responses carry no `error_code`:

| Status | Meaning | What to do |
| ----- | ----- | ----- |
| 400 | The request is malformed, such as an entry in none of the accepted forms. | Correct what the message names. |
| 409 | Another change overlapped your request while it ran, and nothing was stored. A change made between your read and your replace request does not cause it. | Read the list again and resend the change if it is still needed. |
| 503 | GitHub failed or refused Claude’s requests, or Anthropic could not complete a check. A replace request might have been stored in part or whole. | Read the list again, then retry with exponential backoff. |

A `503` that does not clear has a lasting cause. If the request adds an entry, your organization might [store data outside the US](https://platform.claude.com/docs/en/manage-claude/claude-tag-bundle-repositories#organizations-with-restricted-changes). On any request, a GitHub organization in the Bundle might block the App, such as with an IP allow list. Stop retrying. If neither cause applies, contact support.

## Technical details and special cases

### What the Activity Feed records

A change records a `ccr_agent_proxy_profile_updated` event on the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#activity-feed-events). A request that returns `503` can record one too. The event holds the Bundle’s `id` in `profile_id` and lists `github_installation_permissions` in `updated_fields`.

`github_access_changes` has one item for each GitHub organization whose access changed. Each item has the following fields:

* **Write access:** Repositories that gained or lost it are listed by name in `repos_added` and `repos_removed`, and by GitHub ID in `repo_ids_added` and `repo_ids_removed`. Rely on the IDs, because a name can be out of date. `repos_truncated` is `true` when a long list was cut.
* **Read-only access:** Repositories that became read-only or stopped being read-only are listed by GitHub ID in `read_only_repo_ids_added` and `read_only_repo_ids_removed`. `read_only_repo_ids_truncated` is `true` when a long list was cut.

There are three exceptions:

* When the change adds or removes `owner/*`, the item lists no repositories that gained or lost write access. Read `access_mode` and `previous_access_mode`, where `all` stands for `owner/*`.
* Removed repositories are listed only by ID in some organizations. These organizations use or might use CMEK, store data outside the US, or could not be checked for CMEK.
* After a `503`, `github_access_changes` can be empty. Read the list to see what was stored.

### If a repository is renamed on GitHub

A request that adds a repository’s former name returns `400` with `error_code: "repository_renamed"`. `error.details.current_names` maps each such entry to its current name. Update your list and send it again. A repository that was transferred to another connected GitHub organization can return this error too. After a GitHub organization is renamed, its former `owner/*` entry returns `repository_not_available` instead.

The Bundle stores each repository’s name as of the last change to its list. For example, a Bundle holds `acme/api`, that repository is renamed `acme/api-v1`, and another repository takes the name `acme/api`:

| `repositories` sent | Result |
| ----- | ----- |
| `["acme/api"]` | `400` `repository_renamed`, with `current_names` set to `{"acme/api": "acme/api-v1"}` |
| `["acme/api-v1"]` | Nothing changes |
| `["acme/api", "acme/api-v1"]` | The Bundle grants both repositories |

To grant only the new `acme/api`, send both entries in one request and `["acme/api"]` in the next.

In the following cases, if a repository or GitHub organization that you could add has taken the old name, the request is not refused. It grants the one that took the name, and removes a renamed one that you left out:

* You also send the renamed repository’s current name, as in the last row of the table.
* The list that holds the repository changed after the rename, so the Bundle stores the new name.
* The repository was renamed twice with no change to the list in between, and you send the middle name. A request that changes nothing does not update the stored names. In some organizations, neither does a request that only removes entries. These organizations use or might use CMEK, store data outside the US, or could not be checked for CMEK.
* The repository was deleted or transferred.
* The entry is `owner/*`, and another connected GitHub organization took the name.
