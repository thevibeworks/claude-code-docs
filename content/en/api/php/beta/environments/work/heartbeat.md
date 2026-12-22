---
title: Record Heartbeat
url: https://platform.claude.com/docs/en/api/php/beta/environments/work/heartbeat
---

# Record Heartbeat

`$client->beta->environments->work->heartbeat(string workID, string environmentID, ?int desiredTTLSeconds, ?string expectedLastHeartbeat, ?list<AnthropicBeta> betas): SelfHostedWorkHeartbeatResponse`

**POST** `/v1/environments/{environment_id}/work/{work_id}/heartbeat`

Note: these endpoints are called automatically by the pre-built environment worker provided in the SDKs and CLI, for orchestrating sessions with self-hosted sandbox environments. They are included here as a reference; you do not need to invoke them directly.

Record a heartbeat for a work item to maintain the lease.

## Parameters

- `environmentID: string` (path parameter)

- `workID: string` (path parameter)

- `desiredTTLSeconds?: optional int` (query parameter)

  Desired TTL in seconds

- `expectedLastHeartbeat?: optional string` (query parameter)

  Expected last_heartbeat for conditional update (optimistic concurrency). Use literal 'NO_HEARTBEAT' to claim an unclaimed lease (first heartbeat). For subsequent heartbeats, echo the server's previous last_heartbeat value exactly. Returns 412 Precondition Failed if the actual value doesn't match. The server does not compare the value when the work item is 'stopping' or 'stopped'.

- `betas?: optional list<AnthropicBeta>` (header parameter)

  Optional header to specify the beta version(s) you want to use.

## Returns

- `class SelfHostedWorkHeartbeatResponse`

  - `"work_heartbeat" type`

    The type of response

  - `string lastHeartbeat`

    RFC 3339 timestamp of the most recent heartbeat recorded for this work item, or an empty string if none has been recorded

  - `bool leaseExtended`

    Whether the heartbeat succeeded in extending the lease

  - `State state`

    Current state of the work item (active/stopping/stopped)

  - `int ttlSeconds`

    Effective TTL applied to the lease

## Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=php).

- `HeartbeatPreconditionFailedException` (HTTP status 412, error code `heartbeat_precondition_failed`)

  `expected_last_heartbeat` does not match the stored heartbeat, so another worker may hold the lease.

## Example

```php
<?php

require_once dirname(__DIR__).'/vendor/autoload.php';

use Anthropic\Beta\AnthropicBeta;
use Anthropic\Client;

$client = new Client(apiKey: 'my-anthropic-api-key');

$betaSelfHostedWorkHeartbeatResponse = $client
  ->beta
  ->environments
  ->work
  ->heartbeat(
    'work_id',
    environmentID: 'env_011CZkZ9X2dpNyB7HsEFoRfW',
    desiredTTLSeconds: 0,
    expectedLastHeartbeat: 'expected_last_heartbeat',
    betas: [AnthropicBeta::COMPUTER_USE_2024_10_22],
  )
;

var_dump($betaSelfHostedWorkHeartbeatResponse);
```

### Response (200)

```json
{
  "last_heartbeat": "last_heartbeat",
  "lease_extended": true,
  "state": "queued",
  "ttl_seconds": 0,
  "type": "work_heartbeat"
}
```

## Example (Claude Platform on AWS)

```php
<?php

require_once dirname(__DIR__).'/vendor/autoload.php';

use Anthropic\Beta\AnthropicBeta;

use Anthropic\Aws;

$client = new Aws\Client();

$betaSelfHostedWorkHeartbeatResponse = $client
  ->beta
  ->environments
  ->work
  ->heartbeat(
    'work_id',
    environmentID: 'env_011CZkZ9X2dpNyB7HsEFoRfW',
    desiredTTLSeconds: 0,
    expectedLastHeartbeat: 'expected_last_heartbeat',
    betas: [AnthropicBeta::COMPUTER_USE_2024_10_22],
  )
;

var_dump($betaSelfHostedWorkHeartbeatResponse);
```

## Example (Google Cloud, Anthropic managed)

```php
<?php

require_once dirname(__DIR__).'/vendor/autoload.php';

use Anthropic\Beta\AnthropicBeta;

use Anthropic\GoogleCloud;

$client = new GoogleCloud\Client();

$betaSelfHostedWorkHeartbeatResponse = $client
  ->beta
  ->environments
  ->work
  ->heartbeat(
    'work_id',
    environmentID: 'env_011CZkZ9X2dpNyB7HsEFoRfW',
    desiredTTLSeconds: 0,
    expectedLastHeartbeat: 'expected_last_heartbeat',
    betas: [AnthropicBeta::COMPUTER_USE_2024_10_22],
  )
;

var_dump($betaSelfHostedWorkHeartbeatResponse);
```
