# Claude Enterprise consumption guide

Claude Enterprise gives your organization access to powerful AI across chat, Claude Code, Claude Cowork, Claude Design, and Claude in the tools your teams already use, including Microsoft 365, Chrome, and Slack. With that access comes the responsibility of managing consumption effectively—ensuring your team gets maximum value while keeping usage predictable and within budget.

This guide walks Enterprise admins through the key levers available to control and optimize token consumption: setting spend caps, configuring role-based access controls, educating users, choosing the right model and effort level for the right task, and measuring what your spend produces.

---

## Why consumption management matters

Claude Enterprise is priced on a per-seat, usage-based model. Your org's consumption pool is shared across all users, and some surfaces—particularly Claude Code and Cowork—consume tokens at a significantly higher rate than standard chat.

Admins who proactively configure spend limits and educate users can reduce waste and ensure that high-value use cases get the capacity they need.

---

## Understanding token intensity across surfaces

| **Surface**   | **Token intensity and what drives it**                                                                                                                         |
| ------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Core Chat     | Lower intensity. Standard back-and-forth conversation, summarization, drafting, and Q&A. Token usage scales with message length and conversation history.      |
| Claude Code   | Higher intensity. Each coding session includes system prompts, file context, tool calls, and multi-turn reasoning—more tokens per session than chat.           |
| Claude Cowork | Higher intensity. Agentic workflows, multi-step task execution, and Skills generate significant intermediate token usage that may not be visible to end users. |

