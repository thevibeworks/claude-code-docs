# Get started with Smart Reports MCP

With Smart Reports MCP, admins can ask Claude how their organization uses Claude. They can also compare the answers with data from connected tools, such as a CRM. This article explains how to turn it on, what you can ask, and what the answers include.

Smart Reports MCP is in beta on Enterprise plans and is off by default. It isn't available to organizations with a current or past HIPAA configuration, customer-managed encryption keys (CMEK), K-12 or FERPA terms, or a hybrid deployment. If your organization uses zero data retention (ZDR) for Claude Code, you can still use Smart Reports MCP, but answers leave out Claude Code.

**Important:** Smart Reports MCP helps you understand adoption and plan your investment in Claude. It isn't designed and shouldn't be used for evaluating individual performance or making employment decisions.

## How it works

Claude adds labels to each session in your organization. A session is one chat, one Cowork task, or one Claude Code session. The labels describe things like what kind of work it was and whether the person got what they needed. When you ask a question in a chat, Claude answers from those labels and your usage records.

For example, someone on your sales team uses Claude to write a customer proposal. Claude might label that session as sales work and, if the proposal was finished, as "Delivered." If you later ask, "What does our sales team use Claude for?", Claude includes that session in its answer.

It can take a few days for usage data to show, and Claude may not have complete data from before you turned on this setting.

