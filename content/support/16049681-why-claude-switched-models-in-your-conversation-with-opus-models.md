# Why Claude switched models in your conversation with Opus models

This article explains why a request might fall back on Claude Opus 5.6, Opus 5.5, or Opus 5, what happens when your conversation switches to another model, and how to manage automatic switching.

## Why some requests get blocked

Claude Opus 5.6, Opus 5.5, and Opus 5 are more capable than Claude Opus 4.8 in many areas. We've set their safeguards in line with those capability gains.

Most requests sent to Opus 5.6, Opus 5.5, or Opus 5 won’t encounter fallback safety interventions. A narrow set of higher-risk requests either fall back to a less capable model or are blocked directly, so we can keep supporting everyday work while limiting the risk of misuse. We continue working to refine these safeguards so they block fewer legitimate requests. That includes fine-tuning our classifiers to reduce false positives and factoring in a range of account trust signals. Your feedback helps guide this work.

## What requests may fall back or get blocked

Claude Opus 5.6, Opus 5.5, and Opus 5 run automated safety checks, or classifiers, on every user request. The checks also review everything the model reads, not just your latest message. This includes memory, content from connectors, web search results, and files, so a fallback can be triggered by content you didn't type.

Fallbacks and blocks work differently depending on the type of classifier triggered: cybersecurity, biology, frontier LLM development, cryptanalysis, visual content, or distillation.

### Cybersecurity

Opus 5.6, Opus 5.5, or Opus 5 may fall back to Opus 4.8 when our cyber classifiers flag potentially higher-risk offensive cybersecurity requests, such as:

- Exploit generation

- Binary-based vulnerability scanning

- Penetration testing

You can still use Opus 5.6, Opus 5.5, and Opus 5 for secure coding, including scanning source code for vulnerabilities, triaging security issues, and building secure code.

### Biology

While Claude Opus 5 improves on Opus 4.8 in biology, it’s not as capable as Fable 5 at real world long-horizon tasks for novel research discoveries that could lead to significant risk. As a result, Opus 5 doesn't fall back on biology, chemistry, or life-sciences questions. It uses similar safeguards for these topics as Opus 4.8.

Opus 5.5 has similar safety classifiers to Claude Fable 5 for biology due to increases in capabilities over Opus 5. These classifiers cause Claude to fall back from Opus 5.5 to Opus 5 when you submit dual-use requests in areas like virology, toxicology, and molecular design. You can still use Opus 5.5 for everyday health and educational questions, including interpreting lab results, understanding symptoms, and learning about biology.

Opus 5.6 also has safety classifiers for biology. They cause Claude to fall back from Opus 5.6 to Opus 5 when you submit dual-use requests in areas like virology, toxicology, and molecular design. ​​You can still use Opus 5.6 for everyday health and educational questions, but our safeguards may sometimes flag harmless ones.

### Frontier LLM development (Opus 5.6 and Opus 5.5 only)

Opus 5.5 has classifiers similar to Fable models for a small set of capabilities related to the development of frontier LLMs, such as kernel development for certain ML accelerators. They shouldn't impact the vast majority of traditional AI or ML development, research, or general coding. These classifiers cause Claude to fall back from Opus 5.5 to Opus 5.

Opus 5.6 also has classifiers for requests that may involve work that could speed up frontier AI development, such as pretraining research. These requests fall back from Opus 5.6 to Opus 5.5. This shouldn't affect agentic coding or traditional AI and machine learning research.

**Note:** These frontier LLM development classifiers apply only to Opus 5.6 and Opus 5.5. Opus 5 doesn't fall back on frontier LLM development questions.

### Cryptanalysis

Research aimed at finding new and improved ways to break widely used cryptography in real-world systems, such as attacks on today's standard algorithms, their post-quantum replacements, or secure communication protocols. The safeguards may sometimes block legitimate work, especially in mathematical domains of computational complexity theory, number theory, or other areas that sometimes intersect with cryptography, as well as the design of new cryptography (Opus 5.6 and Opus 5.5 only. Opus 5.6 usually falls back to Opus 5.5, and Opus 5.5 falls back to Opus 5).

Opus 5.6 covers more cryptanalysis requests than Opus 5.5, so you may see more blocks in these areas. Its classifiers also flag most research in cryptography, number theory, complexity theory, and quantum algorithms, and some in related fields like algebraic geometry and combinatorics. Math coursework, applied math, and routine cryptography engineering should work as usual.

### Visual content (Opus 5.6 only)

Opus 5.6 has classifiers that check images and other visuals in Claude's responses. They block harmful images, such as adult content and content that endangers children. Visual content blocks don't fall back to another model. Claude stops the response, and you can edit your message and try something else. If you're blocked again, an earlier image may be the cause. Try starting a new chat without it.

These checks sometimes flag harmless images. They apply in Claude, Claude Cowork, and Claude Code on individual and Team plans.

### Distillation

