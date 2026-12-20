---
title: Sign-in connections
url: https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-connections
description: Find a user's link to your app, unlink them, and handle a link that ends.
---

<Warning>
  Signing in with Claude is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.
</Warning>

A sign-in connection is the record of a lasting link between your app and a user’s Claude account. After the user [signs in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude), it lets your app get new ID tokens without another sign-in. You or the user can end it by unlinking the app.

## When sign-in connections affect you

Sign-in connections matter when you:

* Store refresh tokens for your users
* Help a user who asks whether your app is linked to their account
* Need to end your app’s access for one user, such as after a token leaks
* Get an error from a refresh that worked before

Follow [How to sign users in](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow) when you need a user’s details only at sign-in. Follow [Manage linked customers](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/manage-customers) when an organization linked your app for billing.

## How sign-in connections work

Say a user signs in and approves [offline access](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#refresh-token), which lets your app keep its access. Anthropic makes a connection, and the tokens from that sign-in and every refresh belong to it. A sign-in without offline access makes no connection.

This page covers sign-ins that ask only for [sign-in scopes](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#scopes). The connection belongs to the user, not to an organization, and each user has at most one sign-in connection with your app. A later sign-in works like this:

* **With offline access:** The connection keeps its ID and takes the new scopes. The sign-in [ends the earlier tokens](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#refresh-rules), so store only the user’s newest refresh token.
* **Without offline access:** The connection and its tokens don’t change.

## View sign-in connections

With the Admin role, open your app from the [OAuth apps](https://platform.claude.com/customers/oauth-apps) page in the Claude Console. Two tabs show connections:

* **Overview:** The **Linked customers** section lists active connections of every type. A sign-in connection has the type `individual`, and its row doesn’t name the user.
* **User events:** Each sign-in from the last 28 days shows its **Connection ID** if it has one. With the `openid` scope, **Identity** shows the `sub` from the user’s [ID token claims](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#id-token-claims).

## Unlink a user

<Warning>
  You can’t undo an unlink. To link again, the user has to sign in and approve offline access, which makes a new connection.
</Warning>

Whoever unlinks, this is what happens to the user’s tokens:

| Token | After the connection ends |
| ----- | ----- |
| The refresh token | Stops working at once |
| The access token | Stops working within a few minutes |
| The ID token | Stays valid until it expires, 10 minutes after issue |

Unlinking doesn’t block the user or change their `sub`. To stop them from signing in again, block that `sub` in your app.

### From your app

Send the user’s newest refresh token as `token` to the revocation endpoint. Include your client ID and client authentication. To supply the client assertion or use another kind of client, see [Before you begin](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#code-snippet-initialization) in How to sign users in.

<CodeGroup exclude="shell:CLI">
  ```bash cURL
  curl https://auth.claude.com/v1/oauth/revoke \
    -H "content-type: application/json" \
    -d @- <<'JSON'
  {
    "token": "YOUR_USERS_REFRESH_TOKEN",
    "client_id": "clid_01ABcDeFgHiJkLmNoPqRsTuV",
    "client_assertion_type": "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
    "client_assertion": "YOUR_CLIENT_ASSERTION_JWT"
  }
  JSON
  ```

  <CodeGroupItem language="CLI">
    The `ant` CLI has no command for `auth.claude.com`. Send the request with cURL or in your application’s language.
  </CodeGroupItem>

  ```python Python
  # Needs httpx
  import os
  from pathlib import Path

  import httpx

  assertion_file = Path(os.environ["CLIENT_ASSERTION_FILE"])

  response = httpx.post(
      "https://auth.claude.com/v1/oauth/revoke",
      json={
          "token": os.environ["USER_REFRESH_TOKEN"],
          "client_id": "clid_01ABcDeFgHiJkLmNoPqRsTuV",
          "client_assertion_type": "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
          "client_assertion": assertion_file.read_text().strip(),
      },
      timeout=10,
  )
  if not response.is_success:
      # Report the error code only, to keep the response body out of logs
      try:
          error = response.json().get("error")
      except ValueError:
          error = None
      code = error if isinstance(error, str) else ""
      raise RuntimeError(f"Revoke failed: {response.status_code} {code}")

  print(response.json()["revoked_connection_ids"])
  ```

  ```typescript TypeScript
  import { readFile } from "node:fs/promises";

  const jwt = await readFile(process.env.CLIENT_ASSERTION_FILE!, "utf8");

  const response = await fetch("https://auth.claude.com/v1/oauth/revoke", {
    method: "POST",
    redirect: "error",
    signal: AbortSignal.timeout(10_000),
    headers: { "content-type": "application/json" },
    body: JSON.stringify({
      token: process.env.USER_REFRESH_TOKEN,
      client_id: "clid_01ABcDeFgHiJkLmNoPqRsTuV",
      client_assertion_type: "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
      client_assertion: jwt.trim()
    })
  });
  if (!response.ok) {
    // Report the error code only, to keep the response body out of logs
    const { error }: { error?: unknown } = await response
      .text()
      .then((body) => JSON.parse(body))
      .catch(() => ({}));
    const code = typeof error === "string" ? error : "";
    throw new Error(`Revoke failed: ${response.status} ${code}`);
  }

  const result: { revoked_connection_ids: string[] } = JSON.parse(await response.text());
  console.log(result.revoked_connection_ids);
  ```

  ```csharp C#
  using System.Net.Http.Json;
  using System.Text.Json;

  var assertionFile = Environment.GetEnvironmentVariable("CLIENT_ASSERTION_FILE")!;
  var jwt = await File.ReadAllTextAsync(assertionFile);

  // Never send the client assertion on to another address
  using var http = new HttpClient(new HttpClientHandler { AllowAutoRedirect = false })
  {
      Timeout = TimeSpan.FromSeconds(10),
  };
  using var response = await http.PostAsJsonAsync(
      "https://auth.claude.com/v1/oauth/revoke",
      new Dictionary<string, string>
      {
          ["token"] = Environment.GetEnvironmentVariable("USER_REFRESH_TOKEN")!,
          ["client_id"] = "clid_01ABcDeFgHiJkLmNoPqRsTuV",
          ["client_assertion_type"] = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
          ["client_assertion"] = jwt.Trim(),
      }
  );
  if (!response.IsSuccessStatusCode)
  {
      // Report the error code only, to keep the response body out of logs
      string? code = null;
      try
      {
          code = (await response.Content.ReadFromJsonAsync<Refusal>())?.Error;
      }
      catch (JsonException) { }
      throw new HttpRequestException($"Revoke failed: {(int)response.StatusCode} {code}");
  }

  var result = await response.Content.ReadFromJsonAsync<JsonElement>();
  Console.WriteLine(result.GetProperty("revoked_connection_ids"));

  record Refusal(string? Error);
  ```

  ```go Go
  import (
  	"bytes"
  	"encoding/json"
  	"fmt"
  	"log"
  	"net/http"
  	"os"
  	"strings"
  	"time"
  )

  func main() {
  	jwt, err := os.ReadFile(os.Getenv("CLIENT_ASSERTION_FILE"))
  	if err != nil {
  		log.Fatal(err)
  	}

  	body, err := json.Marshal(map[string]string{
  		"token":                 os.Getenv("USER_REFRESH_TOKEN"),
  		"client_id":             "clid_01ABcDeFgHiJkLmNoPqRsTuV",
  		"client_assertion_type": "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
  		"client_assertion":      strings.TrimSpace(string(jwt)),
  	})
  	if err != nil {
  		log.Fatal(err)
  	}

  	httpClient := &http.Client{
  		Timeout: 10 * time.Second,
  		// Never send the client assertion on to another address
  		CheckRedirect: func(*http.Request, []*http.Request) error {
  			return http.ErrUseLastResponse
  		},
  	}
  	endpoint := "https://auth.claude.com/v1/oauth/revoke"
  	response, err := httpClient.Post(endpoint, "application/json", bytes.NewReader(body))
  	if err != nil {
  		log.Fatal(err)
  	}
  	defer response.Body.Close()
  	if response.StatusCode/100 != 2 {
  		// Report the error code only, to keep the response body out of logs
  		var refusal struct{ Error string }
  		_ = json.NewDecoder(response.Body).Decode(&refusal)
  		log.Fatalf("revoke failed: %d %s", response.StatusCode, refusal.Error)
  	}

  	var result struct {
  		RevokedConnectionIDs []string `json:"revoked_connection_ids"`
  	}
  	if err := json.NewDecoder(response.Body).Decode(&result); err != nil {
  		log.Fatal(err)
  	}
  	fmt.Println(result.RevokedConnectionIDs)
  }
  ```

  ```java Java
  import module java.base;
  import module java.net.http;
  import com.fasterxml.jackson.databind.ObjectMapper; // Needs Jackson

  void main() throws Exception {
      var jwt = Files.readString(Path.of(System.getenv("CLIENT_ASSERTION_FILE")));

      var mapper = new ObjectMapper();
      var body = mapper.createObjectNode()
          .put("token", System.getenv("USER_REFRESH_TOKEN"))
          .put("client_id", "clid_01ABcDeFgHiJkLmNoPqRsTuV")
          .put("client_assertion_type", "urn:ietf:params:oauth:client-assertion-type:jwt-bearer")
          .put("client_assertion", jwt.strip());

      var request = HttpRequest.newBuilder(URI.create("https://auth.claude.com/v1/oauth/revoke"))
          .header("content-type", "application/json")
          .timeout(Duration.ofSeconds(10))
          .POST(HttpRequest.BodyPublishers.ofString(body.toString()))
          .build();
      var response = HttpClient.newHttpClient().send(request, HttpResponse.BodyHandlers.ofString());
      if (response.statusCode() / 100 != 2) {
          // Report the error code only, to keep the response body out of logs
          String code;
          try {
              code = mapper.readTree(response.body()).path("error").asText();
          } catch (IOException notJson) {
              code = "";
          }
          throw new IOException("Revoke failed: " + response.statusCode() + " " + code);
      }

      IO.println(mapper.readTree(response.body()).get("revoked_connection_ids"));
  }
  ```

  ```php PHP
  $jwt = file_get_contents((string) getenv('CLIENT_ASSERTION_FILE'))
      ?: throw new \RuntimeException("Can't read the client assertion file");

  $body = json_encode([
      'token' => getenv('USER_REFRESH_TOKEN'),
      'client_id' => 'clid_01ABcDeFgHiJkLmNoPqRsTuV',
      'client_assertion_type' => 'urn:ietf:params:oauth:client-assertion-type:jwt-bearer',
      'client_assertion' => trim($jwt),
  ], JSON_THROW_ON_ERROR);

  $context = stream_context_create(['http' => [
      'method' => 'POST',
      'header' => 'content-type: application/json',
      'content' => $body,
      'timeout' => 10,
      'follow_location' => 0, // never send the client assertion on to another address
      'ignore_errors' => true, // keep the body of an error response
  ]]);
  $response = file_get_contents('https://auth.claude.com/v1/oauth/revoke', context: $context);
  $status = http_get_last_response_headers()[0] ?? '';
  if ($response === false || !preg_match('{^HTTP/\S+ 2}', $status)) {
      // Report the error code only, to keep the response body out of logs
      $refusal = json_decode((string) $response, associative: true);
      $error = is_array($refusal) ? ($refusal['error'] ?? null) : null;
      $code = is_string($error) ? $error : '';
      throw new \RuntimeException("Revoke failed: {$status} {$code}");
  }

  /** @var array{revoked_connection_ids: list<string>} $result */
  $result = json_decode($response, associative: true, flags: JSON_THROW_ON_ERROR);
  echo json_encode($result['revoked_connection_ids']), PHP_EOL;
  ```

  ```ruby Ruby
  require "json"
  require "net/http"

  jwt = File.read(ENV.fetch("CLIENT_ASSERTION_FILE"))

  body = {
    token: ENV.fetch("USER_REFRESH_TOKEN"),
    client_id: "clid_01ABcDeFgHiJkLmNoPqRsTuV",
    client_assertion_type: "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
    client_assertion: jwt.strip
  }
  response = Net::HTTP.start("auth.claude.com", 443, use_ssl: true, read_timeout: 10) do |http|
    http.post("/v1/oauth/revoke", body.to_json, "content-type" => "application/json")
  end
  unless response.is_a?(Net::HTTPSuccess)
    # Report the error code only, to keep the response body out of logs
    error = begin
      JSON.parse(response.body)["error"]
    rescue JSON::ParserError
      nil
    end
    raise "Revoke failed: #{response.code} #{error if error.is_a?(String)}"
  end

  puts(JSON.parse(response.body).fetch("revoked_connection_ids").to_json)
  ```

  ```rust Rust
  // cargo add reqwest --features json
  use std::{env, time::Duration};

  use anyhow::bail;
  use serde_json::{Value, json};
  use tokio::fs;

  let assertion = fs::read_to_string(env::var("CLIENT_ASSERTION_FILE")?).await?;

  let request = json!({
      "token": env::var("USER_REFRESH_TOKEN")?,
      "client_id": "clid_01ABcDeFgHiJkLmNoPqRsTuV",
      "client_assertion_type": "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
      "client_assertion": assertion.trim(),
  });
  let http = reqwest::Client::builder()
      .redirect(reqwest::redirect::Policy::none())
      .build()?;
  let response = http
      .post("https://auth.claude.com/v1/oauth/revoke")
      .json(&request)
      .timeout(Duration::from_secs(10))
      .send()
      .await?;
  let status = response.status();
  if !status.is_success() {
      // Report the error code only, to keep the response body out of logs
      let refusal: Value = response.json().await.unwrap_or_default();
      let code = refusal["error"].as_str().unwrap_or_default();
      bail!("Revoke failed: {status} {code}");
  }

  let body: Value = response.json().await?;
  println!("{}", body["revoked_connection_ids"]);
  ```
</CodeGroup>

The response lists the connection that ended:

```json
{
  "revoked_connection_ids": ["ocon_01HV9Z"]
}
```

An empty list means that the request unlinked nothing. The connection might have already ended, or the token might not meet the [sign-in revocation rules](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#revocation). If the link might still be active, [unlink in the Console](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-connections#unlink-in-the-console) or have the user [unlink on claude.ai](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-connections#unlink-on-claude-ai).

### In the Console

To unlink a user by connection ID, follow these steps:

1. On the **User events** tab, find the user’s `sub` and copy their most recent **Connection ID**.
2. On the **Overview** tab, find the row with that ID.
3. Select **Unlink** from the row’s menu and confirm.

If you can’t find the ID, ask the user to unlink on claude.ai.

### On claude.ai

Users unlink your app in **Settings > Account** under **External apps you signed in to with Claude**.

## Handle an ended sign-in connection

When a refresh gets `invalid_grant`, treat the user as signed out and send them to sign in again with offline access. If your app keeps tokens on each device, let the user start that sign-in, because it ends their tokens on other devices. Anthropic doesn’t notify your app when a connection ends.

The user might have unlinked your app or clicked **Log out of all devices** on claude.ai. An expired or replaced refresh token gets the same error. For other refresh errors, see [Sign-in errors](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#errors).

## Reference

<CardGroup cols={2}>
  <Card title="Sign-in scopes, tokens, and claims" icon="book" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims">
    Refresh rules, revocation, and sign-in errors
  </Card>

  <Card title="OAuth endpoints and parameters" icon="book" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters">
    Token lifetimes, client authentication, and revocation errors
  </Card>
</CardGroup>
