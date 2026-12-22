---
title: Models
url: https://platform.claude.com/docs/en/api/java/models
---

# Models

## List Models

`ModelListPage models().list(params = ModelListParams.none(), requestOptions = RequestOptions.none())`

**GET** `/v1/models`

List available models.

The Models API response can be used to determine which models are available for use in the API. More recently released models are listed first.

### Parameters

- `ModelListParams params`

  - `Optional<String> afterId` (query parameter)

    ID of the object to use as a cursor for pagination. When provided, returns the page of results immediately after this object.

  - `Optional<String> beforeId` (query parameter)

    ID of the object to use as a cursor for pagination. When provided, returns the page of results immediately before this object.

  - `Optional<List<Lifecycle>> lifecycle` (query parameter)

    Filter the list to models in any of the given lifecycle stages (`active`, `deprecated`, or `retired`). Up to 3 values. When omitted, the list contains the `active` and `deprecated` models; `retired` models appear only when `retired` is requested explicitly.

    maxItems: 3

    - `ACTIVE("active")`

    - `DEPRECATED("deprecated")`

    - `RETIRED("retired")`

  - `Optional<Long> limit` (query parameter)

    Number of items to return per page.

    Defaults to `20`. Ranges from `1` to `1000`.

    minimum: 1, maximum: 1000

  - `Optional<String> workspaceId` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class ModelInfo`

  - `JsonValue type = "model"`

    Object type.

    For Models, this is always `"model"`.

  - `String id`

    Unique model identifier.

  - `Optional<ModelCapabilities> capabilities`

    Object mapping capability names to their support details. Keys are always present for all known capabilities.

    - `CapabilitySupport asyncTools`

      Whether the model accepts async tools: the `wait_20261101` tool, a `tool_result` whose `status` is `running`, and later results for the same tool call. When `supported` is false, a request that uses any of them gets a 400 from this model.

      - `boolean supported`

        Whether this capability is supported by the model.

    - `CapabilitySupport batch`

      Whether the model supports the Batch API.

    - `CapabilitySupport citations`

      Whether the model supports citation generation.

    - `CapabilitySupport codeExecution`

      Whether code that the model runs in the code execution tool can call the request's other tools, as in programmatic tool calling and dynamic filtering for web search and web fetch. Support for the code execution tool itself is in `server_tools.code_execution`.

    - `ContextManagementCapability contextManagement`

      Context management support and available strategies.

      - `Optional<CapabilitySupport> clearThinking20251015`

        Whether the clear_thinking_20251015 strategy is supported.

      - `Optional<CapabilitySupport> clearToolUses20250919`

        Whether the clear_tool_uses_20250919 strategy is supported.

      - `Optional<CapabilitySupport> compact20260112`

        Whether the compact_20260112 strategy is supported.

      - `boolean supported`

        Whether this capability is supported by the model.

    - `EffortCapability effort`

      Effort (reasoning_effort) support and available levels.

      - `CapabilitySupport high`

        Whether the model supports high effort level.

      - `CapabilitySupport low`

        Whether the model supports low effort level.

      - `CapabilitySupport max`

        Whether the model supports max effort level.

      - `CapabilitySupport medium`

        Whether the model supports medium effort level.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `Optional<CapabilitySupport> xhigh`

        Whether the model supports xhigh effort level.

    - `CapabilitySupport imageInput`

      Whether the model accepts image content blocks.

    - `CapabilitySupport pdfInput`

      Whether the model accepts PDF content blocks.

    - `ServerToolsCapability serverTools`

      Whether this model supports the web search and code execution server tools. `supported` is true when the model supports at least one of the tools. A supported tool can still be rejected for your organization, for example when an admin has turned web search off.

      - `CapabilitySupport codeExecution`

        Whether the model supports the code execution tool: true when the model supports at least one version of the tool, not necessarily every version.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `CapabilitySupport webSearch`

        Whether the model supports the web search tool: true when the model supports at least one version of the tool, not necessarily every version.

    - `CapabilitySupport structuredOutputs`

      Whether the model supports structured output / JSON mode / strict tool schemas.

    - `ThinkingCapability thinking`

      Thinking capability and supported type configurations.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `ThinkingTypes types`

        Supported thinking type configurations.

        - `CapabilitySupport adaptive`

          Whether the model accepts thinking with type 'adaptive' (the model decides whether and how much to think).

        - `CapabilitySupport betweenTools`

          Whether the model accepts thinking with type 'between_tools' (thinking turned off, and any short progress updates the model writes between tool calls come back as thinking blocks). False exactly when a request that sends it gets a 400 from this model. A request that sends 'between_tools' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

        - `CapabilitySupport disabled`

          Whether the model accepts thinking with type 'disabled' (thinking turned off). False exactly when a request that sends it gets a 400 from this model. True on a model that does not support thinking. A request that sends 'disabled' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

        - `CapabilitySupport enabled`

          Whether the model accepts thinking with type 'enabled' (extended thinking with a caller-set `budget_tokens`).

  - `OffsetDateTime createdAt`

    RFC 3339 datetime string representing the time at which the model was released. May be set to an epoch value if the release date is unknown.

    format: date-time

  - `Optional<OffsetDateTime> deprecatedAt`

    RFC 3339 datetime string representing the time of the model's most recent deprecation. Populated for `deprecated` and `retired` models; `null` while the model is `active`.

    format: date-time

  - `String displayName`

    A human-readable name for the model.

  - `Lifecycle lifecycle`

    The model's current lifecycle stage.

    - `active`: The model is available for use, open to new adopters, and not scheduled for retirement.
    - `deprecated`: The model remains callable for organizations with existing access, but is headed for retirement and closed to new adopters.
    - `retired`: The model is no longer available for use; inference requests naming it fail. It remains in the catalogue as the historical record of its retirement.

    - `ACTIVE("active")`

    - `DEPRECATED("deprecated")`

    - `RETIRED("retired")`

  - `Optional<ModelLine> line`

    The model line this model belongs to, such as `opus` for both Claude Opus 4.5 and Claude Opus 4.6. More lines may be added. `null` when the model belongs to no line; do not infer a line from the `id`.

    - `HAIKU("haiku")`

    - `SONNET("sonnet")`

    - `OPUS("opus")`

    - `FABLE("fable")`

    - `MYTHOS("mythos")`

  - `Optional<Long> maxInputTokens`

    Maximum input context window size in tokens for this model.

  - `Optional<Long> maxTokens`

    Maximum value for the `max_tokens` parameter when using this model.

  - `Optional<OffsetDateTime> retiresAt`

    RFC 3339 datetime string representing the model's currently scheduled retirement date. The schedule can be revised until retirement occurs; `null` while the model is `active` or while no retirement is scheduled. A past date on a `deprecated` model means retirement is overdue, not that it has occurred: `lifecycle` is the retirement signal.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.models.ModelListPage;
import com.anthropic.models.models.ModelListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        ModelListPage page = client.models().list();
    }
}
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "claude-opus-5-5",
      "capabilities": {
        "async_tools": {
          "supported": true
        },
        "batch": {
          "supported": true
        },
        "citations": {
          "supported": true
        },
        "code_execution": {
          "supported": true
        },
        "context_management": {
          "clear_thinking_20251015": {
            "supported": true
          },
          "clear_tool_uses_20250919": {
            "supported": true
          },
          "compact_20260112": {
            "supported": true
          },
          "supported": true
        },
        "effort": {
          "high": {
            "supported": true
          },
          "low": {
            "supported": true
          },
          "max": {
            "supported": true
          },
          "medium": {
            "supported": true
          },
          "supported": true,
          "xhigh": {
            "supported": true
          }
        },
        "image_input": {
          "supported": true
        },
        "pdf_input": {
          "supported": true
        },
        "server_tools": {
          "code_execution": {
            "supported": true
          },
          "supported": true,
          "web_search": {
            "supported": true
          }
        },
        "structured_outputs": {
          "supported": true
        },
        "thinking": {
          "supported": true,
          "types": {
            "adaptive": {
              "supported": true
            },
            "between_tools": {
              "supported": true
            },
            "disabled": {
              "supported": true
            },
            "enabled": {
              "supported": true
            }
          }
        }
      },
      "created_at": "2026-09-21T00:00:00Z",
      "deprecated_at": "2019-12-27T18:11:19.117Z",
      "display_name": "Claude Opus 5.5",
      "lifecycle": "active",
      "line": "opus",
      "max_input_tokens": 0,
      "max_tokens": 0,
      "retires_at": "2019-12-27T18:11:19.117Z",
      "type": "model"
    }
  ],
  "first_id": "first_id",
  "has_more": true,
  "last_id": "last_id"
}
```

### Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.models.ModelListPage;
import com.anthropic.models.models.ModelListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        ModelListPage page = client.models().list();
    }
}
```

### Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.models.ModelListPage;
import com.anthropic.models.models.ModelListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        ModelListPage page = client.models().list();
    }
}
```

## Get a Model

`ModelInfo models().retrieve(params = ModelRetrieveParams.none(), requestOptions = RequestOptions.none())`

**GET** `/v1/models/{model_id}`

Get a specific model.

The Models API response can be used to determine information about a specific model or resolve a model alias to a model ID.

### Parameters

- `ModelRetrieveParams params`

  - `Optional<String> modelId` (path parameter)

    Model identifier or alias.

  - `Optional<String> workspaceId` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class ModelInfo`

  - `JsonValue type = "model"`

    Object type.

    For Models, this is always `"model"`.

  - `String id`

    Unique model identifier.

  - `Optional<ModelCapabilities> capabilities`

    Object mapping capability names to their support details. Keys are always present for all known capabilities.

    - `CapabilitySupport asyncTools`

      Whether the model accepts async tools: the `wait_20261101` tool, a `tool_result` whose `status` is `running`, and later results for the same tool call. When `supported` is false, a request that uses any of them gets a 400 from this model.

      - `boolean supported`

        Whether this capability is supported by the model.

    - `CapabilitySupport batch`

      Whether the model supports the Batch API.

    - `CapabilitySupport citations`

      Whether the model supports citation generation.

    - `CapabilitySupport codeExecution`

      Whether code that the model runs in the code execution tool can call the request's other tools, as in programmatic tool calling and dynamic filtering for web search and web fetch. Support for the code execution tool itself is in `server_tools.code_execution`.

    - `ContextManagementCapability contextManagement`

      Context management support and available strategies.

      - `Optional<CapabilitySupport> clearThinking20251015`

        Whether the clear_thinking_20251015 strategy is supported.

      - `Optional<CapabilitySupport> clearToolUses20250919`

        Whether the clear_tool_uses_20250919 strategy is supported.

      - `Optional<CapabilitySupport> compact20260112`

        Whether the compact_20260112 strategy is supported.

      - `boolean supported`

        Whether this capability is supported by the model.

    - `EffortCapability effort`

      Effort (reasoning_effort) support and available levels.

      - `CapabilitySupport high`

        Whether the model supports high effort level.

      - `CapabilitySupport low`

        Whether the model supports low effort level.

      - `CapabilitySupport max`

        Whether the model supports max effort level.

      - `CapabilitySupport medium`

        Whether the model supports medium effort level.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `Optional<CapabilitySupport> xhigh`

        Whether the model supports xhigh effort level.

    - `CapabilitySupport imageInput`

      Whether the model accepts image content blocks.

    - `CapabilitySupport pdfInput`

      Whether the model accepts PDF content blocks.

    - `ServerToolsCapability serverTools`

      Whether this model supports the web search and code execution server tools. `supported` is true when the model supports at least one of the tools. A supported tool can still be rejected for your organization, for example when an admin has turned web search off.

      - `CapabilitySupport codeExecution`

        Whether the model supports the code execution tool: true when the model supports at least one version of the tool, not necessarily every version.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `CapabilitySupport webSearch`

        Whether the model supports the web search tool: true when the model supports at least one version of the tool, not necessarily every version.

    - `CapabilitySupport structuredOutputs`

      Whether the model supports structured output / JSON mode / strict tool schemas.

    - `ThinkingCapability thinking`

      Thinking capability and supported type configurations.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `ThinkingTypes types`

        Supported thinking type configurations.

        - `CapabilitySupport adaptive`

          Whether the model accepts thinking with type 'adaptive' (the model decides whether and how much to think).

        - `CapabilitySupport betweenTools`

          Whether the model accepts thinking with type 'between_tools' (thinking turned off, and any short progress updates the model writes between tool calls come back as thinking blocks). False exactly when a request that sends it gets a 400 from this model. A request that sends 'between_tools' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

        - `CapabilitySupport disabled`

          Whether the model accepts thinking with type 'disabled' (thinking turned off). False exactly when a request that sends it gets a 400 from this model. True on a model that does not support thinking. A request that sends 'disabled' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

        - `CapabilitySupport enabled`

          Whether the model accepts thinking with type 'enabled' (extended thinking with a caller-set `budget_tokens`).

  - `OffsetDateTime createdAt`

    RFC 3339 datetime string representing the time at which the model was released. May be set to an epoch value if the release date is unknown.

    format: date-time

  - `Optional<OffsetDateTime> deprecatedAt`

    RFC 3339 datetime string representing the time of the model's most recent deprecation. Populated for `deprecated` and `retired` models; `null` while the model is `active`.

    format: date-time

  - `String displayName`

    A human-readable name for the model.

  - `Lifecycle lifecycle`

    The model's current lifecycle stage.

    - `active`: The model is available for use, open to new adopters, and not scheduled for retirement.
    - `deprecated`: The model remains callable for organizations with existing access, but is headed for retirement and closed to new adopters.
    - `retired`: The model is no longer available for use; inference requests naming it fail. It remains in the catalogue as the historical record of its retirement.

    - `ACTIVE("active")`

    - `DEPRECATED("deprecated")`

    - `RETIRED("retired")`

  - `Optional<ModelLine> line`

    The model line this model belongs to, such as `opus` for both Claude Opus 4.5 and Claude Opus 4.6. More lines may be added. `null` when the model belongs to no line; do not infer a line from the `id`.

    - `HAIKU("haiku")`

    - `SONNET("sonnet")`

    - `OPUS("opus")`

    - `FABLE("fable")`

    - `MYTHOS("mythos")`

  - `Optional<Long> maxInputTokens`

    Maximum input context window size in tokens for this model.

  - `Optional<Long> maxTokens`

    Maximum value for the `max_tokens` parameter when using this model.

  - `Optional<OffsetDateTime> retiresAt`

    RFC 3339 datetime string representing the model's currently scheduled retirement date. The schedule can be revised until retirement occurs; `null` while the model is `active` or while no retirement is scheduled. A past date on a `deprecated` model means retirement is overdue, not that it has occurred: `lifecycle` is the retirement signal.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=java).

- `ClaudeCodeKeyCreatorNotMemberException` (HTTP status 400, error code `claude_code_key_creator_not_member`)

  The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.

- `OrganizationOnHoldException` (HTTP status 400, error code `organization_on_hold`)

  Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.models.ModelInfo;
import com.anthropic.models.models.ModelRetrieveParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        ModelInfo modelInfo = client.models().retrieve("model_id");
    }
}
```

