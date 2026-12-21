---
title: Read Claude Academy enrollments with the Admin API
url: https://platform.claude.com/docs/en/manage-claude/academy-enrollments
description: List which members of your Claude Enterprise organization took which Claude Academy courses. Read what changed since your last run.
---

[Claude Academy](https://academy.claude.com) is Anthropic’s site of courses on using Claude. An enrollment is one member’s record in one course. The Admin API lists your organization’s enrollments, so that your own systems can show who took which course and who completed it.

## When to use the enrollments endpoint

Use the enrollments endpoint when you:

* Want your learning management system to show the Claude Academy courses that members completed
* Want to match completed courses with your own list of teams or departments
* Want to recognize members who earn a badge

To see your organization’s report without writing code, [find **Org reports** in Claude Academy](https://academy.claude.com/help/faq#org-reports-access).

The enrollments endpoint is available only to Claude Enterprise organizations. It isn’t available to those with HIPAA readiness enabled.

## Before you begin

You need:

* **An Enterprise Admin API key** with the [`read:academy` scope](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#admin-api-claude-academy-enrollments). Ask your organization’s [primary owner](https://platform.claude.com/docs/en/manage-claude/user-management#organization-roles) to [create one in claude.ai](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization). You can’t add the scope to an existing key, and the key reads only the organization that it’s created in.
* **The latest SDK or `ant` CLI**, if you use one. See [Client SDKs](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#client-sdks) or [CLI installation](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart#installation).

Anyone who has the key can read your members’ email addresses and course records, so store it in a secrets manager. The samples read it from the `ANTHROPIC_API_KEY` environment variable.

## List enrollments

This request lists enrollments, starting with the one that changed longest ago. In this order, your next run can start at the last enrollment that you read, and [read only what changed](https://platform.claude.com/docs/en/manage-claude/academy-enrollments#read-changes):

<CodeGroup>
  ```bash cURL
  # Returns one page. For the next page, send the same request with `page` set to the response's `next_page`. On the last page, `next_page` is `null`.
  curl --fail-with-body -sS -G \
    "https://api.anthropic.com/v1/organizations/academy/enrollments" \
    -d "order_by=updated_at" \
    -d "order=asc" \
    -d "limit=1000" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  # Automatically fetches more pages as needed, so `--limit` sets the page size, not the total.
  ant organization:academy:enrollments list \
    --order-by updated_at \
    --order asc \
    --limit 1000
  ```

  ```python Python
  client = anthropic.Anthropic()

  enrollments = client.organization.academy.enrollments.list(
      order_by="updated_at", order="asc", limit=1000
  )

  # Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  for enrollment in enrollments:
      if enrollment.actor.type == "user_actor":
          print(
              f"{enrollment.actor.user_id}: {enrollment.course_id} "
              f"({enrollment.status.type}, {enrollment.updated_at.isoformat()})"
          )
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const enrollments = await client.organization.academy.enrollments.list({
    order_by: "updated_at",
    order: "asc",
    limit: 1000
  });

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  for await (const enrollment of enrollments) {
    if (enrollment.actor.type === "user_actor") {
      console.log(
        `${enrollment.actor.user_id}: ${enrollment.course_id} (${enrollment.status.type}, ${enrollment.updated_at})`
      );
    }
  }
  ```

  ```csharp C#
  using Anthropic.Models.Organization.Academy.Enrollments;

  AnthropicClient client = new();

  var page = await client.Organization.Academy.Enrollments.List(new()
  {
      OrderBy = AcademyEnrollmentListOrderBy.UpdatedAt,
      Order = AcademyEnrollmentListOrder.Asc,
      Limit = 1000,
  });

  // Automatically fetches more pages as needed, so `Limit` sets the page size, not the total.
  await foreach (var enrollment in page.Paginate())
  {
      if (enrollment.Actor.TryPickUser(out var user))
      {
          Console.WriteLine($"{user.UserID}: {enrollment.CourseID} ({enrollment.Status.Type.Raw()}, {enrollment.UpdatedAt:O})");
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  enrollments := client.Organization.Academy.Enrollments.ListAutoPaging(
  	context.Background(),
  	anthropic.OrganizationAcademyEnrollmentListParams{
  		OrderBy: anthropic.OrganizationAcademyEnrollmentListParamsOrderByUpdatedAt,
  		Order:   anthropic.OrganizationAcademyEnrollmentListParamsOrderAsc,
  		Limit:   anthropic.Int(1000),
  	},
  )

  // Automatically fetches more pages as needed, so `Limit` sets the page size, not the total.
  for enrollments.Next() {
  	enrollment := enrollments.Current()
  	if enrollment.Actor.Type == "user_actor" {
  		fmt.Printf("%s: %s (%s, %s)\n", enrollment.Actor.UserID, enrollment.CourseID, enrollment.Status.Type, enrollment.UpdatedAt.Format(time.RFC3339Nano))
  	}
  }
  if err := enrollments.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.organization.academy.enrollments.EnrollmentListParams;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var params = EnrollmentListParams.builder()
          .orderBy(EnrollmentListParams.OrderBy.UPDATED_AT)
          .order(EnrollmentListParams.Order.ASC)
          .limit(1000)
          .build();
      var enrollments = client.organization().academy().enrollments().list(params);

      // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
      for (var enrollment : enrollments.autoPager()) {
          enrollment.actor().user().ifPresent(user ->
              IO.println(user.userId() + ": " + enrollment.courseId() + " (" + enrollment.status().type().asString() + ", " + enrollment.updatedAt() + ")")
          );
      }
  }
  ```

  ```php PHP
  $client = new Client();

  $enrollments = $client->organization->academy->enrollments->list(
      orderBy: 'updated_at',
      order: 'asc',
      limit: 1000,
  );

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  foreach ($enrollments->pagingEachItem() as $enrollment) {
      if ($enrollment->actor->type === 'user_actor') {
          echo "{$enrollment->actor->userID}: {$enrollment->courseID} ({$enrollment->status->type}, {$enrollment->updatedAt->format(\DateTimeInterface::RFC3339_EXTENDED)})\n";
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  enrollments = client.organization.academy.enrollments.list(
    order_by: :updated_at,
    order: :asc,
    limit: 1000
  )

  # Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  enrollments.auto_paging_each do |enrollment|
    if enrollment.actor.type == :user_actor
      puts "#{enrollment.actor.user_id}: #{enrollment.course_id} (#{enrollment.status.type}, #{enrollment.updated_at.iso8601(3)})"
    end
  end
  ```

  ```rust Rust
  use anthropic::types::organization::academy::enrollments::{
      AcademyEnrollmentActor, EnrollmentListOrder, EnrollmentListOrderBy, EnrollmentListParams,
  };

  // cargo add anthropic --features admin
  let client = anthropic::Client::from_env()?;

  let params = EnrollmentListParams::new()
      .order_by(EnrollmentListOrderBy::UpdatedAt)
      .order(EnrollmentListOrder::Asc)
      .limit(1000);
  let mut enrollments = client
      .organization()
      .academy()
      .enrollments()
      .list(params)
      .auto_pager();

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  while let Some(enrollment) = enrollments.try_next().await? {
      if let AcademyEnrollmentActor::User(user) = &enrollment.actor {
          println!(
              "{}: {} ({}, {})",
              user.user_id,
              enrollment.course_id,
              enrollment.status.kind(),
              enrollment.updated_at
          );
      }
  }
  ```
</CodeGroup>

```json Response
{
  "data": [
    {
      "type": "academy_enrollment",
      "id": "acen_01HXYZABCDEFGH",
      "actor": {
        "type": "user_actor",
        "user_id": "user_01J3K4L5M6N7P8",
        "email_address": "sam@example.com"
      },
      "course_id": "acco_tk9do23ky8ac",
      "course_title": "Claude Code 101",
      "status": {
        "type": "completed",
        "completed_at": "2026-10-08T18:04:00Z"
      },
      "created_at": "2026-10-03T16:20:00Z",
      "updated_at": "2026-10-08T18:04:10.250000Z",
      "badge_issued_at": "2026-10-08T18:04:10Z"
    }
  ],
  "next_page": null
}
```

For what each field holds, see [Enrollment fields](https://platform.claude.com/docs/en/manage-claude/academy-enrollments/fields-and-rules#fields). Anthropic can add types of actor, so check that `actor.type` is `user_actor` before you read the actor’s other fields.

If `data` is empty, no enrollments [count toward your organization](https://platform.claude.com/docs/en/manage-claude/academy-enrollments/fields-and-rules#listed-enrollments).

## Check completions and badges

In each enrollment, check what you want to know:

* **Whether the member completed the course:** Check that `status.type` is `completed`. Don’t check the badge instead, because some courses have no badge, and a badge can be deleted or revoked.
* **Whether and when the member got the course’s badge:** Read `badge_issued_at` (csharp, go: `BadgeIssuedAt`; java: `badgeIssuedAt()`; php: `badgeIssuedAt`).

## Read only what changed

On each later run, filter by the largest `updated_at` (csharp, go: `UpdatedAt`; java: `updatedAt()`; php: `updatedAt`) that you’ve read so far. This request lists the enrollments that changed since then:

<CodeGroup>
  ```bash cURL
  # Returns one page. For the next page, send the same request with `page` set to the response's `next_page`. On the last page, `next_page` is `null`.
  curl --fail-with-body -sS -G \
    "https://api.anthropic.com/v1/organizations/academy/enrollments" \
    -d "updated_at[gte]=2026-10-08T18:04:10.250000Z" \
    -d "order_by=updated_at" \
    -d "order=asc" \
    -d "limit=1000" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```

  ```bash CLI
  # Automatically fetches more pages as needed, so `--limit` sets the page size, not the total.
  ant organization:academy:enrollments list \
    --updated-at-gte 2026-10-08T18:04:10.250000Z \
    --order-by updated_at \
    --order asc \
    --limit 1000
  ```

  ```python Python
  client = anthropic.Anthropic()

  last_updated_at = "2026-10-08T18:04:10.250000Z"

  enrollments = client.organization.academy.enrollments.list(
      updated_at_gte=last_updated_at,
      order_by="updated_at",
      order="asc",
      limit=1000,
  )

  # Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  for enrollment in enrollments:
      if enrollment.actor.type == "user_actor":
          print(
              f"{enrollment.actor.user_id}: {enrollment.course_id} "
              f"({enrollment.status.type}, {enrollment.updated_at.isoformat()})"
          )
  ```

  ```typescript TypeScript
  const client = new Anthropic();

  const lastUpdatedAt = "2026-10-08T18:04:10.250000Z";

  const enrollments = await client.organization.academy.enrollments.list({
    "updated_at[gte]": lastUpdatedAt,
    order_by: "updated_at",
    order: "asc",
    limit: 1000
  });

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  for await (const enrollment of enrollments) {
    if (enrollment.actor.type === "user_actor") {
      console.log(
        `${enrollment.actor.user_id}: ${enrollment.course_id} (${enrollment.status.type}, ${enrollment.updated_at})`
      );
    }
  }
  ```

  ```csharp C#
  using Anthropic.Models.Organization.Academy.Enrollments;

  AnthropicClient client = new();

  var lastUpdatedAt = DateTimeOffset.Parse("2026-10-08T18:04:10.250000Z");

  var page = await client.Organization.Academy.Enrollments.List(new()
  {
      UpdatedAtGte = lastUpdatedAt,
      OrderBy = AcademyEnrollmentListOrderBy.UpdatedAt,
      Order = AcademyEnrollmentListOrder.Asc,
      Limit = 1000,
  });

  // Automatically fetches more pages as needed, so `Limit` sets the page size, not the total.
  await foreach (var enrollment in page.Paginate())
  {
      if (enrollment.Actor.TryPickUser(out var user))
      {
          Console.WriteLine($"{user.UserID}: {enrollment.CourseID} ({enrollment.Status.Type.Raw()}, {enrollment.UpdatedAt:O})");
      }
  }
  ```

  ```go Go
  client := anthropic.NewClient()

  lastUpdatedAt := time.Date(2026, 10, 8, 18, 4, 10, 250_000_000, time.UTC)

  enrollments := client.Organization.Academy.Enrollments.ListAutoPaging(
  	context.Background(),
  	anthropic.OrganizationAcademyEnrollmentListParams{
  		UpdatedAtGte: anthropic.Time(lastUpdatedAt),
  		OrderBy:      anthropic.OrganizationAcademyEnrollmentListParamsOrderByUpdatedAt,
  		Order:        anthropic.OrganizationAcademyEnrollmentListParamsOrderAsc,
  		Limit:        anthropic.Int(1000),
  	},
  )

  // Automatically fetches more pages as needed, so `Limit` sets the page size, not the total.
  for enrollments.Next() {
  	enrollment := enrollments.Current()
  	if enrollment.Actor.Type == "user_actor" {
  		fmt.Printf("%s: %s (%s, %s)\n", enrollment.Actor.UserID, enrollment.CourseID, enrollment.Status.Type, enrollment.UpdatedAt.Format(time.RFC3339Nano))
  	}
  }
  if err := enrollments.Err(); err != nil {
  	log.Fatal(err)
  }
  ```

  ```java Java
  import com.anthropic.models.organization.academy.enrollments.EnrollmentListParams;
  import java.time.OffsetDateTime;

  void main() {
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var lastUpdatedAt = OffsetDateTime.parse("2026-10-08T18:04:10.250000Z");

      var params = EnrollmentListParams.builder()
          .updatedAtGte(lastUpdatedAt)
          .orderBy(EnrollmentListParams.OrderBy.UPDATED_AT)
          .order(EnrollmentListParams.Order.ASC)
          .limit(1000)
          .build();
      var enrollments = client.organization().academy().enrollments().list(params);

      // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
      for (var enrollment : enrollments.autoPager()) {
          enrollment.actor().user().ifPresent(user ->
              IO.println(user.userId() + ": " + enrollment.courseId() + " (" + enrollment.status().type().asString() + ", " + enrollment.updatedAt() + ")")
          );
      }
  }
  ```

  ```php PHP
  $client = new Client();

  $lastUpdatedAt = new \DateTimeImmutable('2026-10-08T18:04:10.250000Z');

  $enrollments = $client->organization->academy->enrollments->list(
      updatedAtGte: $lastUpdatedAt,
      orderBy: 'updated_at',
      order: 'asc',
      limit: 1000,
  );

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  foreach ($enrollments->pagingEachItem() as $enrollment) {
      if ($enrollment->actor->type === 'user_actor') {
          echo "{$enrollment->actor->userID}: {$enrollment->courseID} ({$enrollment->status->type}, {$enrollment->updatedAt->format(\DateTimeInterface::RFC3339_EXTENDED)})\n";
      }
  }
  ```

  ```ruby Ruby
  client = Anthropic::Client.new

  last_updated_at = Time.iso8601("2026-10-08T18:04:10.250000Z")

  enrollments = client.organization.academy.enrollments.list(
    updated_at_gte: last_updated_at,
    order_by: :updated_at,
    order: :asc,
    limit: 1000
  )

  # Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  enrollments.auto_paging_each do |enrollment|
    if enrollment.actor.type == :user_actor
      puts "#{enrollment.actor.user_id}: #{enrollment.course_id} (#{enrollment.status.type}, #{enrollment.updated_at.iso8601(3)})"
    end
  end
  ```

  ```rust Rust
  use anthropic::{
      Timestamp,
      types::organization::academy::enrollments::{
          AcademyEnrollmentActor, EnrollmentListOrder, EnrollmentListOrderBy,
          EnrollmentListParams,
      },
  };

  // cargo add anthropic --features admin
  let client = anthropic::Client::from_env()?;

  let last_updated_at = Timestamp::try_from("2026-10-08T18:04:10.250000Z")?;

  let params = EnrollmentListParams::new()
      .updated_at_gte(last_updated_at)
      .order_by(EnrollmentListOrderBy::UpdatedAt)
      .order(EnrollmentListOrder::Asc)
      .limit(1000);
  let mut enrollments = client
      .organization()
      .academy()
      .enrollments()
      .list(params)
      .auto_pager();

  // Automatically fetches more pages as needed, so `limit` sets the page size, not the total.
  while let Some(enrollment) = enrollments.try_next().await? {
      if let AcademyEnrollmentActor::User(user) = &enrollment.actor {
          println!(
              "{}: {} ({}, {})",
              user.user_id,
              enrollment.course_id,
              enrollment.status.kind(),
              enrollment.updated_at
          );
      }
  }
  ```
</CodeGroup>

An enrollment keeps its `id` (csharp, go: `ID`; java: `id()`) when it changes, so you can match it with what you read before.

The filter has these limits:

* It can also return enrollments that haven’t changed.
* It doesn’t report an enrollment that leaves the list, such as when a member leaves your organization or deletes their Claude Academy data.
* It might not return an enrollment when its member rejoins your organization, or when an email address or a course title changes.
