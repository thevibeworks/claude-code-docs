---
title: Include chat and session tags in a report
url: https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/chat-and-session-tags
description: Report Claude Enterprise usage and cost by tag, such as a cost code, across projects, chats, and sessions.
featureMetadata:
  status: beta
  betaHeader: analytics-usage-cost-2026-08-24
---

Chat and session tags label work outside claude.ai projects, in chats and in Claude Code and Cowork sessions. A [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api) report can count that work along with your projects. These reports are in beta for eligible Claude Enterprise organizations.

## When to use chat and session tags

Use chat and session tags when you:

* Charge costs back to departments or clients, and some of their work isn’t in a project
* Want to find out who has usage that isn’t assigned to a department

To count only project tags, use a [report by project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags).

## How chat and session tags work

A project has the tag `cost_code` set to `CC-4410` and costs $200 USD. A chat outside it has the same tag and costs $50 USD. With chat and session tags, the total for `CC-4410` is $250 USD. A report by project tag shows $200 USD and lists the rest with no value.

Usage in a project counts toward the project’s value. Usage outside a project counts toward the value on its chat or session.

## Before you begin

You need the following:

* **Access, a tag key, and an Analytics API key:** Complete the [prerequisites for a report by project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags#before-you-begin). Tagged projects are optional.
* **A tag that members can add to chats and sessions:** On the [tags page](https://claude.ai/admin-settings/tags) in claude.ai, an owner sets the tag’s **Chats and sessions** setting to **Optional** or **Required**.

Members can then [tag a chat or session](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags) that isn’t in a project.

## Get a month’s cost by tag

Group by `tags.claude_apps[cost_code]` to get December’s cost for each `cost_code` value across projects, chats, and sessions. Put your own tag key in place of `cost_code` wherever it appears. Keep `claude_apps` as written. Set `ANTHROPIC_API_KEY` to your Analytics API key.

<CodeGroup>
  ```bash cURL
  curl -g "https://api.anthropic.com/v1/organizations/analytics/cost?\
  starting_at=2026-12-01T00:00:00Z&\
  ending_at=2027-01-01T00:00:00Z&\
  group_by[]=tags.claude_apps[cost_code]&\
  limit=1000" \
    -H "anthropic-version: 2026-10-21" \
    -H "anthropic-beta: analytics-usage-cost-2026-08-24" \
    -H "x-api-key: $ANTHROPIC_API_KEY"
  ```

  ```bash CLI
  ant beta:organization:analytics:cost list \
    --starting-at 2026-12-01T00:00:00Z \
    --ending-at 2027-01-01T00:00:00Z \
    --group-by 'tags.claude_apps[cost_code]' \
    --limit 1000
  ```

  ```python Python
  client = anthropic.Anthropic()

  rows = client.beta.organization.analytics.cost.list(
      starting_at="2026-12-01T00:00:00Z",
      ending_at="2027-01-01T00:00:00Z",
      group_by=["tags.claude_apps[cost_code]"],
      limit=1000,
  )

  for row in rows:
      tags = row.group.tags or {}
      cost_code = tags.get("claude_apps", {}).get("cost_code")
      print(f"{cost_code}: {row.cost.amount} cents")
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const rows = await client.beta.organization.analytics.cost.list({
    starting_at: "2026-12-01T00:00:00Z",
    ending_at: "2027-01-01T00:00:00Z",
    group_by: ["tags.claude_apps[cost_code]"],
    limit: 1000
  });

  for await (const row of rows) {
    const costCode = row.group.tags?.claude_apps?.cost_code;
    console.log(`${costCode}: ${row.cost.amount} cents`);
  }
  ```

  ```csharp C#
  AnthropicClient client = new();

  var page = await client.Beta.Organization.Analytics.Cost.List(
      new()
      {
          StartingAt = DateTimeOffset.Parse("2026-12-01T00:00:00Z"),
          EndingAt = DateTimeOffset.Parse("2027-01-01T00:00:00Z"),
          GroupBy = ["tags.claude_apps[cost_code]"],
          Limit = 1000,
      }
  );

  await foreach (var row in page.Paginate())
  {
      var costCode = row.Group.Tags?.GetValueOrDefault("claude_apps")?.GetValueOrDefault("cost_code");
      // The row with no tag value prints a blank cost code
      Console.WriteLine($"{costCode}: {row.Cost.Amount} cents");
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  rows := client.Beta.Organization.Analytics.Cost.ListAutoPaging(
  	context.Background(),
  	anthropic.BetaOrganizationAnalyticsCostListParams{
  		StartingAt: time.Date(2026, time.December, 1, 0, 0, 0, 0, time.UTC),
  		EndingAt:   anthropic.Time(time.Date(2027, time.January, 1, 0, 0, 0, 0, time.UTC)),
  		GroupBy:    []anthropic.BetaAnalyticsCostGroupBy{"tags.claude_apps[cost_code]"},
  		Limit:      anthropic.Int(1000),
  	},
  )

  for rows.Next() {
  	row := rows.Current()
  	costCode := row.Group.Tags["claude_apps"]["cost_code"]
  	// The row with no tag value prints a blank cost code
  	fmt.Printf("%s: %s cents\n", costCode, row.Cost.Amount)
  }
  if err := rows.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.beta.organization.analytics.cost.CostListParams;
  import java.time.OffsetDateTime;
  import java.util.Map;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = CostListParams.builder()
          .startingAt(OffsetDateTime.parse("2026-12-01T00:00:00Z"))
          .endingAt(OffsetDateTime.parse("2027-01-01T00:00:00Z"))
          .addGroupBy("tags.claude_apps[cost_code]")
          .limit(1000)
          .build();
      var rows = client.beta().organization().analytics().cost().list(params);

      for (var row : rows.autoPager()) {
          var costCode = row.group().tags()
              .map(tags -> tags._additionalProperties().get("claude_apps"))
              .map(values -> values.convert(Map.class))
              .map(values -> values.get("cost_code"))
              .orElse(null);
          IO.println(costCode + ": " + row.cost().amount() + " cents");
      }
  }
  ```

  ```php PHP
  $client = new Client();

  $rows = $client->beta->organization->analytics->cost->list(
      startingAt: new \DateTimeImmutable('2026-12-01T00:00:00Z'),
      endingAt: new \DateTimeImmutable('2027-01-01T00:00:00Z'),
      groupBy: ['tags.claude_apps[cost_code]'],
      limit: 1000,
  );

  foreach ($rows->pagingEachItem() as $row) {
      $costCode = $row->group->tags['claude_apps']['cost_code'] ?? null;
      // The row with no tag value prints a blank cost code
      echo "{$costCode}: {$row->cost->amount} cents\n";
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  page = client.beta.organization.analytics.cost.list(
    starting_at: Time.utc(2026, 12, 1),
    ending_at: Time.utc(2027, 1, 1),
    group_by: ["tags.claude_apps[cost_code]"],
    limit: 1000
  )

  page.auto_paging_each do |row|
    cost_code = row.group.tags&.dig(:claude_apps, :cost_code)
    # The row with no tag value prints a blank cost code
    puts "#{cost_code}: #{row.cost.amount} cents"
  end
  ```

  ```rust Rust
  // cargo add anthropic --features admin
  let client = Client::from_env()?;

  let params = CostListParams::builder()
      .starting_at(Timestamp::try_from("2026-12-01T00:00:00Z")?)
      .ending_at(Timestamp::try_from("2027-01-01T00:00:00Z")?)
      .add_group_by("tags.claude_apps[cost_code]")
      .limit(1000)
      .build();
  let mut rows = client
      .beta()
      .organization()
      .analytics()
      .cost()
      .list(params)
      .auto_pager();

  while let Some(row) = rows.try_next().await? {
      let tags = row.group.tags.unwrap_or_default();
      let cost_code = tags
          .get("claude_apps")
          .and_then(|values| values.get("cost_code")?.as_deref())
          .unwrap_or("none");
      println!("{cost_code}: {} cents", row.cost.amount);
  }
  ```
</CodeGroup>

The response has one row for each tag value that has usage or cost, plus one for usage with no value. A row’s `group` holds its value:

```json
{ "tags": { "claude_apps": { "cost_code": "CC-4410" } } }
```

Amounts are in cents. The guide to reports by project tag says [what amounts include and how to get every page](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags#request-the-report).

## Change what the report covers

Start from the same request, and change it as follows:

| To get | Change |
| ----- | ----- |
| The part of each value’s cost that comes from projects | Also group by `claude_project_id`. For each value, add up the rows that have a project ID. |
| Who has usage with no tag value | Group by `actor` in place of the tag, and add a [`claude_apps` filter](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#chat-and-session-tags) with an empty value. In a URL, that’s `tags[claude_apps][cost_code][]=`. |

Before you change the range or add another dimension, check the [limits on grouping by `tags.claude_apps`](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#limits-on-grouping-by-claude-apps).

## Considerations

The [considerations for a report by project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags#considerations) apply here too. Also plan for the following:

* **Earlier usage:** Usage keeps its value if someone later changes the tag or moves the chat or session into or out of a project. [Some older usage](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#which-usage-can-change-projects) is an exception after a move.
* **Cost with no value:** Some cost [has no tag value](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/troubleshooting#claude-apps-value-is-null), even for a member who tags all their work.
* **Unknown values:** A value that [starts with `anthropic:unknown`](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/troubleshooting#a-tag-value-starts-with-anthropic-unknown) isn’t one of the tag’s values.