Opus 5.6, Opus 5.5, and Opus 5 have classifiers that detect and directly block attempts to extract the model's internal reasoning. Distillation blocks don't fall back to another model, and the request is blocked outright.

Examples of blocked requests include prompts that ask Claude to repeat its reasoning verbatim or write its full chain of thought to an external output. You can still ask Claude to explain its reasoning, teach you a concept, or walk through a code review. Conversational requests like "why did you do that?" aren't affected.

## What happens after a fallback

Automatic model switching is active by default. When your request falls back, Claude re-runs your blocked request on a less capable model in the same conversation. When Claude switches models in your main conversation, you'll see a notice, and the response is labeled with the model that answered.

After the switch, the model picker stays on the less capable model for the rest of the conversation. You can switch back to Opus 5.6, Opus 5.5, or Opus 5 anytime from the model picker.

**Note:** If you switch back to Opus 5.6, Opus 5.5, or Opus 5 after an automatic model switch, the same safeguards may cause Claude to fall back again if your original request is still part of the conversation. Editing your previous message before retrying often helps.

## If the fallback request is also blocked

The fallback model has its own safety systems. If your request is also blocked on that model, you can edit your message and retry.

For cybersecurity specifically, if your use case has a legitimate defensive purpose and is affected by these safeguards, you can apply for the Cyber Verification Program (CVP). Learn more about **[real-time cyber safeguards on Claude Opus and Sonnet](https://support.claude.com/en/articles/14604842-real-time-cyber-safeguards-on-claude-opus-and-sonnet)**.

For biology, if your organization does legitimate life sciences research and is affected by these safeguards, you can apply for the Life Sciences Verification Program (LSVP). The LSVP gives verified life sciences organizations access to Claude's most capable models for internal research and development. Learn more in our blog: **[Introducing the Life Sciences Verification Program](https://www.anthropic.com/news/life-sciences-verification-program)**.

**Note:** Claude Opus 5 is compatible with Zero Data Retention (ZDR). Claude Opus 5.6 requires 30-day data retention by default. Eligible enterprises can use it with ZDR for their own internal use and for products whose users can't prompt Claude. Learn more in **[Covered Models](https://support.claude.com/en/articles/15425695)**.

## Manage automatic model switching

Automatic switching is enabled by default the first time you select Claude Opus 5.6, Opus 5.5, or Opus 5. It stays on by default, and you can turn it off anytime:

1. Go to **[Settings > Capabilities](https://claude.ai/settings/capabilities)** (or **Config > MODEL & OUTPUT** in Claude Code).

2. Toggle **Switch models when a message is flagged** off.

With automatic model switching off, a request that falls back pauses the conversation instead of switching models. You can then:

- Edit your message and retry on Opus 5.6, Opus 5.5, or Opus 5

- Send the same message to a less capable model manually

## Usage and billing

How a request that falls back is billed depends on when the block happens and which classifier triggered it:

- **Blocked before Claude responds:** To disrupt coordinated attacks on our safeguards, refusals that arrive before any output are billed when they stop or fall back due to biology, distillation, or frontier LLM development safety classifiers. These are the categories where our false positive rates are lowest, as of September 2026. Requests blocked before any output in other categories are not charged.

- **Blocked after Claude starts responding:** If a request is blocked midstream, the input tokens and those streamed before the block are charged at the rates of the model that produced them.

- **Fallback requests:** If you are opted into automatic model switching, and the conversation switches to another model after a block, the fallback response is charged separately, at the responding model’s rates. We provide a credit to compensate for the cache miss of the fallback request.

Learn more about **[refusals and fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#how-refusals-are-billed)**.

## Give feedback

If your request is blocked but seems unrelated to one of the classifiers listed above, or if your legitimate security work keeps falling back, let us know. Use "Send feedback" to report it. Reports of incorrectly blocked requests help us narrow and improve these safeguards.

## Where automatic model switching applies

Automatic model switching works the same way everywhere you can use Claude Opus 5.6, Opus 5.5, or Opus 5:

- Claude on the web

- Claude Mobile

- Claude Desktop

- Claude Cowork

- Claude Code

- Claude Design

- Claude for Microsoft 365

- Claude Tag

- Claude Science

**Important:** If you're using the Claude API, model switching works differently. Automatic switching isn't active by default, and API customers must opt into and configure the fallbacks. Until fallbacks are configured, the model will return a 200 response with a stop reason on the API. See the **[developer documentation](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback)** for details.

Read our blog to learn more about **[Claude Opus 5.6](https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6)**, **[Claude Opus 5.5](https://www.anthropic.com/claude-opus-5-5)**, and **[Claude Opus 5](https://www.anthropic.com/news/claude-opus-5)**.

Our safeguards are built to match the capabilities of a model. For how safeguards work on Claude Fable models, see **[Why Claude switched models in your conversation with Fable models](https://support.claude.com/en/articles/15363606)**.