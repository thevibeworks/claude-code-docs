# How do usage and length limits work?

When working with Claude, you may encounter two different types of limits that work in distinct ways: **usage limits** and **length limits**. Understanding the difference between these can help you use Claude more effectively. For more information on your plan’s usage, refer to the following resources.

- **[Free Claude](https://support.claude.com/en/articles/8114491-getting-started-with-claude#h_57262af5ae)**

- **[Pro plan](https://support.claude.com/en/articles/8325606-what-is-the-pro-plan#h_62ccc00135)**

- **[Max plan](https://support.claude.com/en/articles/11049741-what-is-the-max-plan#h_cfd2904008)**

- **[Ultra plan](https://support.claude.com/en/articles/17728952-what-is-the-ultra-plan)**

- **[Team plan](https://support.claude.com/en/articles/9266767-what-is-the-team-plan#h_b59203dff2)**

- **[Enterprise plan](https://support.claude.com/en/articles/9797531-what-is-the-enterprise-plan#h_8294bce903)**

## What are usage limits?

Usage limits control how much you can interact with Claude over a specific time period. Think of this as your "conversation budget" that determines how many messages you can send to Claude, or how long you can work with Claude Code, before needing to wait for your limit to reset. Paid plans have two types of usage limits: a session limit that resets every five hours, and weekly limits that reset once every week.

Your usage is affected by several factors, including the length and complexity of your conversations, the features you use, which Claude model you're chatting with, and the effort level you've selected. Different subscription plans (Pro, Max, Ultra, Team, etc.) have different usage allowances, with paid plans offering higher limits.

Note that your usage of all different Claude product surfaces (claude.ai, Claude Code, Claude Desktop, Claude Duet) counts towards the same usage limit. Claude Duet's proactive work, like the morning brief and check-ins, counts toward your weekly limit but not your five-hour limit.

Learn more about **[changing model, effort, and thinking settings](https://support.claude.com/en/articles/8664678)**.

### How does the five-hour limit work?

The five-hour limit controls how much you can use Claude within a five-hour period. The period starts when you send your first message, and your limit resets in full five hours later. If you reach the limit before then, you can use Claude again once it resets.

You can see how much you've used and the time remaining under Current session in **[Settings > Usage](https://claude.ai/settings/usage)**.

Verified Ultra accounts don't have a five-hour limit. Learn more about **[verified Ultra accounts](https://support.claude.com/en/articles/17728952-what-is-the-ultra-plan#h_ff4fcea367)**.

### How do weekly limits work?

Weekly limits apply across all models, and some plans also have a separate weekly limit for Fable. Weekly limits reset at a fixed time each week that is assigned to your account. Your reset day and time stay the same regardless of when you start using Claude or when your subscription begins, and you receive your full weekly allowance each cycle. You can see your next reset time in **[Settings > Usage](https://claude.ai/settings/usage)**.

Some Team plans also have shared daily and weekly limits on the whole team's total usage. If your team reaches one, you'll continue on usage credits if they're turned on. Otherwise, you'll need to wait until the limit resets, even if you have usage left on your own limits.

### Can usage limits change?

Yes. We may adjust usage limits at our discretion to manage capacity and ensure fair access to all users. For example, we may limit your usage with weekly and monthly caps or model and feature usage. We don't guarantee uninterrupted service.

## How can I get unlimited usage?

There are a couple of different ways to increase your usage depending on your plan:

- If you're using a paid plan, including Pro, Max, Ultra, Team, or seat-based Enterprise plans, see these articles for details about purchasing usage credits:

  - **[Manage usage credits for paid Claude plans](https://support.claude.com/en/articles/12429409-)**

  - **[Manage usage credits for Team and seat-based Enterprise plans](https://support.claude.com/en/articles/12005970-)**

- If your organization has a usage-based Enterprise plan, your usage is based on consumption. See this article for additional information: **[How am I billed for my Enterprise plan?](https://support.claude.com/en/articles/11526368-how-am-i-billed-for-my-enterprise-plan)**

For strategies to maximize your message allotment, see **[Usage limit best practices](https://support.claude.com/en/articles/9797557-usage-limit-best-practices)**.

## What are length limits?

Length limits relate to Claude's context window—the amount of information Claude can work with in a single chat. Think of the context window as Claude's working memory that determines how much content it can process and remember at once.

**Note**: The context window size depends on which model you're using. On paid plans, the newest models support up to a 1M token context window, while others support 500K or 200K tokens. A portion of the context window is always reserved for Claude's response, so the longest possible conversation is slightly smaller than the full window. For the current per-model breakdown, refer to **[How large is the context window on paid Claude plans?](https://support.claude.com/en/articles/8606394-how-large-is-the-context-window-on-paid-claude-plans)**

## Automatic context management

For users with code execution enabled, Claude now automatically manages long conversations. When your conversation approaches the context window limit, Claude summarizes earlier messages to continue the conversation seamlessly. This means you can have longer, more natural conversations with fewer interruptions.

Your full chat history is preserved so Claude can reference it even after summarization. You may occasionally see that Claude is "organizing its thoughts" during long conversations—this indicates automatic context management is working.

Longer conversations that trigger automatic context management consume more of your usage limit. Try starting a new conversation if you're approaching your usage limit in a longer chat.

**Note:** **[Code execution must be enabled](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude#h_1c99382190)** for automatic context management. Rare edge cases (such as very large first messages) may still encounter context limits.

## How can I increase the size of Claude’s context window?

While you can't increase the fixed context window size for your plan, you can use these strategies to maximize available context space and optimize both your context window and usage limits:

- **Utilize projects effectively:** On paid plans, once a project's files near the context window, projects use retrieval-augmented generation (RAG), which allows Claude to work with larger amounts of information more efficiently by only loading relevant content into the context window.

- **Shorten project instructions:** Keep your project instructions concise and focused on essential information. Claude performs best when you use project instructions for general context around your project, key guidelines, and Claude's role. Reserve task-specific instructions for the chat itself.

- **Remove unused project files:** Regularly clean up files you're no longer actively using in your projects.

- **Turn thinking off:** On models that offer a thinking toggle, turn it off when you don’t need Claude’s enhanced reasoning. On models where thinking is always on, such as Claude Opus 5.5 and Sonnet 5.5, choose a lower effort level instead.

- **Lower the effort level:** Choose a lower effort level for routine tasks that don't need Claude's most thorough responses. Higher effort uses more tokens.

- **Turn off tools you don't need:** Turn off apps you've connected when a conversation doesn't need them, and ask Claude not to search the web when you don't need current information.

**Note:** Tools and connectors are token-intensive, so managing them helps both maximize your available context window and optimize your usage limits.

## Key differences

The main distinction is that usage limits control *how much* you can use Claude across all your conversations, while length limits control *how long* any single conversation can become. Usage limits are about quantity over time, while length limits are about the depth and complexity of individual conversations.

If you hit your session limit or weekly limit, you can wait for it to reset or upgrade your plan. If you upgrade, your new plan’s limits apply right away. With usage credits enabled, your work continues on usage credits instead of stopping. If you reach your weekly limit, Claude Duet's morning brief and check-ins pause until it resets, unless a Team plan admin lets them use usage credits. If you hit a length limit, you can start a new conversation or use **[features like projects](https://support.claude.com/en/articles/9517075-what-are-projects)** to work with larger amounts of information more efficiently.