#### Response (200)

```json
{
  "id": "claude-opus-5-5",
  "capabilities": {
    "async_tools": {
      "supported": true
    },
    "batch": {
      "supported": true
    },
    "citations": {
      "supported": true
    },
    "code_execution": {
      "supported": true
    },
    "context_management": {
      "clear_thinking_20251015": {
        "supported": true
      },
      "clear_tool_uses_20250919": {
        "supported": true
      },
      "compact_20260112": {
        "supported": true
      },
      "supported": true
    },
    "effort": {
      "high": {
        "supported": true
      },
      "low": {
        "supported": true
      },
      "max": {
        "supported": true
      },
      "medium": {
        "supported": true
      },
      "supported": true,
      "xhigh": {
        "supported": true
      }
    },
    "image_input": {
      "supported": true
    },
    "pdf_input": {
      "supported": true
    },
    "server_tools": {
      "code_execution": {
        "supported": true
      },
      "supported": true,
      "web_search": {
        "supported": true
      }
    },
    "structured_outputs": {
      "supported": true
    },
    "thinking": {
      "supported": true,
      "types": {
        "adaptive": {
          "supported": true
        },
        "between_tools": {
          "supported": true
        },
        "disabled": {
          "supported": true
        },
        "enabled": {
          "supported": true
        }
      }
    }
  },
  "created_at": "2026-09-21T00:00:00Z",
  "deprecated_at": "2019-12-27T18:11:19.117Z",
  "display_name": "Claude Opus 5.5",
  "lifecycle": "active",
  "line": "opus",
  "max_input_tokens": 0,
  "max_tokens": 0,
  "retires_at": "2019-12-27T18:11:19.117Z",
  "type": "model"
}
```

