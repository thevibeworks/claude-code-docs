---
title: Refusals and fallback examples
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples
description: See refusal handling and fallback in use, with a sample and its result.
---

<CardGroup cols={2}>
  <Card title="Retrying a refused request on another model" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model">
    Detect a refusal in your own code, send the request to a second model, and keep the conversation there.
  </Card>

  <Card title="Streaming a response with server-side fallback" icon="lightning" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/streaming-a-response-with-server-side-fallback">
    Show text as it streams, mark the point where another model takes over, and find the model that answered.
  </Card>

  <Card title="Recovering from a rejected fallback credit retry" icon="scales" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/recovering-from-a-rejected-fallback-credit-retry">
    Step down through simpler retries when the API rejects a credit token, without running server tools twice.
  </Card>

  <Card title="Retrying refused batch requests" icon="stack" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-refused-batch-requests">
    Find the refused requests in a batch’s results and send them to another model in a second batch.
  </Card>

  <Card title="Classifier fallback and billing for Claude Fable 5" icon="book" href="https://platform.claude.com/cookbook/fable-5-fallback-billing-guide">
    Detect a refused request and fall back to another model, on the server or in the SDK.
  </Card>
</CardGroup>