Other surfaces also draw on your organization's usage and appear as separate products in Analytics, the spend export, and the Analytics API: (a) Claude for M365 (Excel, PowerPoint, Word, Outlook add-ins), subject to the same org, group, and per-user spend limits and model restrictions; (b) Claude Design (beta), which bills from your organization's consumption at standard API rates with org, group, and per-user limits applying; (c) Claude in Chrome, whose side panel runs as a Claude Cowork session, so multi-step browsing tasks consume like other Cowork agentic work (manage under Organization settings > Cowork); (d) Claude Tag (Claude in Slack), whose channel work bills to the organization's usage balance rather than to individual seats, so per-user and group limits don't cap it; set the Claude Tag spend limit (and optional per-channel limits) at **[claude.ai/admin-settings/usage/claude-tag](https://claude.ai/admin-settings/usage/claude-tag)**. One-to-one DMs with Claude Tag bill to the sender's own seat. Group DMs bill to the organization's usage balance. A one-to-one DM from someone who hasn't connected a Claude account can also bill to the organization for a limited time. To learn more, see **[Who needs a Claude seat](https://claude.com/docs/claude-tag/overview#who-needs-a-claude-seat)**.

**Admin tip: Set expectations with your team**

Users running Claude Code or Cowork workflows may not realize how token-intensive their sessions are. A single Cowork task or Claude Code debug session can consume many more tokens than chat. Include this context in any user onboarding you send.

---

## Role-based access controls

Role-based access controls (RBAC) let you group users and manage their access to Claude surfaces and consumption budgets as a unit rather than individual by individual. This is the most scalable way to govern usage in larger organizations.

### How to structure groups

Think about groups in terms of job function and use case, not organizational hierarchy. A few principles:

- Create groups that map to distinct usage patterns, not org chart boxes. "Engineering" and "Sales" are more useful than "North America" and "EMEA" for consumption management. Functional groups also make smart reports more useful, since reports scoped to a team produce findings specific enough to act on.

- Limit group proliferation. More than 8–10 groups becomes hard to manage. Start with 4–6 and split only if usage patterns clearly diverge.

- Use groups to gate access to high-intensity surfaces. For example: only members of the "Engineering" group can access Claude Code; other users see Chat and Cowork only. Access is granted by the custom roles you assign to each group, and it only takes effect for members whose organization role is set to Custom. Members left on the built-in User role keep everything enabled org-wide. Groups can be created manually or synced from your identity provider. See **[Set up role-based permissions on Enterprise plans](https://support.claude.com/en/articles/13930458-set-up-role-based-permissions-on-enterprise-plans)**.

- Assign group-level spend caps as a starting point, then override at the user level for outliers (e.g., a non-technical PM who needs Claude Code for a specific project).

### Group spend management

Once groups are configured:

- Review group consumption weekly during initial rollout, monthly thereafter.

- When a group consistently approaches its limit (see Time at limit on the Usage page), investigate before automatically raising it. A smart report scoped to that group shows what the spend is producing, or you can send that group a short survey to ask directly. The right response might be a lower effort cap or clearer model guidance. If the report shows high-value work, raise the limit, because members at their limit are often your top adopters.

- Consider assigning a "group owner" in each department who is responsible for reviewing usage and fielding questions from their team. This distributes the admin burden and puts someone with business context in the loop. You don't need to make these people Owners or Admins: create a custom role that grants the Analytics (Can view) admin permission—and optionally Billing (Can view) so they can see the Usage page—and assign it to a small 'usage reviewers' group. Admin permissions only apply to members whose role is set to Custom, and Analytics view access is organization-wide rather than limited to their group.

- To give a group owner a view of just their team, you can let them run smart reports scoped to their groups. See **[Let team members run smart reports for specific groups](https://support.claude.com/en/articles/16948886-let-team-members-run-smart-reports-for-specific-groups)**.

**Governance tip: Surface access as a first gate**

Before worrying about token-level limits, make sure the right people have access to the right surfaces. Giving everyone Claude Code and Cowork access on day one is the fastest way to generate unexpected consumption. Roll out higher-intensity surfaces in waves, starting with the teams most likely to use them productively.

---

## Set spend limits

Spend limits are your primary tool for controlling consumption. Claude Enterprise lets admins set limits at three levels: the organization level, the group level (with RBAC), and the individual user level, plus optional pooled budgets that give a group one shared monthly amount. **Our recommended approach is to start with RBAC group-level limits and per-user limits**—these give you precise, targeted control without the risk of cutting off your entire org if a limit is hit.

### Org-level spend limits

The org-level limit is available as a hard ceiling across all users and surfaces, but use it carefully: hitting it affects everyone simultaneously, which can be disruptive. Most admins find that managing consumption at the group and user level gives them better outcomes with less operational risk.

### Group spend limit

Group spend limits let you assign a per-user monthly spend limit to an entire group, so every member of that group inherits the same limit without setting it individually. This is the most scalable way to manage consumption in mid-to-large orgs, and it's where admins should start.

Note the following precedence rules:

- **Individual limits always override group limits**, regardless of which is higher.

- **If a user belongs to multiple groups with different limits**, the **When members have more than one limit** setting (previously **Member limit from groups**) under **Spending defaults** controls whether the highest or lowest limit applies. The seat-type default limit is included in this comparison. However, with "Lowest limit," it isn't counted for a user in a group with an active pooled budget above $0, unless that default is $0. Those members can spend past the seat limit, up to any other limit that applies to them, such as the pooled budget.

- **Org-wide limits remain the hard ceiling.**

- **No individual or group limit:** If a member has no individual limit, none of their groups have a limit or pooled budget, and their seat-type default limit is "Unlimited," their spend isn't capped. If that default is an amount, their spend is capped at that amount, unless "Highest limit" is selected and one of their groups is set to "No member limit." If a member with no individual or group limit is blocked and **[Organization settings > Usage](https://claude.ai/admin-settings/usage)** shows "Not set" for their seat type, no default limit is saved for that seat type. To fix this, set a limit for that seat type, even "Unlimited."

**How to configure:** Organization settings → Usage → By group/tier. Set limits to either a specific dollar amount or "Unlimited."

### Pooled group budgets

A group spend cap gives each member the same individual limit. A pooled budget gives the whole group one shared monthly amount that every member draws from. Use it when a team has a fixed budget but uneven usage across members.

Every request counts against both the member's own monthly limit and the group's pool. The member stops when their own limit runs out, or when every pooled budget they can use is used up. Usage can go slightly over a limit before it pauses. Set the per-member limit as a guardrail, not an equal share of the pool. **When the pool runs out, usage pauses for group members with no other pooled budget left** until an admin raises the pool or it resets the next month. Billing admins get email alerts at 50%, 75%, 95%, and 100% of the pool.

If a member belongs to more than one pooled group, the largest pool is used first. You can set a custom order under **Pooled budget priority**.

**How to configure:** **Organization settings > Usage > Spend limits > By group/tier**. Open the group's menu, select "Edit limit and budget" (or "Edit pooled budget," if you see it), and set a **Monthly pooled budget**, or click "Switch to a pooled budget" if you see it. Switching also doubles members' limits, including custom limits, up to the pooled budget. A monthly limit for each member is optional. If the group doesn't have a spend limit yet, click the add button on the same tab and set the pooled budget when you add the group. Owners, Primary Owners, the Billing role, and custom roles with Billing (Can manage) can set pools. The Billing permission applies to the whole org, so anyone who can edit one group's pool can edit every group's pool. Pools aren't available through the Admin API yet. See **[Manage pooled group budgets on Enterprise plans](https://support.claude.com/en/articles/17005973-manage-pooled-group-budgets-on-enterprise-plans)**.

### User-level spend caps

User-level caps let you set consumption limits for individual accounts. These are essential for organizations where usage varies significantly across roles—a developer using Claude Code daily has very different needs than a marketer using chat for copywriting.

**Best practices for user-level caps:**

- Define consumption tiers based on role type before rollout. A tiered structure—e.g., light, standard, power—makes it easier to assign and adjust caps consistently.

- Start conservatively. It's easier to increase a cap based on a user's request than to walk back an overage conversation.

- Give power users (engineers, data scientists, researchers) higher or uncapped individual limits, but offset this by ensuring they use the right Claude model for the right task.

- Check Time at limit on the Usage page monthly to see how often members are reaching their limits. Also watch for users consuming very little, who may not be activated yet.

---

## Model selection guidance

One of the most impactful things an admin can do is set clear guidance for users on which model to use for which tasks. Model choice has a direct and significant impact on spend.

Effort level is a second consumption lever. Users can choose how much thinking Claude applies to each response, and higher effort levels consume more tokens than lower ones. Encourage users to reserve Max effort for only the most demanding tasks and to use lower effort for routine tasks.

### The right model for the right task

| **Model**     | **Best for**                                                                                 | **Token intensity** | **Recommended use**                                                                                |
| ------------- | -------------------------------------------------------------------------------------------- | ------------------- | -------------------------------------------------------------------------------------------------- |
| Claude Fable  | The hardest, open-ended work: deep research, complex analysis, and long-running agentic work | Very High           | Our most advanced generally available model, for your hardest and highest-value work.              |
| Claude Opus   | Complex reasoning, research, writing, analysis, coding, and multi-step tasks                 | High                | A strong default for most roles, and for complex, multi-step work                                  |
| Claude Sonnet | Everyday tasks, writing, analysis, Q&A                                                       | Moderate            | A fast option for lighter everyday tasks, or a default for groups doing high-volume, simpler work. |
| Claude Haiku  | Simple lookups, summaries, fast responses                                                    | Low                 | High-volume, lightweight automation tasks                                                          |

### Set your organization's default model

Beyond guiding users toward the right model, you can set the model that new conversations start with for everyone in your org. This is one of the most direct consumption levers available—the default shapes what the majority of users run day to day.

You have two options:

- **Anthropic recommended** — automatically updates as new models ship, so your org always starts on our current recommended model for each product with no manual upkeep. Today, that's Opus in Claude Code and Claude Cowork, and Sonnet in chat and the unified Claude experience.

- **Choose your own** — sets a specific model as the org default. When a newer version of that model is released, the default may move to it, unless your org opts out of that update. Use this when you want to standardize on a known model for consumption predictability (for example, defaulting to Opus and giving Fable to the roles that do the hardest work).

This setting applies to new conversations in chat, Claude Cowork, the unified Claude experience, Claude Code (CLI 2.1.199 or later), and Claude for Microsoft 365. If the selected model isn't available in a product, Anthropic's recommended default is used. If you also pin a model for Claude Code through managed settings, that setting takes precedence for the CLI and IDE. See **[Set a default model for your organization](https://support.claude.com/en/articles/15330088-set-a-default-model-for-your-organization)**.

**Sticky defaults - always start with the default model and effort level.** By default, the model picker is sticky: new conversations start on whatever model a member last used. To change that, turn on **Always start with the default model and effort level** in **Organization settings > Models**. Every new conversation then starts on the org's default model and default effort level. Members can still change both within a conversation.

Sticky defaults upgrade automatically. When a launch changes the default model, the sticky model moves to the new default, so no one is left on an older model. Roles that set their own default model have the same switch in the role editor. It works in chat, Claude Cowork, Claude Code, Claude for Microsoft 365, Claude Design, and Claude Science. See **[Set a default model for your organization](https://support.claude.com/en/articles/15330088-set-a-default-model-for-your-organization)**.

You can also set defaults by role through Custom Roles. For example, you might make Claude Opus the org default and Claude Fable the default for your research and analysis roles. This builds on the RBAC groups you've already set up (see **Role-based access controls** above).

**How to configure:** **Organization settings > Models** for the org default. For role defaults, go to **Organization settings > Roles > select a role > Models tab**.

### Manage model access for your organization

Beyond setting a default, you can restrict which models are available at all—a firmer lever than guidance alone. This works at two levels:

- **Organization level:** each model is enabled or disabled for everyone, including Owners and Admins. Disabling a model here removes it from every picker org-wide.

- **Custom role level:** for members on Custom roles, each role grants access to a *subset* of what's enabled at the org level. A role can't grant a model the org has disabled—the org setting is the ceiling, unless you turn on the model router (beta).

If a member belongs to multiple groups with different custom roles, access is **additive** — they get every model any of their roles grants (as long as it's enabled org-wide).

**Capping effort level by role**

Beyond restricting which models a role can use, you can cap the **maximum effort level** members on that role can select per model — a more granular version of the effort guidance already covered above. You can also set an effort cap for the whole organization, which is the highest level any role can allow. If a member has multiple roles, the highest effort cap across those roles wins.

You can also set a **default effort level** for a role's default model, so new conversations start at the level you choose, either Anthropic's recommended default or a specific level. The default can't be higher than the effort cap for that model. See **[Set a default model for your organization](https://support.claude.com/en/articles/15330088-set-a-default-model-for-your-organization?utm_source=it&utm_medium=email&utm_campaign=2026_Q3_PMM_MKTG_EntAdmin_Newsletter_Sept16&utm_term=ent_admins&utm_content=inline_link&campaign=19893371#h_d5373c4106)** to learn more.

**Where this applies**

Model access and effort restrictions are enforced across most Claude products, including chat (web, desktop, mobile), Claude Cowork, and Claude Code (CLI 2.1.199 or later—earlier versions still show restricted options but requests using them are rejected). Claude in Chrome and Claude Security don't support this yet. For the current list of supported products, see **[Manage model access for your organization](https://support.claude.com/en/articles/15694740)**. If you turn on the model router (beta), it overrides these restrictions for Haiku 5.5, Sonnet 5.5, and Opus 5.5 in the unified Claude experience. See **[Using the model router](#h_2016777df5)** below.

**How to configure:** **Organization settings > Roles > select a role > Models tab**. Set model access, an optional effort cap per model, an optional role-level default model, default effort level, and the **Always start with the default model and effort level** switch. To manage configuration across the org, go to **Organization settings > Models**.  More details in **[Manage model access for your organization](https://support.claude.com/en/articles/15694740)**.

### Using the model router (beta)

The model router picks the model and effort level for each new chat in the unified Claude experience, so team members don't have to choose. It appears as Auto in the model picker. Claude reads the first message and matches the task to one of three models:

- **Haiku 5.5** for short, simple tasks, such as summarizing an email thread, extracting data, or fixing grammar.

- **Sonnet 5.5** for everyday work, such as drafting documents or updating records across connected apps.

- **Opus 5.5** for multi-step or high-stakes work, such as data analysis, strategy, and planning.

Once there's a specific task and a model is picked, the chat generally stays on that model to preserve the prompt cache. Auto becomes the default for members who have it, and they can still switch to any other model they have access to.

**What to expect on cost**

You can use the router in place of other model controls, such as defaulting everyone to a smaller model or restricting access to frontier models. It isn't designed to cost less than those controls. It helps you direct frontier model spend to the work that benefits most. In Anthropic's testing, the router was roughly cost neutral overall, though results varied by organization, and those that previously defaulted to smaller models tended to pay slightly more. There's no additional charge for the router, and each chat is billed at the standard rate for the model it picks.

**Before you turn it on**

- **Model and effort limits:** Turning on the router overrides any limits you've set for Haiku 5.5, Sonnet 5.5, and Opus 5.5 in the unified Claude experience, so members with Auto can use all three. Limits on other models, including Fable, and on Claude Code don't change. If you restrict Opus to manage spend, start with one custom role.

- **Availability:** The router works only in the unified Claude experience. It isn't available to members on Efficient mode or to some organizations, including those that use zero data retention, a HIPAA-ready configuration, or customer-managed encryption keys.

**How to configure:** The router is off by default. Go to Organization settings → Models → Model router for unified Chat and Cowork, then turn it on for the whole organization or for specific roles. To see the effect on spend, check the Model router page in Analytics, which compares model mix with the 30 days before the router was turned on. Data can take a couple of days to appear. For setup steps, eligibility, and data handling, see **[Model router in unified Claude (beta)](https://support.claude.com/en/articles/18415222-model-router-in-unified-claude-beta)**.

### Admin configuration recommendations

- If you have high-volume, low-complexity workflows (e.g., summarizing support tickets, generating first-draft emails), evaluate whether Haiku is a better fit—it can significantly reduce consumption for these use cases.

- Periodically audit which models your users are actually selecting. If usage is far from your defaults, check whether your model guidance is landing.

### What to tell your users about model choice

**In Claude Code, start with Opus for most coding.** Switch up to Fable for your hardest work if your organization gives you access, or down to Sonnet for lighter, well-scoped tasks.

**Opus is your daily driver for coding and other multi-step work, including agentic tasks.** Use it for most tasks in Claude Code and Claude Cowork, or when quality matters more than speed.

**Sonnet is for lighter work.** It's fast, highly capable, and is designed for well-scoped tasks—writing, analysis, and Q&A.

**When in doubt, start with Opus in Claude Code and Claude Cowork, our recommended default there.** In chat and the unified Claude experience, start with your organization's default; the Anthropic recommended default is Sonnet. You can always switch the model mid conversation if you need more depth.

---

## Using organization instructions to shape user behavior

Organization instructions let admins inject standing guidance into chat, Claude Cowork, and Claude Code across your organization—effectively giving Claude a system prompt that reflects your team's norms, best practices, and guardrails. This is a high-leverage tool for shifting user behavior without adding friction, because the guidance shows up in-product at the moment of use rather than in documentation users have to go find.

A few ways you can use organization instructions to manage consumption and usage patterns:

- **Nudge-against token-intensive output formats**. If you've noticed proliferation of a particular artifact type (e.g., HTML dashboards being shared in cross-functional threads where a simpler format would do), you can instruct Claude to confirm with the user before generating one. This adds a lightweight check without removing the capability entirely.

- **Point users to internal resources.** Reference your team's wiki, best-practices docs, or usage guidelines directly in the preference. Claude will surface them when relevant—steering users toward the right internal context instead of reinventing it each time.

- **Reinforce model selection norms.** Remind Claude (and by extension, users) which model is your default and which workflows need a different one. This complements user education without requiring everyone to internalize it up front.

---

## Track usage and spend

### Analytics page

The Analytics page within the user menu (**claude.ai/analytics**) is the fastest way to get a read on your org. It shows weekly active users, seat utilization, top connectors, total spend (MTD/QTD/YTD), spend by model, and a top-10 users-by-spend leaderboard. Product-specific views for chat, Claude Code, Cowork, and Claude Design break down activity for each surface. If you've turned on the model router (beta), the Model router page shows adoption, which models handle those chats, and usage and spend per member. **[Learn more](https://support.claude.com/en/articles/12883420-view-usage-analytics-for-team-and-enterprise-plans)**.

### Skills analytics and per-skill ROI

Each skill represents a repeatable workflow—prepping a sales call, reviewing a contract—so its cost can be weighed directly against what that workflow is worth. The Skills view in Analytics shows users, cost per use, and total uses for every skill in your org, filterable by group ("what skills is my legal team using?") or product surface.

To run an ROI analysis:

1. Export the skills table to CSV from the Skills view.

2. Assign a value per run to each skill—a rough estimate of what the completed task is worth, such as the employee time it replaces (e.g., "prepping a sales call is worth ~$20 to us").

3. Compute in your spreadsheet: (value per run − cost per use) × total uses gives the net value each skill has generated.

The calculation currently happens outside the product, but the CSV export makes it a quick spreadsheet exercise. Even rough estimates tell a compelling story: a call-prep skill costing $0.90 per run against $20 of value returns 20x on every use.

### Spend report CSV export

If you need a one-off detailed breakdown, you can export a per-user, per-model spend report as a CSV from the Analytics page: in the spend section ("How much is Claude costing?") on the Overview tab, click "Export spend report" and choose MTD, last month, last 90 days, or a custom range up to 90 days back.

### Spend by tag

Eligible organizations can add tags, such as a WBS code or client-matter number, to see spend by tag in **Organization settings > Spend > Usage > Spend by tag**. Tags work on projects and, if an owner allows it, on chats and sessions outside them. Not every Claude product is covered. Tag names and values are visible to all users in your organization, and amounts may not match your invoice. Learn more about **[tracking spend by cost code with project tags](https://support.claude.com/en/articles/18251257-track-spend-by-project-with-tags)**.

### Analytics chat

Analytics chat lets you ask questions about your org's usage in plain language. Type a question—"show me daily spend for the last 30 days," "who are our top spenders," "what's our seat utilization rate"—and Claude returns a chart and a short written summary of what it found. You can follow up to refine, drill in, or pivot without starting over.

Use this when you have a specific question and don't want to navigate the dashboard, or when you're exploring trends and want fast back-and-forth. Results cover the last 30 days by default; specify a different range in your question if you need it. Data refreshes daily. **[Learn more](https://support.claude.com/en/articles/14729354-use-analytics-chat-to-ask-claude-about-usage)**.

### Smart Reports MCP (beta)

With Smart Reports MCP, owners, Admins, and people in custom roles with Analytics access can ask Claude how your organization uses Claude. Use it to see what people use Claude for and what it costs at list price. You can also compare usage with data from connected tools, such as deals closed in your CRM.

It's off by default, and an owner turns it on and chooses a data sensitivity level. Learn more about **[Smart Reports MCP](https://support.claude.com/en/articles/19100238)**.

### Analytics API

For programmatic access, use the Claude Enterprise Analytics API. Pull a ranked list of users by tokens used or dollars spent, or look at usage and cost trends over time broken down by product, model, RBAC group, context window, region, or service tier (standard vs. fast). Grouping the cost report by RBAC group gives per-department spend for chargeback without exporting per-user rows. Each request is capped at 31 days wide, starting within the last 365 days, and no earlier than January 1, 2026.

Your Primary Owner can create a key with the read:analytics scope under **Organization settings > API**. Cost and usage data typically lands within about four hours (occasionally up to 24) and past months can still be revised. Engagement endpoints such as users, skills, plugins, and connectors update daily with roughly a one-day lag. **[Learn more](https://platform.claude.com/docs/en/manage-claude/analytics-api)** and review the **[API reference guide](https://platform.claude.com/docs/en/api/admin/analytics)**.

### Per-user skills, plugin, and connector usage

The Analytics API also breaks skill, plugin, and connector usage down per user. The `skills`, `plugins`, and `connectors` endpoints each support a `group_by[]=user_id` parameter, turning the org-wide totals you see in the dashboard into one row per user per skill (or plugin, or connector)—so you can see exactly who is running a given skill, how often, and which team members have actually invoked a plugin you rolled out. You can also group by RBAC group or product surface, or filter down to a single skill, plugin, or connector by name.

This is useful for the same per-skill ROI questions above, just broken down by individual user instead of exported to a spreadsheet—for example, confirming a plugin rollout actually landed with the team it was distributed to, rather than just checking that it was installed. Learn more in the API reference: **[skills](https://platform.claude.com/docs/en/api/admin/analytics/skills/list)**, **[plugins](https://platform.claude.com/docs/en/api/admin/analytics/plugins/list)**, **[connectors](https://platform.claude.com/docs/en/api/admin/analytics/connectors/list)**.

### Admin API

For organizations managing limits across many groups, the **[Admin API](https://support.claude.com/en/articles/15330651-claude-enterprise-admin-api-reference-guide)** moves cost-control workflows into scripts — automating increase-request reviews, flagging members near their limits, and surfacing rapidly changing usage at scale. The API reads every member's effective limit and month-to-date spend and sets or clears per-user overrides. Group, seat-type, org-level limits, and pooled group budgets are still configured in Organization settings. The Admin API's user-management endpoints (currently in beta for Enterprise organizations) also let you create groups, add or remove members, and read your custom roles programmatically. See **[User management](https://platform.claude.com/docs/en/manage-claude/user-management)**.

The Admin API can also list project tags, add values to a tag's list, and set a project's tags. These endpoints are in beta. Learn more about **[tracking spend by cost code with project tags](https://support.claude.com/en/articles/18251257-track-spend-by-project-with-tags)**.

### Spend-threshold alerts

Spend-threshold alerts notify admins at 75% and 90% of an org-level spend limit, giving you time to raise the cap before anyone is blocked mid-task. Pooled group budgets send their own alerts to billing admins at 50%, 75%, 95%, and 100% of the pool.

### In-product surveys

The analytics above tell you how much your team uses Claude; surveys tell you what they're doing with it and what's getting in their way. From **[Analytics > Surveys](https://claude.ai/analytics/surveys)**, admins can send users a short survey that appears in Cowork or chat at a natural break in their work. Pick the audience by group, set a window, and review aggregated results in the console, including response rate, a breakdown by surface and group, and a feed of written answers, with a CSV export per survey. Learn more about **[creating surveys for your organization](https://support.claude.com/en/articles/16764057)**.

### Time at limit (Usage page)

The Usage page in **Organization settings > Usage** opens with a view of how often members are reaching their spend limits. It shows time at limit per active seat this month, for all members and for your power users (the top 10% by spend), plotted against prior months with a forecast. It also calls out which group or limit type accounts for the most time at limit, so you know where to look first.

Use this view as your check on whether limits fit how people work. Rising time at limit means members are getting blocked mid-task. You can adjust limits from the same page: raise a default, or increase the limits of the members who reached them.

### Smart reports

Analytics shows how much each team spends. Smart reports show what that spend is producing. Scope a report to a team, a date range, and the products you want to include. Claude reviews a sample of transcripts and breaks down spend, at list price, by workstream and output type.

For consumption management, focus on these sections:

- **Cost per session by type of output.** See which kinds of work are expensive to produce, and whether that cost matches their value.

- **Most common frictions** and **Inefficiencies.** Rework loops and sessions with no usable output are spend with no return. Repeated friction often points to a connector or setting you can turn on in minutes.

- **Recommendations.** See the recurring workflows you can turn into skills. Packaging repeated work as a shared skill gets the whole team a consistent result faster. Once it's rolled out, track its cost and ROI in the Skills view.

- **Most expensive sessions.** See where spend concentrates.

Smart reports are designed to help you understand adoption and plan investment, not to evaluate individual performance. For availability, setup, and how to create and share reports, see **[Get started with smart reports](https://support.claude.com/en/articles/16893491-get-started-with-smart-reports)**.

### Surveys

You can run a short survey inside Claude to learn what people use Claude for, what it's worth to them, and where they're stuck. Then compare their answers with your spend data.

Surveys show up as a card between tasks in Claude Cowork, or after a reply in chat, and never interrupt a running task. You can send one to all members or to specific groups, pick Cowork, chat or both, and set start and end dates. Each user sees a survey only once. Results update while the survey is live: response rate, bar charts for multiple-choice questions, and a feed of written answers you can filter by group. You can also export them to CSV.

For consumption management, surveys are useful for:

- **Checking value behind high spend.** When a group is often at its limit, ask what it's using Claude for before you raise or lower the cap.

- **Filling in your ROI numbers.** Ask how much time Claude saves on key workflows, and use the answers as your value-per-run estimates in the Skills ROI analysis.

- **Finding friction.** Ask where Claude isn't helping. Answers often point to a connector, skill, or model setting to change.

**How to configure:** **Analytics > Surveys > New survey**. Primary Owners, Owners, Admins, and custom roles with Analytics view access can create surveys and see results. Responses go to your org's admins, and Anthropic accesses them only as needed to run the service. Don't put regulated data such as PHI in responses. Responses aren't anonymous: the export includes each respondent's email. See **[Create surveys for your organization](https://support.claude.com/en/articles/16764057-create-surveys-for-your-organization)**.

---

## End user education

Technology controls will get you most of the way, but user behavior drives the rest. A team that understands how consumption works will make better choices independently—and surface fewer edge cases for you to troubleshoot.

### What to communicate to end users

When you onboard users, share the following:

**How Claude is billed**

- Usage is measured in tokens. Long prompts and long conversations consume more tokens.

- Claude Code and Cowork sessions are significantly more token-intensive than chat. A single long coding session can use many more tokens than a typical chat session.

- Check your usage in settings by toggling to **Settings → Usage**.

**How to choose a model**

- Start with Opus for most coding and other multi-step work. Sonnet handles most everyday chat tasks well.

- Your org has a default model set for new conversations; you can still pick a different model. Choose it at the start of a task.

- The model selector is visible in the interface—remind users to check it, especially if they're running complex tasks.

- Unless your admin has turned on Always start with the default model, the model selector remembers your last choice, so check it before you start a task.

- The effort level appears next to the model name. Higher effort means more thorough responses but higher token consumption, so match it to the task.

**What happens when they hit a cap**

- Users are notified in-product as they approach their spend limit and, once they hit it, can click "Request more usage" to send an increase request to admins without leaving Claude. Tell users who their approver is and your expected turnaround.

- Nothing they've already produced is lost. The request that's already in flight completes, but further requests are blocked, so a multi-step Claude Code or Claude Cowork task may pause before it finishes. They can pick the work back up as soon as an admin raises the limit, or when limits reset at 00:00 UTC on the 1st of the month.

- If your group uses a pooled budget, usage can pause when the shared pool runs out, even if you haven't reached your own limit.

**Resources to share with users**

- **[Anthropic Academy](https://www.anthropic.com/learn)**

- **[Change the model, effort, and thinking settings](https://support.claude.com/en/articles/8664678-change-the-model-effort-and-thinking-settings)**