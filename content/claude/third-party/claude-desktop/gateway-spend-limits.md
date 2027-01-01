---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Spend limits on an LLM gateway

> Show Claude Desktop users your own message when your LLM gateway blocks them at a budget or spend limit, and warn them before they reach it

If your [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md) enforces a budget or spend limit, you can have Claude Desktop show your own message when a user reaches it. Before that, you can [show users their limits](#show-users-their-limits) or [warn them in your own words](#warn-users-before-the-spend-limit).

## Block requests at a spend limit

When your gateway blocks a user at the limit, return HTTP `402` with your message in a [Messages API error body](https://platform.claude.com/docs/en/api/errors#error-shapes):

```json theme={null}
{
  "type": "error",
  "error": {
    "type": "billing_error",
    "message": "You reached your monthly spend limit of $500. Ask your manager for an increase."
  }
}
```

Claude Desktop doesn't retry a `402`. Once your gateway accepts requests again, the user's next message in the same session goes through.

The Claude and Code tabs show a **Billing issue** card, with your message below the app's own explanation.

![Card titled Billing issue. The app's explanation reads: You won't be able to start tasks until your IT team adds credits or updates billing. Below it, in monospace, is the gateway's message: You reached your monthly spend limit of \$500. Ask your manager for an increase.](https://mintcdn.com/claude-ai/_XP3pgAHpW92TgGc/images/third-party/gateway-billing-issue-card.png?fit=max\&auto=format\&n=_XP3pgAHpW92TgGc\&q=85\&s=b54737876348e2fa4f53a0adc5d01a1d)

The Billing issue card in a task, with an example gateway message in monospace.

> [!NOTE]
>
> The **Billing issue** card in the Claude tab requires Claude Desktop 4.4212.0 or later. In earlier versions, the Claude tab shows your message in a **Something went wrong** card with a **Try again** button.

### Write the spend limit message

Keep `error.message` short and say who can raise the limit. The **Billing issue** card shows your message as plain text, so a URL or email address in it isn't clickable. To give users a clickable HTTPS link, set `linkUrl` on the [`banner`](https://claude.com/docs/third-party/claude-desktop/configuration#banner), the notice across the top of the app window.

Avoid phrases from the app's own error messages, such as "usage limit", "hit your limit", "hit your monthly limit", "out of usage", and "credit balance is too low". If your message contains one, the app can show its own card or text instead.

### Other status codes at a spend limit

With these status codes, users can see a general error or a card about a different problem, and Code's card can hide or drop your message.

* **`429`**: Claude Desktop can retry for about three minutes or longer before it shows an error, unless the response carries `x-should-retry: false`. Code then shows **Server is temporarily limiting requests**, and the Claude tab shows **Stopped by a limit**. When a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) blocks a user at a spend limit, Code shows another card instead:
  * **Local Code sessions outside WSL**: in Claude Desktop 4.23118.0 or later, **Spend limit reached** with the gateway's message
  * **Other Code sessions**: in Claude Desktop 19.9903.0 or later, the same card with `Ask your admin for a higher limit.` in place of the gateway's message
* **`401` or `403`**: Code shows a card about credentials, sign-in, or permissions.
* **`400`**: Code shows **Invalid request**.

## Show users their limits

Users can see their own limits under **Settings > Usage**: the share used, the reset time, and the spend. They also see a notice above the message box when they come close to a limit. In Claude Desktop 20.3155.0 or later, the notice appears from these shares:

* **5-hour limit**: 90%
* **Weekly limit**: 75%
* **Spend limit**: 75%, and again from 95%

If a user is past these shares on several limits, the notice is about the limit that they're closest to. Before Claude Desktop 20.3155.0, the notice appears from 75%, and again from 95%, of any limit.

A [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) that sets a spend limit needs no further setup. On another gateway, [answer the usage request](#answer-the-usage-request). Support depends on how users authenticate:

* **[Single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md) with your identity provider, or a [credential helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md)**: requires Claude Desktop 19.56994.0 or later.
* **Sign-in that your gateway runs itself**: the notice requires Claude Desktop 19.56994.0 or later. Earlier versions show the limits under **Settings > Usage**.
* **A static API key, or the `x-api-key` auth scheme**: Claude Desktop doesn't request the limits.

### Let users request a higher spend limit

In Claude Desktop 20.10192.0 or later, users of a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) can ask for a higher limit. A user who is at or near their own weekly or monthly spend limit clicks **Request more** in the app. The button appears only if all of these are true:

* The gateway's version supports these requests
* The gateway's configuration sets `admin_groups`, and doesn't set `blocked_message`
* The user isn't a member of `admin_groups`

In Claude Desktop 20.12914.0 or later, a user can also click **Request more** when the shared budget of the user's group is used up, if the gateway's version supports that. Admins need this version too: an earlier one shows the request as one for the user's own limit, and raising that doesn't help.

The gateway sends no email about a request. Members of `admin_groups` see the number of open requests beside **Apps gateway admin** in Claude Desktop's account menu. On that page, they raise the user's limit or the group's budget, or dismiss the request. In Claude Desktop 20.10192.0 or later, the page also shows how many users a spend limit blocks now, if the gateway's version supports that. A click on the number lists those users.

### Answer the usage request

Serve `GET /api/oauth/usage` under your gateway's base URL. For a base URL of `https://llm-gateway.example.corp/claude`, the address is `https://llm-gateway.example.corp/claude/api/oauth/usage`. Claude Desktop sends the user's credential as `Authorization: Bearer`. Version 19.56994.0 or later also sends your configured headers.

Answer `200` with that user's limits:

```json theme={null}
{
  "limits": [
    {"kind": "session", "percent": 42, "resets_at": "2027-01-05T15:00:00Z"},
    {"kind": "weekly_all", "percent": 18, "resets_at": "2027-01-11T00:00:00Z"},
    {
      "kind": "spend",
      "group": "monthly",
      "percent": 54,
      "resets_at": "2027-02-01T00:00:00Z",
      "is_active": true
    }
  ],
  "extra_usage": {
    "is_enabled": true,
    "monthly_limit": 50000,
    "used_credits": 27140,
    "utilization": 54,
    "currency": "USD"
  }
}
```

* **`limits`** is required. Send one entry for each limit, and leave out the kinds that you don't have: `session` is a 5-hour limit, `weekly_all` a weekly limit, and `spend` a spend limit. For a user with no limit, send an empty list.
* **`percent`** is the share used, from 0 to 100. For `spend`, Claude Desktop takes the share from `utilization` in `extra_usage` instead.
* **`resets_at`** is an ISO 8601 time. Without one in the future, the user sees the limit on the page but gets no notice.
* **`group`** gives the period of a spend limit: `daily`, `weekly`, or `monthly`. Claude Desktop shows one spend limit, the one with `"is_active": true`.
* **`extra_usage`** holds the amounts of that spend limit. All five fields are required. `monthly_limit` and `used_credits` are the amounts times 100, whatever the period, so `50000` is \$500.00. `is_enabled` must be `true`, and `currency` is a three-letter code in capitals. If a field is missing or malformed, users don't see the spend limit.

To show no limits, answer `404`. Also answer `404` if a credential helper prints one key for several users, because each of them would see the key's limits as their own. Don't forward the request to a model provider, because its answer isn't about the user.

### When Claude Desktop requests usage

Expect a request when Claude Desktop starts, when the user returns to the app, after a limit resets, and at these times:

* **After Claude's replies**: at most once a minute when the user is at 75% or more of a limit, and at most once every five minutes otherwise
* **When the user opens Settings > Usage**: right away, then every five minutes while the page is open in the active window

## Warn users before the spend limit

To show a line of your own, use one of these places:

* **Across the top of the app window**: set the [`banner`](https://claude.com/docs/third-party/claude-desktop/configuration#banner) configuration key to show a one-line notice. If you serve configuration per user, for example from a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), each user's notice can show their own figure, such as "You have used 82% of your monthly budget."
* **Above the message box**: set up a [status line](https://claude.com/docs/third-party/claude-desktop/status-line.md). Claude Desktop runs a program that you install on the user's device and shows the line it prints.

Claude Desktop can also limit each user's tokens, separately from your gateway's budget, and warn users before they reach that limit. To set it up and check where it applies, see the [token limit keys](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemaxtokensperwindow).
