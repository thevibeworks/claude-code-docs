---
title: Create Enrollment URL
url: https://platform.claude.com/docs/en/api/php/beta/user_profiles/create_enrollment_url
---

# Create Enrollment URL

`$client->beta->userProfiles->createEnrollmentURL(string userProfileID, ?list<AnthropicBeta> betas, ?string workspaceID): BetaUserProfileEnrollmentURL`

**POST** `/v1/user_profiles/{user_profile_id}/enrollment_url`

Create a link that sends the profile's end customer to the Verification Portal from Claude Platform on AWS.

On the Claude API, create an action URL instead. See [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal?sdk_languages=php) for when to create the link and what the end customer sees.

## Parameters

- `userProfileID: string` (path parameter)

  The ID of the user profile to create an enrollment URL for (`uprof_...`).

- `betas?: optional list<AnthropicBeta>` (header parameter)

  Optional header to specify the beta version(s) you want to use.

- `workspaceID?: optional string` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

## Returns

- `class BetaUserProfileEnrollmentURL`

  - `"enrollment_url" type`

    Object type. Always `enrollment_url`.

  - `\Datetime expiresAt`

    When this enrollment URL expires, in RFC 3339 format.

  - `string url`

    Enrollment URL to send to the end user. Valid until `expires_at`.

## Example

```php
<?php

require_once dirname(__DIR__).'/vendor/autoload.php';

use Anthropic\Beta\AnthropicBeta;
use Anthropic\Client;

$client = new Client(apiKey: 'my-anthropic-api-key');

$betaUserProfileEnrollmentURL = $client
  ->beta
  ->userProfiles
  ->createEnrollmentURL(
    'uprof_011CZkZCu8hGbp5mYRQgUmz9',
    betas: [AnthropicBeta::COMPUTER_USE_2024_10_22],
    workspaceID: 'wrkspc_011CZkZaBF1tNoB5wlCeusgy',
  )
;

var_dump($betaUserProfileEnrollmentURL);
```

### Response (200)

```json
{
  "expires_at": "2026-03-15T10:15:00Z",
  "type": "enrollment_url",
  "url": "https://platform.claude.com/user-profiles/enrollment/M3J0bGJxZ2ppMnptbnB1"
}
```

## Example (Claude Platform on AWS)

```php
<?php

require_once dirname(__DIR__).'/vendor/autoload.php';

use Anthropic\Beta\AnthropicBeta;

use Anthropic\Aws;

$client = new Aws\Client();

$betaUserProfileEnrollmentURL = $client
  ->beta
  ->userProfiles
  ->createEnrollmentURL(
    'uprof_011CZkZCu8hGbp5mYRQgUmz9',
    betas: [AnthropicBeta::COMPUTER_USE_2024_10_22],
    workspaceID: 'wrkspc_011CZkZaBF1tNoB5wlCeusgy',
  )
;

var_dump($betaUserProfileEnrollmentURL);
```

## Example (Google Cloud, Anthropic managed)

```php
<?php

require_once dirname(__DIR__).'/vendor/autoload.php';

use Anthropic\Beta\AnthropicBeta;

use Anthropic\GoogleCloud;

$client = new GoogleCloud\Client();

$betaUserProfileEnrollmentURL = $client
  ->beta
  ->userProfiles
  ->createEnrollmentURL(
    'uprof_011CZkZCu8hGbp5mYRQgUmz9',
    betas: [AnthropicBeta::COMPUTER_USE_2024_10_22],
    workspaceID: 'wrkspc_011CZkZaBF1tNoB5wlCeusgy',
  )
;

var_dump($betaUserProfileEnrollmentURL);
```