### Example (Claude Platform on AWS)

```java
package com.anthropic.example;

import com.anthropic.aws.backends.AwsBackend;
import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.models.ModelInfo;
import com.anthropic.models.models.ModelRetrieveParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(AwsBackend.fromEnv())
            .build();

        ModelInfo modelInfo = client.models().retrieve("model_id");
    }
}
```

### Example (Google Cloud, Anthropic managed)

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.googlecloud.backends.GoogleCloudBackend;
import com.anthropic.models.models.ModelInfo;
import com.anthropic.models.models.ModelRetrieveParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.builder()
            .backend(GoogleCloudBackend.fromEnv())
            .build();

        ModelInfo modelInfo = client.models().retrieve("model_id");
    }
}
```

## Domain types

### Capability Support

- `class CapabilitySupport`

  Indicates whether a capability is supported.

  - `boolean supported`

    Whether this capability is supported by the model.

### Context Management Capability

- `class ContextManagementCapability`

  Context management capability details.

  - `Optional<CapabilitySupport> clearThinking20251015`

    Whether the clear_thinking_20251015 strategy is supported.

    - `boolean supported`

      Whether this capability is supported by the model.

  - `Optional<CapabilitySupport> clearToolUses20250919`

    Whether the clear_tool_uses_20250919 strategy is supported.

  - `Optional<CapabilitySupport> compact20260112`

    Whether the compact_20260112 strategy is supported.

  - `boolean supported`

    Whether this capability is supported by the model.

### Effort Capability

- `class EffortCapability`

  Effort (reasoning_effort) capability details.

  - `CapabilitySupport high`

    Whether the model supports high effort level.

    - `boolean supported`

      Whether this capability is supported by the model.

  - `CapabilitySupport low`

    Whether the model supports low effort level.

  - `CapabilitySupport max`

    Whether the model supports max effort level.

  - `CapabilitySupport medium`

    Whether the model supports medium effort level.

  - `boolean supported`

    Whether this capability is supported by the model.

  - `Optional<CapabilitySupport> xhigh`

    Whether the model supports xhigh effort level.

### Model Capabilities

- `class ModelCapabilities`

  Model capability information.

  - `CapabilitySupport asyncTools`

    Whether the model accepts async tools: the `wait_20261101` tool, a `tool_result` whose `status` is `running`, and later results for the same tool call. When `supported` is false, a request that uses any of them gets a 400 from this model.

    - `boolean supported`

      Whether this capability is supported by the model.

  - `CapabilitySupport batch`

    Whether the model supports the Batch API.

  - `CapabilitySupport citations`

    Whether the model supports citation generation.

  - `CapabilitySupport codeExecution`

    Whether code that the model runs in the code execution tool can call the request's other tools, as in programmatic tool calling and dynamic filtering for web search and web fetch. Support for the code execution tool itself is in `server_tools.code_execution`.

  - `ContextManagementCapability contextManagement`

    Context management support and available strategies.

    - `Optional<CapabilitySupport> clearThinking20251015`

      Whether the clear_thinking_20251015 strategy is supported.

    - `Optional<CapabilitySupport> clearToolUses20250919`

      Whether the clear_tool_uses_20250919 strategy is supported.

    - `Optional<CapabilitySupport> compact20260112`

      Whether the compact_20260112 strategy is supported.

    - `boolean supported`

      Whether this capability is supported by the model.

  - `EffortCapability effort`

    Effort (reasoning_effort) support and available levels.

    - `CapabilitySupport high`

      Whether the model supports high effort level.

    - `CapabilitySupport low`

      Whether the model supports low effort level.

    - `CapabilitySupport max`

      Whether the model supports max effort level.

    - `CapabilitySupport medium`

      Whether the model supports medium effort level.

    - `boolean supported`

      Whether this capability is supported by the model.

    - `Optional<CapabilitySupport> xhigh`

      Whether the model supports xhigh effort level.

  - `CapabilitySupport imageInput`

    Whether the model accepts image content blocks.

  - `CapabilitySupport pdfInput`

    Whether the model accepts PDF content blocks.

  - `ServerToolsCapability serverTools`

    Whether this model supports the web search and code execution server tools. `supported` is true when the model supports at least one of the tools. A supported tool can still be rejected for your organization, for example when an admin has turned web search off.

    - `CapabilitySupport codeExecution`

      Whether the model supports the code execution tool: true when the model supports at least one version of the tool, not necessarily every version.

    - `boolean supported`

      Whether this capability is supported by the model.

    - `CapabilitySupport webSearch`

      Whether the model supports the web search tool: true when the model supports at least one version of the tool, not necessarily every version.

  - `CapabilitySupport structuredOutputs`

    Whether the model supports structured output / JSON mode / strict tool schemas.

  - `ThinkingCapability thinking`

    Thinking capability and supported type configurations.

    - `boolean supported`

      Whether this capability is supported by the model.

    - `ThinkingTypes types`

      Supported thinking type configurations.

      - `CapabilitySupport adaptive`

        Whether the model accepts thinking with type 'adaptive' (the model decides whether and how much to think).

      - `CapabilitySupport betweenTools`

        Whether the model accepts thinking with type 'between_tools' (thinking turned off, and any short progress updates the model writes between tool calls come back as thinking blocks). False exactly when a request that sends it gets a 400 from this model. A request that sends 'between_tools' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

      - `CapabilitySupport disabled`

        Whether the model accepts thinking with type 'disabled' (thinking turned off). False exactly when a request that sends it gets a 400 from this model. True on a model that does not support thinking. A request that sends 'disabled' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

      - `CapabilitySupport enabled`

        Whether the model accepts thinking with type 'enabled' (extended thinking with a caller-set `budget_tokens`).

### Model Info

- `class ModelInfo`

  - `JsonValue type = "model"`

    Object type.

    For Models, this is always `"model"`.

  - `String id`

    Unique model identifier.

  - `Optional<ModelCapabilities> capabilities`

    Object mapping capability names to their support details. Keys are always present for all known capabilities.

    - `CapabilitySupport asyncTools`

      Whether the model accepts async tools: the `wait_20261101` tool, a `tool_result` whose `status` is `running`, and later results for the same tool call. When `supported` is false, a request that uses any of them gets a 400 from this model.

      - `boolean supported`

        Whether this capability is supported by the model.

    - `CapabilitySupport batch`

      Whether the model supports the Batch API.

    - `CapabilitySupport citations`

      Whether the model supports citation generation.

    - `CapabilitySupport codeExecution`

      Whether code that the model runs in the code execution tool can call the request's other tools, as in programmatic tool calling and dynamic filtering for web search and web fetch. Support for the code execution tool itself is in `server_tools.code_execution`.

    - `ContextManagementCapability contextManagement`

      Context management support and available strategies.

      - `Optional<CapabilitySupport> clearThinking20251015`

        Whether the clear_thinking_20251015 strategy is supported.

      - `Optional<CapabilitySupport> clearToolUses20250919`

        Whether the clear_tool_uses_20250919 strategy is supported.

      - `Optional<CapabilitySupport> compact20260112`

        Whether the compact_20260112 strategy is supported.

      - `boolean supported`

        Whether this capability is supported by the model.

    - `EffortCapability effort`

      Effort (reasoning_effort) support and available levels.

      - `CapabilitySupport high`

        Whether the model supports high effort level.

      - `CapabilitySupport low`

        Whether the model supports low effort level.

      - `CapabilitySupport max`

        Whether the model supports max effort level.

      - `CapabilitySupport medium`

        Whether the model supports medium effort level.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `Optional<CapabilitySupport> xhigh`

        Whether the model supports xhigh effort level.

    - `CapabilitySupport imageInput`

      Whether the model accepts image content blocks.

    - `CapabilitySupport pdfInput`

      Whether the model accepts PDF content blocks.

    - `ServerToolsCapability serverTools`

      Whether this model supports the web search and code execution server tools. `supported` is true when the model supports at least one of the tools. A supported tool can still be rejected for your organization, for example when an admin has turned web search off.

      - `CapabilitySupport codeExecution`

        Whether the model supports the code execution tool: true when the model supports at least one version of the tool, not necessarily every version.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `CapabilitySupport webSearch`

        Whether the model supports the web search tool: true when the model supports at least one version of the tool, not necessarily every version.

    - `CapabilitySupport structuredOutputs`

      Whether the model supports structured output / JSON mode / strict tool schemas.

    - `ThinkingCapability thinking`

      Thinking capability and supported type configurations.

      - `boolean supported`

        Whether this capability is supported by the model.

      - `ThinkingTypes types`

        Supported thinking type configurations.

        - `CapabilitySupport adaptive`

          Whether the model accepts thinking with type 'adaptive' (the model decides whether and how much to think).

        - `CapabilitySupport betweenTools`

          Whether the model accepts thinking with type 'between_tools' (thinking turned off, and any short progress updates the model writes between tool calls come back as thinking blocks). False exactly when a request that sends it gets a 400 from this model. A request that sends 'between_tools' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

        - `CapabilitySupport disabled`

          Whether the model accepts thinking with type 'disabled' (thinking turned off). False exactly when a request that sends it gets a 400 from this model. True on a model that does not support thinking. A request that sends 'disabled' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

        - `CapabilitySupport enabled`

          Whether the model accepts thinking with type 'enabled' (extended thinking with a caller-set `budget_tokens`).

  - `OffsetDateTime createdAt`

    RFC 3339 datetime string representing the time at which the model was released. May be set to an epoch value if the release date is unknown.

    format: date-time

  - `Optional<OffsetDateTime> deprecatedAt`

    RFC 3339 datetime string representing the time of the model's most recent deprecation. Populated for `deprecated` and `retired` models; `null` while the model is `active`.

    format: date-time

  - `String displayName`

    A human-readable name for the model.

  - `Lifecycle lifecycle`

    The model's current lifecycle stage.

    - `active`: The model is available for use, open to new adopters, and not scheduled for retirement.
    - `deprecated`: The model remains callable for organizations with existing access, but is headed for retirement and closed to new adopters.
    - `retired`: The model is no longer available for use; inference requests naming it fail. It remains in the catalogue as the historical record of its retirement.

    - `ACTIVE("active")`

    - `DEPRECATED("deprecated")`

    - `RETIRED("retired")`

  - `Optional<ModelLine> line`

    The model line this model belongs to, such as `opus` for both Claude Opus 4.5 and Claude Opus 4.6. More lines may be added. `null` when the model belongs to no line; do not infer a line from the `id`.

    - `HAIKU("haiku")`

    - `SONNET("sonnet")`

    - `OPUS("opus")`

    - `FABLE("fable")`

    - `MYTHOS("mythos")`

  - `Optional<Long> maxInputTokens`

    Maximum input context window size in tokens for this model.

  - `Optional<Long> maxTokens`

    Maximum value for the `max_tokens` parameter when using this model.

  - `Optional<OffsetDateTime> retiresAt`

    RFC 3339 datetime string representing the model's currently scheduled retirement date. The schedule can be revised until retirement occurs; `null` while the model is `active` or while no retirement is scheduled. A past date on a `deprecated` model means retirement is overdue, not that it has occurred: `lifecycle` is the retirement signal.

    format: date-time

### Model Line

- `enum ModelLine`

  A Claude model line, such as `opus` or `sonnet`. More lines may be added as new values.

  - `HAIKU("haiku")`

  - `SONNET("sonnet")`

  - `OPUS("opus")`

  - `FABLE("fable")`

  - `MYTHOS("mythos")`

### Server Tools Capability

- `class ServerToolsCapability`

  Web search and code execution tool support, with one entry per tool.

  - `CapabilitySupport codeExecution`

    Whether the model supports the code execution tool: true when the model supports at least one version of the tool, not necessarily every version.

    - `boolean supported`

      Whether this capability is supported by the model.

  - `boolean supported`

    Whether this capability is supported by the model.

  - `CapabilitySupport webSearch`

    Whether the model supports the web search tool: true when the model supports at least one version of the tool, not necessarily every version.

### Thinking Capability

- `class ThinkingCapability`

  Thinking capability details.

  - `boolean supported`

    Whether this capability is supported by the model.

  - `ThinkingTypes types`

    Supported thinking type configurations.

    - `CapabilitySupport adaptive`

      Whether the model accepts thinking with type 'adaptive' (the model decides whether and how much to think).

      - `boolean supported`

        Whether this capability is supported by the model.

    - `CapabilitySupport betweenTools`

      Whether the model accepts thinking with type 'between_tools' (thinking turned off, and any short progress updates the model writes between tool calls come back as thinking blocks). False exactly when a request that sends it gets a 400 from this model. A request that sends 'between_tools' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

    - `CapabilitySupport disabled`

      Whether the model accepts thinking with type 'disabled' (thinking turned off). False exactly when a request that sends it gets a 400 from this model. True on a model that does not support thinking. A request that sends 'disabled' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

    - `CapabilitySupport enabled`

      Whether the model accepts thinking with type 'enabled' (extended thinking with a caller-set `budget_tokens`).

### Thinking Types

- `class ThinkingTypes`

  Which `thinking.type` values the model accepts on requests. Read each key on its own: for example, `enabled` can be false while `disabled` is true.

  - `CapabilitySupport adaptive`

    Whether the model accepts thinking with type 'adaptive' (the model decides whether and how much to think).

    - `boolean supported`

      Whether this capability is supported by the model.

  - `CapabilitySupport betweenTools`

    Whether the model accepts thinking with type 'between_tools' (thinking turned off, and any short progress updates the model writes between tool calls come back as thinking blocks). False exactly when a request that sends it gets a 400 from this model. A request that sends 'between_tools' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

  - `CapabilitySupport disabled`

    Whether the model accepts thinking with type 'disabled' (thinking turned off). False exactly when a request that sends it gets a 400 from this model. True on a model that does not support thinking. A request that sends 'disabled' can still be rejected for another reason, such as an effort level the model does not allow with thinking off.

  - `CapabilitySupport enabled`

    Whether the model accepts thinking with type 'enabled' (extended thinking with a caller-set `budget_tokens`).