If you turn off the setting, Claude can't answer questions about your organization's usage data. If you don't want Claude to label certain people's sessions, an owner can add a group they belong to under **Excluded groups** in **Organization settings > Capabilities**. Claude stops labeling their sessions and leaves them out of new answers. Learn more in **[Leave groups out](#h_d5115ba69e)**.

There's no extra charge for asking about usage data. The chat counts toward your usage like any other chat.

## Tools in Smart Reports MCP

Smart Reports MCP gives Claude four read-only tools. You ask in your own words, and Claude chooses which tools to use.

| **Tool**         | **What it does**                                                                                    | **Required data sensitivity setting**                                                                                                                                       |
| ---------------- | --------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Get scope        | Checks which products, dates, and groups you can ask about.                                         | Low                                                                                                                                                                         |
| List facets      | Checks which labels and session metadata are available.                                             | Low                                                                                                                                                                         |
| Aggregate facets | Counts sessions, people, and spend, and can list the session IDs behind a number.                   | Low: Counts, spend, session IDs (only if an owner allows attribution), and breakdowns by session metadata.<br>Medium: Breakdowns by label derived from session transcripts. |
| Ask sessions     | Reads individual sessions and answers your question about each. It doesn't return full transcripts. | High                                                                                                                                                                        |

## What you can ask

What you can ask depends on the data sensitivity level an owner chooses. Learn more in **[Choose a data sensitivity level](#h_3f8a548025)**.

Spend is shown at list price. It doesn't include your organization's discounts, so it can differ from your bill.

### What Claude leaves out of its answers

Claude's answers don't include:

- Full transcripts

- Sessions that Claude identifies as being about a restricted topic

## Who can use it

You can ask about usage data when an owner has turned on the setting for your organization, your role allows it, and you've turned it on for yourself.

| **Role**                                                 | **Ask questions** | **Break down answers by group, department, cost center, or role** | **Turn it on or off for the organization** |
| -------------------------------------------------------- | ----------------- | ----------------------------------------------------------------- | ------------------------------------------ |
| Primary Owner, Owner, or a custom role with Owner access | ✅                 | ✅                                                                 | ✅                                          |
| Admin                                                    | ✅                 |                                                                   |                                            |
| Custom role with Analytics access                        | ✅                 | Only with permission to view Identity & Access                    |                                            |

Other users can't ask about usage data, including people with delegated access to smart reports.

## Turn on Smart Reports MCP for your organization

An Owner, Primary Owner, or someone in a custom role with Owner access can turn on Smart Reports MCP for your organization:

1. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

2. Find the **Analytics** section.

3. Turn on the "Smart Reports MCP" toggle.

4. Under **Data sensitivity**, choose Low, Medium, or High. The default is Medium.

This can take up to two minutes. People with access can then reload the page and turn it on for themselves.

### Choose a data sensitivity level

**Data sensitivity** controls how much Claude can share in chat about your organization's sessions. It appears under the "Smart Reports MCP" toggle once that's on, and it applies to everyone who asks. The default is Medium.

| **Level** | **What Claude can share**                                             |
| --------- | --------------------------------------------------------------------- |
| Low       | Shares session metadata, such as cost, models, tools, and connectors. |
| Medium    | Also shares labels generated from conversations.                      |
| High      | Also shares answers to free-form questions about individual sessions. |

The level doesn't change which sessions Claude labels or what smart reports include.

### Leave groups out

You can leave groups out of Claude's answers. Claude stops labeling sessions from people in those groups, and new smart reports leave those sessions out too.

1. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

2. In the **Analytics** section, find **Excluded groups** and click "Manage."

3. Select the groups you want to leave out.

4. Click "Save."

New answers leave these groups out within a few minutes. Their members still count in other organization-wide totals, such as spend and seats.

**Warning:** Claude stops labeling their members' sessions and leaves them out of new answers. You can't undo this for past sessions, even if you remove the group later.

## Turn on Smart Reports MCP for your account

After an owner turns on Smart Reports MCP for your organization, anyone who wants to ask about usage data needs to turn it on for their own account:

1. Navigate to **[Settings > Capabilities](https://claude.ai/settings/capabilities)**.

2. Under **Advanced**, turn on the "Smart Reports MCP" toggle. This can take up to five minutes to take effect.

## Ask Claude about usage data

Once you've turned on Smart Reports MCP for your account, you can ask a question:

1. Start a new chat and enter your question.

2. If Claude asks to use your organization's usage data, review the request and click "Allow once."

Usage data is available only in regular chats. It isn't available in projects, shared chats, voice conversations, scheduled tasks, Claude Cowork, or Claude Code. On Claude for iOS or Android, you need version 1.261102 or later.

### Ask about individual sessions

When Claude's answer includes a number of sessions, you can ask for a list of those sessions by ID. You can then ask a question about the sessions on the list, and Claude gives you a separate answer for each one. You can include up to 50 sessions per question. For example, "List 10 recent Claude Code sessions, and ask each one what blocked the work."

An owner first needs to set Data sensitivity to High and turn on the "Allow attribution to individual org members" toggle in **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

## Restricted topics

Before Claude labels a session, it does a reasonable check for restricted topics. If Claude identifies a session as being about one, it leaves that session out of every number, and you can't list it or ask about it. You can't turn this check off. Claude can make mistakes, and sessions it hasn't labeled yet still count in totals.

Restricted topics are:

- **Protected characteristics:** race, ethnicity, national origin, religion, gender identity, age, disability, immigration status

- **Health and medical:** physical or mental health, pregnancy, medical leave, medication, therapy, substance use

- **Union activity:** organizing, collective bargaining, coworkers discussing pay or working conditions

- **Harassment, whistleblower, or legal:** harassment or discrimination complaints, whistleblower reports, privileged legal content about the workplace

- **Political or religious views:** a person's political or religious views or activities

- **Personal life:** family, relationships, personal finances, personal legal troubles, other non-work life

- **Sentiment about people:** feelings about a specific person, or that person's morale

Work on these subjects for someone's job, such as legal research for a client, isn't restricted.

## Troubleshooting

### I don't see "Smart Reports MCP" in Organization settings

Check that you're an owner and that your organization is eligible.

### I don't see "Smart Reports MCP" in Settings

Reload the page. If it's still missing, ask an owner to turn it on for your organization and to check your role.

### Claude says it doesn't have usage data

Check that your own toggle has been on for at least five minutes, then start a new chat that isn't shared or in a project. If your organization just got the feature, try again in a few days.

### Claude says my question needs a higher data sensitivity level

Ask an owner to raise **Data sensitivity** in **Organization settings > Capabilities**.

### Claude says I can't break down answers by group

You need permission to view Identity & Access. Ask an owner for it.

### Numbers don't match Analytics

Answers leave out excluded groups, sessions on restricted topics, and the most recent days, so numbers are often lower than in Analytics. Session counts can also be higher, because if someone returns to a session after three days without activity, it counts as a new session.