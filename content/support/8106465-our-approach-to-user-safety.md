# Our Approach to User Safety

User safety is core to Anthropic’s mission of creating reliable, interpretable, and steerable AI systems. As we launch new ways for people to interact with Claude, we also expect to see new types of potential harm materialize, whether through the generation of misinformation, objectionable content, hate speech or other misuses. We are actively investing in and experimenting with additional safety features to supplement our existing model safety efforts and are working to provide helpful tools to a wide audience while also doing our best to mitigate harm. Launching new products in open beta allows us to experiment, iterate and hear your feedback. Here are some of the safety features we’ve introduced:

- Detection models that flag potentially harmful content based on our [Usage Policy](https://vault.pactsafe.io/s/9f502c93-cb5c-4571-b205-1e479da61794/legal.html#aup).

- Safety filters on prompts, which may block responses from the model when our detection models flag content as harmful.

- Enhanced safety filters, which allow us to increase the sensitivity of our detection models. We may temporarily apply enhanced safety filters to users who repeatedly violate our policies, and remove these controls after a period of no or few violations.

These features are not failsafe, and we may make mistakes through false positives or false negatives. Your feedback on these measures and how we explain them to users will play a key role in helping us improve these safety systems, and we encourage you to reach out to us at <usersafety@anthropic.com> with any feedback you may have. To learn more, [read about our core views on AI safety](https://www.anthropic.com/index/core-views-on-ai-safety).

## Checks on images

Claude also uses automated checks on images. If a check flags an image in a response, Claude stops that response and tells you. A flagged image may be a violation of our **[Usage Policy](https://www.anthropic.com/legal/aup)**. These checks can also make mistakes, so a flag doesn't always mean you did anything wrong. You can edit your message and try again, or use "Send feedback" so we can improve them. If you're blocked again, an earlier image may be the cause. Try starting a new chat without it.

These checks apply to Claude Opus 5.6 and Claude Sonnet 5.6 on individual and Team plans. To learn more, see **[Why Claude switched models in your conversation with Opus models](https://support.claude.com/en/articles/16049681)** and **[Why Claude switched models in your conversation with Sonnet models](https://support.claude.com/en/articles/17161993)**.