---
title: Documentation
url: https://platform.claude.com/docs/en/home
description: Claude API documentation
---

<HomePage>
  <HomeHero
    eyebrow="Claude Platform"
    title="Start building
with Claude"
    subtitle="Everything you need to integrate Claude into your applications. From first API call to production."
  >
    <HomeQuickChip icon="Play" href="https://platform.claude.com/docs/en/get-started">
      Quickstart
    </HomeQuickChip>

    <HomeQuickChip icon="Key" href="https://platform.claude.com/settings/keys">
      Get API key in Claude Console
    </HomeQuickChip>

    <HomeQuickChip icon="CodeBrackets" href="https://platform.claude.com/docs/en/api/overview">
      API reference
    </HomeQuickChip>

    ```python Python
    import anthropic

    client = anthropic.Anthropic()

    message = client.messages.create(
        model="claude-opus-5-5",
        max_tokens=1024,
        messages=[
            {
                "role": "user",
                "content": "Hello, Claude",
            }
        ],
    )
    for block in message.content:
        if block.type == "text":
            print(block.text)
    ```

    ```typescript TypeScript
    import Anthropic from "@anthropic-ai/sdk";

    const client = new Anthropic();

    const msg = await client.messages.create({
      model: "claude-opus-5-5",
      max_tokens: 1024,
      messages: [
        {
          role: "user",
          content: "Hello, Claude"
        }
      ]
    });
    for (const block of msg.content) {
      if (block.type === "text") {
        console.log(block.text);
      }
    }
    ```

    ```go Go
    import "github.com/anthropics/anthropic-sdk-go/v2"

    client := anthropic.NewClient()
    msg, _ := client.Messages.New(
      context.TODO(),
      anthropic.MessageNewParams{
        Model:     anthropic.ModelClaudeOpus5_5,
        MaxTokens: 1024,
        Messages: []anthropic.MessageParam{
          anthropic.NewUserMessage(
            anthropic.NewTextBlock("Hello, Claude"),
          ),
        },
      },
    )
    for _, block := range msg.Content {
      if textBlock, ok := block.AsAny().(anthropic.TextBlock); ok {
        fmt.Println(textBlock.Text)
      }
    }
    ```

    ```java Java
    import com.anthropic.client.okhttp.AnthropicOkHttpClient;

    var client = AnthropicOkHttpClient
      .fromEnv();

    var msg = client.messages().create(
      MessageCreateParams.builder()
        .model(Model.CLAUDE_OPUS_5_5)
        .maxTokens(1024)
        .addUserMessage("Hello, Claude")
        .build()
    );
    for (var block : msg.content()) {
      block.text().ifPresent(
        textBlock -> System.out.println(textBlock.text()));
    }
    ```

    ```ruby Ruby
    require "anthropic"

    client = Anthropic::Client.new

    msg = client.messages.create(
      model: "claude-opus-5-5",
      max_tokens: 1024,
      messages: [{
        role: "user",
        content: "Hello, Claude"
      }]
    )
    msg.content.each do |block|
      puts block.text if block.type == :text
    end
    ```

    ```php PHP
    use Anthropic\Client;

    $client = new Client();

    $message = $client->messages->create(
      model: "claude-opus-5-5",
      maxTokens: 1024,
      messages: [['role' => 'user',
        'content' => 'Hello, Claude']],
    );
    foreach ($message->content as $block) {
      if ($block->type === 'text') {
        echo $block->text, PHP_EOL;
      }
    }
    ```

    ```csharp C#
    using Anthropic;

    var client = new AnthropicClient();

    var msg = await client.Messages
      .Create(new() {
        Model = Model.ClaudeOpus5_5,
        MaxTokens = 1024,
        Messages = [new UserMessageParam {
          Content = "Hello, Claude"
        }]
      });
    foreach (var block in msg.Content)
    {
      if (block.TryPickText(out var textBlock))
      {
        Console.WriteLine(textBlock.Text);
      }
    }
    ```

    ```bash cURL
    curl https://api.anthropic.com/v1/messages \
      -H "content-type: application/json" \
      -H "x-api-key: $ANTHROPIC_API_KEY" \
      -H "anthropic-version: 2026-10-21" \
      -d '{
        "model": "claude-opus-5-5",
        "max_tokens": 1024,
        "messages": [{
          "role": "user",
          "content": "Hello, Claude"
        }]
      }'
    ```

    ```bash CLI
    ant messages create \
      --model claude-opus-5-5 \
      --max-tokens 1024 \
      --message '{
        role: user,
        content: "Hello, Claude"
      }'
    ```
  </HomeHero>

  <HomeSection>
    <HomeSectionHeader label="Platform" title="Choose how you build" description="Pick the developer surface that matches your approach, and the infrastructure that fits your stack." />

    <HomePlatformCards>
      <HomePlatformCard title="Messages" description="Direct model access. You construct every turn, manage conversation state, and write your own tool loop." pictogram="code-terminal">
        <HomeCardLink icon="play" href="https://platform.claude.com/docs/en/get-started">
          Quickstart
        </HomeCardLink>

        <HomeCardLink icon="book" href="https://platform.claude.com/docs/en/api/messages/create">
          API reference
        </HomeCardLink>

        <HomeCardLink icon="code-brackets" href="https://platform.claude.com/docs/en/cli-sdks-libraries/overview">
          Client SDKs
        </HomeCardLink>
      </HomePlatformCard>

      <HomePlatformCard title="Managed Agents" description="Fully managed agent infrastructure. Deploy and manage autonomous agents in stateful sessions with persistent event history." pictogram="clouds">
        <HomeCardLink icon="play" href="https://platform.claude.com/docs/en/managed-agents/quickstart">
          Quickstart
        </HomeCardLink>

        <HomeCardLink icon="book" href="https://platform.claude.com/docs/en/api/beta/sessions">
          API reference
        </HomeCardLink>

        <HomeCardLink icon="brain" href="https://platform.claude.com/docs/en/managed-agents/agent-setup">
          Define your agent
        </HomeCardLink>
      </HomePlatformCard>
    </HomePlatformCards>

    <HomePartnerLinks label="Claude is also available on these cloud platforms:">
      <HomeCloudPartnerLink icon="cloud" href="https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock">
        Amazon Bedrock
      </HomeCloudPartnerLink>

      <HomeCloudPartnerLink icon="cloud" href="https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/overview">
        Google Cloud
      </HomeCloudPartnerLink>

      <HomeCloudPartnerLink icon="cloud" href="https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry">
        Microsoft Foundry
      </HomeCloudPartnerLink>
    </HomePartnerLinks>
  </HomeSection>

  <HomeSection>
    <HomeSectionHeader label="Developer journey" title="From idea to production" description="Follow the lifecycle or jump to what you need." />

    <HomeJourney>
      <HomeJourneyTab label="Messages">
        <HomeJourneyStep title="Get started">
          <HomeJourneyLink icon="play" href="https://platform.claude.com/docs/en/get-started">
            Quickstart
          </HomeJourneyLink>

          <HomeJourneyLink icon="lock" href="https://platform.claude.com/docs/en/manage-claude/authentication">
            Connect to the API
          </HomeJourneyLink>

          <HomeJourneyLink icon="settings" href="https://platform.claude.com/docs/en/models/overview">
            Choose a model
          </HomeJourneyLink>

          <HomeJourneyLink icon="code-brackets" href="https://platform.claude.com/docs/en/cli-sdks-libraries/overview">
            Install an SDK
          </HomeJourneyLink>

          <HomeJourneyLink icon="message" href="https://platform.claude.com/playground">
            Try the API in Console playground
          </HomeJourneyLink>
        </HomeJourneyStep>

        <HomeJourneyStep title="Build">
          <HomeJourneyLink icon="message" href="https://platform.claude.com/docs/en/api/messages/create">
            Messages API
          </HomeJourneyLink>

          <HomeJourneyLink icon="brain" href="https://platform.claude.com/docs/en/build-with-claude/thinking">
            Thinking
          </HomeJourneyLink>

          <HomeJourneyLink icon="image" href="https://platform.claude.com/docs/en/build-with-claude/vision">
            Vision
          </HomeJourneyLink>

          <HomeJourneyLink icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview">
            Tool use
          </HomeJourneyLink>

          <HomeJourneyLink icon="compass" href="https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool">
            Web search
          </HomeJourneyLink>

          <HomeJourneyLink icon="code" href="https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool">
            Code execution
          </HomeJourneyLink>

          <HomeJourneyLink icon="database" href="https://platform.claude.com/docs/en/build-with-claude/structured-outputs">
            Structured outputs
          </HomeJourneyLink>

          <HomeJourneyLink icon="lightning" href="https://platform.claude.com/docs/en/build-with-claude/prompt-caching">
            Prompt caching
          </HomeJourneyLink>

          <HomeJourneyLink icon="wifi-high" href="https://platform.claude.com/docs/en/build-with-claude/streaming">
            Streaming
          </HomeJourneyLink>
        </HomeJourneyStep>

        <HomeJourneyStep title="Evaluate and ship">
          <HomeJourneyLink icon="lightbulb" href="https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/overview">
            Prompting best practices
          </HomeJourneyLink>

          <HomeJourneyLink icon="chart" href="https://platform.claude.com/docs/en/test-and-evaluate/develop-tests">
            Run evals
          </HomeJourneyLink>

          <HomeJourneyLink icon="stack" href="https://platform.claude.com/docs/en/build-with-claude/batch-processing">
            Batch testing
          </HomeJourneyLink>

          <HomeJourneyLink icon="verified" href="https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/increase-consistency">
            Safety and guardrails
          </HomeJourneyLink>

          <HomeJourneyLink icon="bolt" href="https://platform.claude.com/docs/en/api/rate-limits">
            Rate limits and errors
          </HomeJourneyLink>

          <HomeJourneyLink icon="calculator" href="https://platform.claude.com/docs/en/about-claude/pricing">
            Cost optimization
          </HomeJourneyLink>
        </HomeJourneyStep>

        <HomeJourneyStep title="Operate">
          <HomeJourneyLink icon="settings" href="https://platform.claude.com/docs/en/manage-claude/administering-claude">
            Administering Claude
          </HomeJourneyLink>

          <HomeJourneyLink icon="lock" href="https://platform.claude.com/settings/keys">
            API keys in Claude Console
          </HomeJourneyLink>

          <HomeJourneyLink icon="chart" href="https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api">
            Usage monitoring
          </HomeJourneyLink>

          <HomeJourneyLink icon="settings" href="https://platform.claude.com/docs/en/about-claude/models/migration-guide">
            Model migration
          </HomeJourneyLink>
        </HomeJourneyStep>
      </HomeJourneyTab>

      <HomeJourneyTab label="Managed Agents">
        <HomeJourneyStep title="Get started">
          <HomeJourneyLink icon="play" href="https://platform.claude.com/docs/en/managed-agents/quickstart">
            Quickstart
          </HomeJourneyLink>

          <HomeJourneyLink icon="lock" href="https://platform.claude.com/docs/en/manage-claude/authentication">
            Connect to the API
          </HomeJourneyLink>

          <HomeJourneyLink icon="message" href="https://platform.claude.com/docs/en/managed-agents/onboarding">
            Build in Console
          </HomeJourneyLink>
        </HomeJourneyStep>

        <HomeJourneyStep title="Define your agent">
          <HomeJourneyLink icon="brain" href="https://platform.claude.com/docs/en/managed-agents/agent-setup">
            Agent setup
          </HomeJourneyLink>

          <HomeJourneyLink icon="tool" href="https://platform.claude.com/docs/en/managed-agents/tools">
            Tools
          </HomeJourneyLink>

          <HomeJourneyLink icon="lock" href="https://platform.claude.com/docs/en/managed-agents/permission-policies">
            Tool permissions
          </HomeJourneyLink>
        </HomeJourneyStep>

        <HomeJourneyStep title="Run sessions">
          <HomeJourneyLink icon="wifi-high" href="https://platform.claude.com/docs/en/managed-agents/events-and-streaming">
            Streaming and events
          </HomeJourneyLink>

          <HomeJourneyLink icon="code-brackets" href="https://platform.claude.com/docs/en/api/beta/sessions">
            Sessions API reference
          </HomeJourneyLink>
        </HomeJourneyStep>

        <HomeJourneyStep title="Operate">
          <HomeJourneyLink icon="settings" href="https://platform.claude.com/docs/en/manage-claude/administering-claude">
            Administering Claude
          </HomeJourneyLink>

          <HomeJourneyLink icon="lock" href="https://platform.claude.com/settings/keys">
            API keys in Claude Console
          </HomeJourneyLink>

          <HomeJourneyLink icon="chart" href="https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api">
            Usage monitoring
          </HomeJourneyLink>
        </HomeJourneyStep>
      </HomeJourneyTab>
    </HomeJourney>
  </HomeSection>

  <HomeSection>
    <HomeSectionHeader label="Models" title="The Claude model family" description="Choose the right model for your use case." />

    * [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview) (`claude-fable-5-2`) — New — *For demanding reasoning and long-horizon agentic work* — Most capable · Research · Multi-day tasks
    * [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview) (`claude-opus-5-5`) — New — *For long-running agentic coding and knowledge work* — Complex projects · Agents · Coding
    * [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview) (`claude-sonnet-5-5`) — New — *The best combination of speed and intelligence* — Everyday tasks · Writing · Cost-efficient
    * [Claude Haiku 5.5](https://platform.claude.com/docs/en/models/haiku-5-5/overview) (`claude-haiku-5-5`) — New — *For high-volume, latency-sensitive tasks such as classification, extraction, and routing* — Fastest · Lowest cost · High volume
  </HomeSection>

  <HomeSection last>
    <HomeSectionHeader label="Resources" title="Keep learning" />

    <CardGroup cols={3}>
      <Card icon="graduation-cap" title="Courses" href="https://academy.claude.com/courses">
        Interactive courses to master Claude.
      </Card>

      <Card icon="book" title="Claude Cookbook" href="https://platform.claude.com/cookbook">
        Code samples and patterns.
      </Card>

      <Card icon="play" title="Quickstarts" href="https://github.com/anthropics/claude-quickstarts">
        Deployable starter apps.
      </Card>

      <Card icon="star" title="What’s new" href="https://platform.claude.com/docs/en/release-notes/overview">
        Latest features and updates.
      </Card>

      <Card icon="terminal" title="Claude Code" href="https://code.claude.com/docs">
        An agentic coding assistant in your terminal.
      </Card>
    </CardGroup>
  </HomeSection>
</HomePage>
