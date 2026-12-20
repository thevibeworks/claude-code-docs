---
title: How to sign users in
url: https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow
description: Add the code that signs users in to your application with Claude.
---

<Warning>
  Signing in with Claude is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.
</Warning>

To [sign users in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude), your back end does these five steps each time a user clicks your button.

<Frame>
  ![Sequence diagram of Steps 1 to 5: sign-in with PKCE, from the click to linking the account](https://platform.claude.com/docs/images/oauth-apps-sign-in-flow.svg)

  * Participants
    * Browser
    * Your back end
    * auth.claude.com
  * Steps, in order
    * Click the sign-in button
      * From the browser to your back end
    * Step 1
      * Redirect with a code challenge
      * Reply from your back end to the browser
    * Sign in to Claude and approve the app
      * From the browser to auth.claude.com
    * Redirect with the code, state, and iss
      * Reply from auth.claude.com to the browser
    * Deliver the callback
      * From the browser to your back end
    * Step 2
      * Note on your back end
      * Check state and iss
    * Step 3
      * Send the code and code verifier
      * From your back end to auth.claude.com
    * Return the ID token
      * Reply from auth.claude.com to your back end
    * Steps 4 and 5
      * Note on your back end
      * Validate the ID token, then create or link the account
</Frame>

## Before you begin

First, [set up your sign-in app](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup) to get your app’s client ID.

The examples authenticate with a client assertion: a short-lived JSON Web Token (JWT) that your identity provider issues. Its `aud` claim must be the **Expected audience** on your app’s **Client authentication** tab.

For where the JWT comes from on your platform, see [Identity providers](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation#identity-providers). Set the `CLIENT_ASSERTION_FILE` environment variable to the path of the file that holds it.

A public client has no client assertion (see [Choose a client type](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#choose-a-client-type)). It leaves out the function that reads the file and the `client_assertion_type` and `client_assertion` fields. An app with a [client secret](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#use-a-client-secret) sends `client_secret` in place of those fields.

No SDK covers `auth.claude.com`, so the examples call it over HTTP. The examples in each language start with this code. It holds your app’s client ID and redirect URI, a function that returns the client assertion, and any helpers:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    In each request, replace the client ID and redirect URI with your app’s values. Replace `YOUR_CLIENT_ASSERTION_JWT` with the JWT.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    The `ant` CLI has no command for `auth.claude.com`. Send the requests with cURL or in your application’s language.
  </CodeGroupItem>

  ```python Python
  # Needs httpx and authlib
  import os
  import secrets
  from pathlib import Path
  from urllib.parse import urlencode

  import httpx
  from authlib.oauth2.rfc7636 import create_s256_code_challenge

  AUTH = "https://auth.claude.com"
  # Copy from platform.claude.com after you register your OAuth app.
  CLIENT_ID = "clid_01ABcDeFgHiJkLmNoPqRsTuV"
  REDIRECT_URI = "https://app.example.com/claude/callback"
  JWT_BEARER = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer"


  # Client assertion for auth.claude.com: a JWT from your identity provider,
  # read fresh on every call because the file rotates. Its aud must be the
  # expected audience on the app's Client authentication tab.
  def client_assertion() -> str:
      return Path(os.environ["CLIENT_ASSERTION_FILE"]).read_text().strip()
  ```

  ```typescript TypeScript
  import { createHash, randomBytes, timingSafeEqual } from "node:crypto";
  import { readFile } from "node:fs/promises";

  const AUTH = "https://auth.claude.com";
  // Copy from platform.claude.com after you register your OAuth app.
  const CLIENT_ID = "clid_01ABcDeFgHiJkLmNoPqRsTuV";
  const REDIRECT_URI = "https://app.example.com/claude/callback";
  const JWT_BEARER = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer";

  // Client assertion for auth.claude.com: a JWT from your identity provider,
  // read fresh on every call because the file rotates. Its aud must be the
  // expected audience on the app's Client authentication tab.
  async function clientAssertion() {
    const jwt = await readFile(process.env.CLIENT_ASSERTION_FILE!, "utf8");
    return jwt.trim();
  }

  async function postJson(path: string, body: Record<string, string>) {
    const response = await fetch(`${AUTH}${path}`, {
      method: "POST",
      redirect: "error",
      signal: AbortSignal.timeout(10_000),
      headers: { "content-type": "application/json" },
      body: JSON.stringify(body)
    });
    if (!response.ok) {
      throw new Error(`Request failed: ${response.status} ${await response.text()}`);
    }
    return (await response.json()) as Record<string, unknown>;
  }
  ```

  ```csharp C#
  using System.Buffers.Text;
  using System.Net.Http.Json;
  using System.Security.Cryptography;
  using System.Text;
  using System.Text.Json;

  const string Auth = "https://auth.claude.com";
  // Copy from platform.claude.com after you register your OAuth app.
  const string ClientId = "clid_01ABcDeFgHiJkLmNoPqRsTuV";
  const string RedirectUri = "https://app.example.com/claude/callback";
  const string JwtBearer = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer";
  // Never send the client assertion on to another address
  using var http = new HttpClient(new HttpClientHandler { AllowAutoRedirect = false })
  {
      Timeout = TimeSpan.FromSeconds(10),
  };

  // Client assertion for auth.claude.com: a JWT from your identity provider,
  // read fresh on every call because the file rotates. Its aud must be the
  // expected audience on the app's Client authentication tab.
  async Task<string> ClientAssertion()
  {
      var file = Environment.GetEnvironmentVariable("CLIENT_ASSERTION_FILE")!;
      return (await File.ReadAllTextAsync(file)).Trim();
  }

  string RandomValue(int size) => Base64Url.EncodeToString(RandomNumberGenerator.GetBytes(size));

  string CodeChallenge(string codeVerifier) =>
      Base64Url.EncodeToString(SHA256.HashData(Encoding.ASCII.GetBytes(codeVerifier)));

  string AuthorizeEndpoint(Dictionary<string, string> query)
  {
      var pairs = query.Select(pair => $"{pair.Key}={Uri.EscapeDataString(pair.Value)}");
      return $"{Auth}/oauth/authorize?{string.Join("&", pairs)}";
  }

  async Task<JsonElement> PostJson(string path, Dictionary<string, string> body)
  {
      using var response = await http.PostAsJsonAsync($"{Auth}{path}", body);
      if (!response.IsSuccessStatusCode)
      {
          var details = await response.Content.ReadAsStringAsync();
          throw new HttpRequestException($"Request failed: {(int)response.StatusCode} {details}");
      }
      return await response.Content.ReadFromJsonAsync<JsonElement>();
  }
  ```

  ```go Go
  import (
  	"bytes"
  	"crypto/rand"
  	"crypto/sha256"
  	"crypto/subtle"
  	"encoding/base64"
  	"encoding/json"
  	"errors"
  	"fmt"
  	"io"
  	"net/http"
  	"net/url"
  	"os"
  	"strings"
  	"time"
  )

  const (
  	auth = "https://auth.claude.com"
  	// Copy from platform.claude.com after you register your OAuth app.
  	clientID    = "clid_01ABcDeFgHiJkLmNoPqRsTuV"
  	redirectURI = "https://app.example.com/claude/callback"
  	jwtBearer   = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer"
  )

  var httpClient = &http.Client{
  	Timeout: 10 * time.Second,
  	// A new connection for each request, so a dropped one can't fail later sign-ins
  	Transport: &http.Transport{Proxy: http.ProxyFromEnvironment, DisableKeepAlives: true},
  	// Never send the client assertion on to another address
  	CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse },
  }

  // The values of one sign-in
  type signIn struct{ State, Nonce, CodeVerifier, AuthorizeURL, RequestURI string }

  // Client assertion for auth.claude.com: a JWT from your identity provider,
  // read fresh on every call because the file rotates. Its aud must be the
  // expected audience on the app's Client authentication tab.
  func clientAssertion() (string, error) {
  	jwt, err := os.ReadFile(os.Getenv("CLIENT_ASSERTION_FILE"))
  	return strings.TrimSpace(string(jwt)), err
  }

  func codeChallenge(codeVerifier string) string {
  	digest := sha256.Sum256([]byte(codeVerifier))
  	return base64.RawURLEncoding.EncodeToString(digest[:])
  }

  func postJSON(path string, body map[string]string, result any) error {
  	payload, err := json.Marshal(body)
  	if err != nil {
  		return err
  	}
  	response, err := httpClient.Post(auth+path, "application/json", bytes.NewReader(payload))
  	if err != nil {
  		return err
  	}
  	defer response.Body.Close()
  	if response.StatusCode/100 != 2 {
  		details, _ := io.ReadAll(response.Body)
  		return fmt.Errorf("request failed: %d %s", response.StatusCode, details)
  	}
  	return json.NewDecoder(response.Body).Decode(result)
  }
  ```

  ```java Java
  import module java.base;
  import module java.net.http;
  import com.fasterxml.jackson.databind.JsonNode;
  import com.fasterxml.jackson.databind.ObjectMapper; // Jackson comes with the Anthropic SDK

  static final String AUTH = "https://auth.claude.com";
  // Copy from platform.claude.com after you register your OAuth app.
  static final String CLIENT_ID = "clid_01ABcDeFgHiJkLmNoPqRsTuV";
  static final String REDIRECT_URI = "https://app.example.com/claude/callback";
  static final String JWT_BEARER = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer";
  static final Base64.Encoder BASE64_URL = Base64.getUrlEncoder().withoutPadding();
  final ObjectMapper mapper = new ObjectMapper();

  // Client assertion for auth.claude.com: a JWT from your identity provider,
  // read fresh on every call because the file rotates. Its aud must be the
  // expected audience on the app's Client authentication tab.
  String clientAssertion() throws IOException {
      return Files.readString(Path.of(System.getenv("CLIENT_ASSERTION_FILE"))).strip();
  }

  String randomValue(int size) {
      var bytes = new byte[size];
      new SecureRandom().nextBytes(bytes);
      return BASE64_URL.encodeToString(bytes);
  }

  String codeChallenge(String codeVerifier) throws NoSuchAlgorithmException {
      var digest = MessageDigest.getInstance("SHA-256")
          .digest(codeVerifier.getBytes(StandardCharsets.US_ASCII));
      return BASE64_URL.encodeToString(digest);
  }

  String authorizeEndpoint(Map<String, String> query) {
      return query.entrySet().stream()
          .map(pair -> pair.getKey() + "="
              + URLEncoder.encode(pair.getValue(), StandardCharsets.UTF_8))
          .collect(Collectors.joining("&", AUTH + "/oauth/authorize?", ""));
  }

  JsonNode postJson(String path, Map<String, String> body) throws Exception {
      var request = HttpRequest.newBuilder(URI.create(AUTH + path))
          .header("content-type", "application/json")
          .POST(HttpRequest.BodyPublishers.ofString(mapper.writeValueAsString(body)))
          .build();
      // A new connection for each request, so a dropped one can't fail later sign-ins
      var http = HttpClient.newHttpClient();
      try {
          var response = http.sendAsync(request, HttpResponse.BodyHandlers.ofString())
              .get(10, TimeUnit.SECONDS); // the limit covers the response body too
          if (response.statusCode() / 100 != 2) {
              throw new IOException("Request failed: " + response.statusCode() + " " + response.body());
          }
          return mapper.readTree(response.body());
      } finally {
          http.shutdownNow();
      }
  }
  ```

  ```php PHP
  const AUTH = 'https://auth.claude.com';
  // Copy from platform.claude.com after you register your OAuth app.
  const CLIENT_ID = 'clid_01ABcDeFgHiJkLmNoPqRsTuV';
  const REDIRECT_URI = 'https://app.example.com/claude/callback';
  const JWT_BEARER = 'urn:ietf:params:oauth:client-assertion-type:jwt-bearer';

  // Client assertion for auth.claude.com: a JWT from your identity provider,
  // read fresh on every call because the file rotates. Its aud must be the
  // expected audience on the app's Client authentication tab.
  function clientAssertion(): string
  {
      $jwt = file_get_contents((string) getenv('CLIENT_ASSERTION_FILE'))
          ?: throw new \RuntimeException('Cannot read the client assertion file');

      return trim($jwt);
  }

  function base64Url(string $bytes): string
  {
      return rtrim(strtr(base64_encode($bytes), '+/', '-_'), '=');
  }

  /** @param array<string, string> $body */
  function postJson(string $path, array $body): mixed
  {
      $context = stream_context_create(['http' => [
          'method' => 'POST',
          'header' => 'content-type: application/json',
          'content' => json_encode($body, JSON_THROW_ON_ERROR),
          'timeout' => 10,
          'follow_location' => 0, // never send the client assertion on to another address
          'ignore_errors' => true, // keep the body of an error response
      ]]);
      $response = file_get_contents(AUTH . $path, context: $context);
      $status = http_get_last_response_headers()[0] ?? '';
      if ($response === false || !preg_match('{^HTTP/\S+ 2}', $status)) {
          throw new \RuntimeException("Request failed: {$status} {$response}");
      }

      return json_decode($response, associative: true, flags: JSON_THROW_ON_ERROR);
  }
  ```

  ```ruby Ruby
  require "digest"
  require "json"
  require "net/http"
  require "openssl"
  require "securerandom"

  AUTH = "https://auth.claude.com"
  # Copy from platform.claude.com after you register your OAuth app.
  CLIENT_ID = "clid_01ABcDeFgHiJkLmNoPqRsTuV"
  REDIRECT_URI = "https://app.example.com/claude/callback"
  JWT_BEARER = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer"

  # Client assertion for auth.claude.com: a JWT from your identity provider,
  # read fresh on every call because the file rotates. Its aud must be the
  # expected audience on the app's Client authentication tab.
  def client_assertion
    File.read(ENV.fetch("CLIENT_ASSERTION_FILE")).strip
  end

  def code_challenge(code_verifier)
    Digest::SHA256.base64digest(code_verifier).tr("+/", "-_").delete("=")
  end

  def post_json(path, body)
    uri = URI("#{AUTH}#{path}")
    response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 10) do |http|
      http.post(uri.path, body.to_json, "content-type" => "application/json")
    end
    unless response.is_a?(Net::HTTPSuccess)
      raise "Request failed: #{response.code} #{response.body}"
    end

    JSON.parse(response.body)
  end
  ```
</CodeGroup>

## Step 1: Send your user to Claude to sign in

<Warning>
  If an app waits for the sign-in’s result, such as a desktop, mobile, or CLI app, [complete the sign-in on the device that runs it](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#if-an-app-starts-the-sign-in). Otherwise, someone else can be signed in as your user.
</Warning>

When your user clicks your [Claude sign-in button](https://platform.claude.com/docs/en/manage-claude/oauth-apps/buttons#sign-in-with-claude), redirect their browser to the authorization endpoint, `https://auth.claude.com/oauth/authorize`. There, they sign in to Claude and approve your app.

First, your back end creates three new random values for this sign-in and stores them with the user’s browser session:

* `state`, which you check in Step 2.
* `nonce`, which you check in Step 4.
* A Proof Key for Code Exchange (PKCE) code verifier. You send its `S256` hash (the code challenge) now and the verifier in Step 3. PKCE with `S256` is required.

The cookie that ties these values to the browser must arrive on the redirect from `auth.claude.com`, so it needs `SameSite=Lax`. It can be a cookie of its own, so your main session cookie can stay `Strict`.

The examples ask for the scopes `openid email`: the user’s identity and email address. The approval page lists **Confirm your identity** and **Share your email address**. To get the user’s name as well, add `profile`. For these scopes, the approval page [doesn’t ask for an organization](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#scopes).

Put your client ID, redirect URI, scopes, `state`, `nonce`, and code challenge in the authorization URL’s query string, with `response_type=code` and `code_challenge_method=S256`. The code verifier stays out of it:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    Build this URL with your application’s code.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    Build this URL with your application’s code.
  </CodeGroupItem>

  ```python Python
  def authorization_request() -> dict:
      state = secrets.token_urlsafe(32)
      nonce = secrets.token_urlsafe(32)
      code_verifier = secrets.token_urlsafe(64)
      code_challenge = create_s256_code_challenge(code_verifier)

      query = urlencode(
          {
              "response_type": "code",
              "client_id": CLIENT_ID,
              "redirect_uri": REDIRECT_URI,
              "scope": "openid email",
              "state": state,
              "nonce": nonce,
              "code_challenge": code_challenge,
              "code_challenge_method": "S256",
          }
      )

      return {
          "state": state,
          "nonce": nonce,
          "code_verifier": code_verifier,
          "authorize_url": f"{AUTH}/oauth/authorize?{query}",
      }


  request = authorization_request()  # on each click, store it in the user's session
  redirect_to = request["authorize_url"]  # answer the click with a 302 to this URL
  ```

  ```typescript TypeScript
  // Call this on each click, and store the result in the user's session.
  function authorizationRequest() {
    const state = randomBytes(32).toString("base64url");
    const nonce = randomBytes(32).toString("base64url");
    const codeVerifier = randomBytes(64).toString("base64url");

    const query = new URLSearchParams({
      response_type: "code",
      client_id: CLIENT_ID,
      redirect_uri: REDIRECT_URI,
      scope: "openid email",
      state,
      nonce,
      code_challenge: createHash("sha256").update(codeVerifier).digest("base64url"),
      code_challenge_method: "S256"
    });

    // Answer the click with a 302 to authorizeUrl
    return { state, nonce, codeVerifier, authorizeUrl: `${AUTH}/oauth/authorize?${query}` };
  }
  ```

  ```csharp C#
  // Call this on each click, and store the result in the user's session.
  Dictionary<string, string> AuthorizationRequest()
  {
      var state = RandomValue(32);
      var nonce = RandomValue(32);
      var codeVerifier = RandomValue(64);

      var authorizeUrl = AuthorizeEndpoint(
          new()
          {
              ["response_type"] = "code",
              ["client_id"] = ClientId,
              ["redirect_uri"] = RedirectUri,
              ["scope"] = "openid email",
              ["state"] = state,
              ["nonce"] = nonce,
              ["code_challenge"] = CodeChallenge(codeVerifier),
              ["code_challenge_method"] = "S256",
          }
      );

      return new()
      {
          ["state"] = state,
          ["nonce"] = nonce,
          ["code_verifier"] = codeVerifier,
          ["authorize_url"] = authorizeUrl, // answer the click with a 302 to this URL
      };
  }
  ```

  ```go Go
  // Call this on each click, and store the result in the user's session.
  func authorizationRequest() signIn {
  	state := rand.Text()
  	nonce := rand.Text()
  	codeVerifier := rand.Text() + rand.Text() // PKCE needs at least 43 characters

  	query := url.Values{
  		"response_type":         {"code"},
  		"client_id":             {clientID},
  		"redirect_uri":          {redirectURI},
  		"scope":                 {"openid email"},
  		"state":                 {state},
  		"nonce":                 {nonce},
  		"code_challenge":        {codeChallenge(codeVerifier)},
  		"code_challenge_method": {"S256"},
  	}

  	return signIn{
  		State:        state,
  		Nonce:        nonce,
  		CodeVerifier: codeVerifier,
  		// Answer the click with a 302 to this URL
  		AuthorizeURL: auth + "/oauth/authorize?" + query.Encode(),
  	}
  }
  ```

  ```java Java
  // Call this on each click, and store the result in the user's session.
  Map<String, String> authorizationRequest() throws Exception {
      var state = randomValue(32);
      var nonce = randomValue(32);
      var codeVerifier = randomValue(64);

      var authorizeUrl = authorizeEndpoint(Map.of(
          "response_type", "code",
          "client_id", CLIENT_ID,
          "redirect_uri", REDIRECT_URI,
          "scope", "openid email",
          "state", state,
          "nonce", nonce,
          "code_challenge", codeChallenge(codeVerifier),
          "code_challenge_method", "S256"));

      return Map.of(
          "state", state,
          "nonce", nonce,
          "code_verifier", codeVerifier,
          "authorize_url", authorizeUrl); // answer the click with a 302 to this URL
  }
  ```

  ```php PHP
  /**
   * Call this on each click, and store the result in the user's session.
   *
   * @return array<string, string>
   */
  function authorizationRequest(): array
  {
      $state = base64Url(random_bytes(32));
      $nonce = base64Url(random_bytes(32));
      $codeVerifier = base64Url(random_bytes(64));

      $query = http_build_query([
          'response_type' => 'code',
          'client_id' => CLIENT_ID,
          'redirect_uri' => REDIRECT_URI,
          'scope' => 'openid email',
          'state' => $state,
          'nonce' => $nonce,
          'code_challenge' => base64Url(hash('sha256', $codeVerifier, binary: true)),
          'code_challenge_method' => 'S256',
      ]);

      return [
          'state' => $state,
          'nonce' => $nonce,
          'code_verifier' => $codeVerifier,
          // Answer the click with a 302 to this URL
          'authorize_url' => AUTH . "/oauth/authorize?{$query}",
      ];
  }
  ```

  ```ruby Ruby
  # Call this on each click, and store the result in the user's session.
  def authorization_request
    state = SecureRandom.urlsafe_base64(32)
    nonce = SecureRandom.urlsafe_base64(32)
    code_verifier = SecureRandom.urlsafe_base64(64)

    query = URI.encode_www_form(
      response_type: "code",
      client_id: CLIENT_ID,
      redirect_uri: REDIRECT_URI,
      scope: "openid email",
      state:,
      nonce:,
      code_challenge: code_challenge(code_verifier),
      code_challenge_method: "S256"
    )

    # Answer the click with a 302 to authorize_url
    {
      "state" => state,
      "nonce" => nonce,
      "code_verifier" => code_verifier,
      "authorize_url" => "#{AUTH}/oauth/authorize?#{query}"
    }
  end
  ```
</CodeGroup>

Three more cases change this step:

* **You want the URL’s values out of the browser:** [Send a pushed authorization request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#pushed-authorization-request). It adds a request from your back end.
* **You need a new ID token later:** [Ask for a refresh token](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#refresh-token).
* **The user is already logged in to your product and is adding Claude as a login:** [Start from a form](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#add-claude-to-an-account), not a link.

## Step 2: Check the callback

After your user approves, `auth.claude.com` redirects their browser to your redirect URI with a one-time code:

```text wrap
https://app.example.com/claude/callback?code=AUTH_CODE&iss=https%3A%2F%2Fidentity.anthropic.com%2Fusers&state=RANDOM_STATE
```

If your user declines, the redirect carries an error instead of a code:

```text wrap
https://app.example.com/claude/callback?error=access_denied&error_description=the+user+declined+the+request&iss=https%3A%2F%2Fidentity.anthropic.com%2Fusers&state=RANDOM_STATE
```

Check every callback. If `state` or `iss` is missing or doesn’t match, stop. Redirect to an error page so that the code isn’t left in the address bar. To confirm that the callback answers your request, make these checks in order:

1. **Check `state`.** It must match the value you stored in Step 1. Read that value from this browser’s own session. If you look it up by the callback’s `state`, a forwarded link can sign your user in as someone else.
2. **Check `iss`.** It names the sign-in’s issuer. After URL decoding, it must be exactly `https://identity.anthropic.com/users`, even though the redirect comes from `auth.claude.com`.
3. **Check for `error`.** If it’s present, stop and tell your user that the sign-in didn’t complete. Don’t assume that they declined, because you also get `access_denied` when they [can’t approve the request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#errors).

If the checks pass and there is a `code`, do Step 3 right away: the code is single-use and expires after 5 minutes.

## Step 3: Exchange the code for an ID token

Send the code, the code verifier, and your client assertion to the token endpoint, `https://auth.claude.com/v1/oauth/token`. The ID token never passes through the browser.

An authentication library might skip security checks if you replace its token request with this one. First, see [If you use an authentication library](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#authentication-library).

This example uses the callback’s query parameters and the values you stored in Step 1:

<CodeGroup exclude="shell:CLI">
  ```bash cURL
  # Send this only after you check the callback's state, iss, and error
  curl https://auth.claude.com/v1/oauth/token \
    -H "content-type: application/json" \
    -d @- <<'JSON'
  {
    "grant_type": "authorization_code",
    "code": "AUTH_CODE",
    "code_verifier": "ORIGINAL_CODE_VERIFIER",
    "redirect_uri": "https://app.example.com/claude/callback",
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
  def handle_callback(stored: dict, params: dict) -> str:
      if not secrets.compare_digest(
          params.get("state", "").encode(), stored["state"].encode()
      ):
          raise ValueError("state does not match")  # redirect to your error page
      if params.get("iss") != "https://identity.anthropic.com/users":
          raise ValueError("iss does not match")  # redirect to your error page
      if "error" in params:  # for example access_denied
          raise PermissionError(params["error"])
      code = params["code"]  # single-use, expires after 5 minutes
      response = httpx.post(
          f"{AUTH}/v1/oauth/token",
          json={
              "grant_type": "authorization_code",
              "code": code,
              "code_verifier": stored["code_verifier"],
              "redirect_uri": REDIRECT_URI,
              "client_id": CLIENT_ID,
              "client_assertion_type": JWT_BEARER,
              "client_assertion": client_assertion(),
          },
      )
      response.raise_for_status()
      # Validate the ID token before you use its claims
      return response.json()["id_token"]
  ```

  ```typescript TypeScript
  async function handleCallback(
    stored: { state: string; codeVerifier: string },
    params: URLSearchParams
  ) {
    const received = new TextEncoder().encode(params.get("state") ?? "");
    const expected = new TextEncoder().encode(stored.state);
    if (
      !stored.state ||
      received.length !== expected.length ||
      !timingSafeEqual(received, expected)
    ) {
      throw new Error("state does not match"); // redirect to your error page
    }
    if (params.get("iss") !== "https://identity.anthropic.com/users") {
      throw new Error("iss does not match"); // redirect to your error page
    }
    if (params.has("error")) {
      throw new Error(`Sign-in failed: ${params.get("error")}`); // for example access_denied
    }
    const code = params.get("code"); // single-use, expires after 5 minutes
    if (!code) {
      throw new Error("code is missing");
    }

    const response = await postJson("/v1/oauth/token", {
      grant_type: "authorization_code",
      code,
      code_verifier: stored.codeVerifier,
      redirect_uri: REDIRECT_URI,
      client_id: CLIENT_ID,
      client_assertion_type: JWT_BEARER,
      client_assertion: await clientAssertion()
    });
    // Validate the ID token before you use its claims
    return response.id_token as string;
  }
  ```

  ```csharp C#
  async Task<string> HandleCallback(
      Dictionary<string, string> stored,
      Dictionary<string, string> parameters
  )
  {
      var received = Encoding.UTF8.GetBytes(parameters.GetValueOrDefault("state", ""));
      if (!CryptographicOperations.FixedTimeEquals(received, Encoding.UTF8.GetBytes(stored["state"])))
      {
          // Redirect to your error page
          throw new InvalidOperationException("state does not match");
      }
      if (parameters.GetValueOrDefault("iss") != "https://identity.anthropic.com/users")
      {
          // Redirect to your error page
          throw new InvalidOperationException("iss does not match");
      }
      if (parameters.TryGetValue("error", out var error)) // for example access_denied
      {
          throw new InvalidOperationException($"Sign-in failed: {error}");
      }

      var response = await PostJson(
          "/v1/oauth/token",
          new()
          {
              ["grant_type"] = "authorization_code",
              ["code"] = parameters["code"], // single-use, expires after 5 minutes
              ["code_verifier"] = stored["code_verifier"],
              ["redirect_uri"] = RedirectUri,
              ["client_id"] = ClientId,
              ["client_assertion_type"] = JwtBearer,
              ["client_assertion"] = await ClientAssertion(),
          }
      );
      // Validate the ID token before you use its claims
      return response.GetProperty("id_token").GetString()!;
  }
  ```

  ```go Go
  func handleCallback(stored signIn, params url.Values) (string, error) {
  	received := []byte(params.Get("state"))
  	if stored.State == "" || subtle.ConstantTimeCompare(received, []byte(stored.State)) != 1 {
  		return "", errors.New("state does not match") // redirect to your error page
  	}
  	if params.Get("iss") != "https://identity.anthropic.com/users" {
  		return "", errors.New("iss does not match") // redirect to your error page
  	}
  	if params.Has("error") { // for example access_denied
  		return "", fmt.Errorf("sign-in failed: %s", params.Get("error"))
  	}
  	code := params.Get("code") // single-use, expires after 5 minutes
  	if code == "" {
  		return "", errors.New("code is missing")
  	}
  	assertion, err := clientAssertion()
  	if err != nil {
  		return "", err
  	}

  	var result struct {
  		IDToken string `json:"id_token"`
  	}
  	err = postJSON("/v1/oauth/token", map[string]string{
  		"grant_type":            "authorization_code",
  		"code":                  code,
  		"code_verifier":         stored.CodeVerifier,
  		"redirect_uri":          redirectURI,
  		"client_id":             clientID,
  		"client_assertion_type": jwtBearer,
  		"client_assertion":      assertion,
  	}, &result)
  	// Validate the ID token before you use its claims
  	return result.IDToken, err
  }
  ```

  ```java Java
  String handleCallback(Map<String, String> stored, Map<String, String> params) throws Exception {
      var received = params.getOrDefault("state", "").getBytes(StandardCharsets.UTF_8);
      if (!MessageDigest.isEqual(received, stored.get("state").getBytes(StandardCharsets.UTF_8))) {
          throw new IllegalStateException("state does not match"); // redirect to your error page
      }
      if (!"https://identity.anthropic.com/users".equals(params.get("iss"))) {
          throw new IllegalStateException("iss does not match"); // redirect to your error page
      }
      if (params.containsKey("error")) { // for example access_denied
          throw new IllegalStateException("Sign-in failed: " + params.get("error"));
      }

      var response = postJson("/v1/oauth/token", Map.of(
          "grant_type", "authorization_code",
          "code", params.get("code"), // single-use, expires after 5 minutes
          "code_verifier", stored.get("code_verifier"),
          "redirect_uri", REDIRECT_URI,
          "client_id", CLIENT_ID,
          "client_assertion_type", JWT_BEARER,
          "client_assertion", clientAssertion()));
      // Validate the ID token before you use its claims
      return response.get("id_token").asText();
  }
  ```

  ```php PHP
  /**
   * @param array<string, string> $stored
   * @param array<string, mixed> $params
   */
  function handleCallback(array $stored, array $params): string
  {
      $state = $params['state'] ?? null;
      if (!is_string($state) || !hash_equals($stored['state'], $state)) {
          throw new \RuntimeException('state does not match'); // redirect to your error page
      }
      if (($params['iss'] ?? null) !== 'https://identity.anthropic.com/users') {
          throw new \RuntimeException('iss does not match'); // redirect to your error page
      }
      if (isset($params['error'])) { // for example access_denied
          throw new \RuntimeException('Sign-in failed: ' . json_encode($params['error']));
      }
      $code = $params['code'] ?? null; // single-use, expires after 5 minutes
      if (!is_string($code)) {
          throw new \RuntimeException('code is missing');
      }

      /** @var array{id_token: string} $response */
      $response = postJson('/v1/oauth/token', [
          'grant_type' => 'authorization_code',
          'code' => $code,
          'code_verifier' => $stored['code_verifier'],
          'redirect_uri' => REDIRECT_URI,
          'client_id' => CLIENT_ID,
          'client_assertion_type' => JWT_BEARER,
          'client_assertion' => clientAssertion(),
      ]);

      // Validate the ID token before you use its claims
      return $response['id_token'];
  }
  ```

  ```ruby Ruby
  def handle_callback(stored, params)
    unless OpenSSL.secure_compare(params["state"].to_s, stored.fetch("state"))
      raise "state does not match" # redirect to your error page
    end
    unless params["iss"] == "https://identity.anthropic.com/users"
      raise "iss does not match" # redirect to your error page
    end
    raise "Sign-in failed: #{params["error"]}" if params.key?("error") # for example access_denied

    response = post_json("/v1/oauth/token", {
      grant_type: "authorization_code",
      code: params.fetch("code"), # single-use, expires after 5 minutes
      code_verifier: stored.fetch("code_verifier"),
      redirect_uri: REDIRECT_URI,
      client_id: CLIENT_ID,
      client_assertion_type: JWT_BEARER,
      client_assertion:
    })
    # Validate the ID token before you use its claims
    response.fetch("id_token")
  end
  ```
</CodeGroup>

The response holds the ID token. Sign-in doesn’t need `access_token`:

```json
{
  "access_token": "EXAMPLE_ACCESS_TOKEN",
  "token_type": "Bearer",
  "expires_in": 3600,
  "id_token": "EXAMPLE_ID_TOKEN",
  "scope": "openid email"
}
```

## Step 4: Validate the ID token

The ID token is a JWT: a set of facts about your user, called claims, that Anthropic signs. The examples don’t cover this step. Use a JWT library to verify the signature, and give it two things:

* **The keys:** Anthropic’s public keys are at the `jwks_uri` in the [discovery document](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#discovery-document-values).
* **The signing algorithm:** Allow only the one that your app uses, not every algorithm in the discovery document. That’s ES256 unless you switched your app to RS256.

Then, reject the ID token unless all of the following are true:

* `iss` is `https://identity.anthropic.com/users`.
* `aud` is your client ID.
* `exp` is in the future.
* `nonce` matches the value you stored in Step 1.

Most JWT libraries check the signature and `exp`. Many check `iss` and `aud` only when you pass the expected values, so pass them. Compare `nonce` yourself. For every claim, see [ID token claims](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#id-token-claims).

If your library rejects the algorithm or you don’t use a library, see [Verify ID token signatures](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures).

## Step 5: Create or link your user’s account

Look up your user’s account by the ID token’s `sub` claim, not the email address. `sub` stays the same each time a person signs in to one OAuth app. Each app receives a different `sub` for the same person, including your own test and production apps.

If an account has that `sub`, start your own session for your user.

If the `sub` is new, check whether an account already has the [same email address](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#compare-email-addresses) so that your user doesn’t get a second account. This check needs the `email` scope. Then, check the ID token’s [`email_verified` claim](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#email-verified), which is either `true` or absent:

* **No account has the address:** [Present your privacy policy and your own terms](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#sign-in-data). Then, create an account.
* **An account has the address, and `email_verified` is `true`:** Use that account. Your user doesn’t need to log in to it.
* **An account has the address, and `email_verified` is absent:** Require your user to log in to that account once to prove that it’s theirs, even if the browser is already logged in to it. If they log in to another account, don’t link it.

<Warning>
  Don’t store the `sub` on an account only because the browser is logged in to it. First, see [If a logged-in user adds Claude to their account](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#add-claude-to-an-account).
</Warning>

Store the `sub` on the new or existing account. Then, start your own session for your user.

### Compare email addresses

Look up accounts by the ID token’s `email` claim, ignoring case. Your database might also match addresses that aren’t the same, which could let your user into another person’s account. Compare each returned address with the claim in your code:

1. Lowercase only the letters A to Z in both addresses. Don’t use a built-in case function, which might also change other letters.
2. Check that the whole addresses are identical. Don’t remove dots or anything after a `+`.

If the addresses differ, that account doesn’t have your user’s address. Leave it unchanged.

Don’t upsert on the address or let an authentication library link accounts by email address unless it follows every rule in this step.

## Plan for lost access to Claude

Give every account another way to log in. Some people in Claude Enterprise organizations [can’t sign in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#errors), even if they signed up that way earlier.

Anthropic doesn’t notify your app when your user deletes their Claude account. After that, they can no longer sign in with Claude. You decide what to do with their account in your product.

## Follow the terms for Sign-In Data

Under Section 2 of the [Linked Identity Terms](https://www.anthropic.com/legal/linked-identity-terms), you must maintain a privacy policy that covers Sign-In Data, such as name and email address. Present that policy and your own terms to your user before creating an account for them. You must delete Sign-In Data within 30 days after their account with you closes or at their request, unless law requires you to keep it.

## Special cases

### If an app waits for the sign-in’s result

Don’t receive the callback on your back end and send the result to the waiting app, such as by polling. A matching `state` doesn’t show who approved. Anyone can start a sign-in, send its link to someone else, and be signed in as them once they approve.

Instead, complete the sign-in on the device that started it:

1. Do Step 1 in the app. Create and store `state`, `nonce`, and the code verifier there, and open the authorization URL in a browser. For a confidential client, put the values in the URL because the app doesn’t hold the client assertion that a [pushed authorization request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#pushed-authorization-request) needs.
2. Receive the callback in the app, and check `state` and `iss` there.
3. Do Steps 3 to 5 where your client type allows.

The kind of app determines the redirect URI:

* **Desktop or CLI app:** It can use a [local redirect URI](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#local-redirect-uris).
* **Mobile app:** It can use its own HTTPS redirect URI that opens the app. If that URI opens in a browser instead, have the server at that URI discard the code and redirect to an error page.

The client type determines where Steps 3 to 5 run:

* **Public client:** Do them in the app.
* **Confidential client:** Send the code, code verifier, `nonce`, and redirect URI to your back end for those steps. Return your session in the response body, not as a cookie.

If the app opens your own login page instead, that page must act as the app’s OAuth server, as [RFC 8252](https://www.rfc-editor.org/rfc/rfc8252) describes:

1. The app sends its own `state` and code challenge.
2. Your page passes the app only a single-use code, and only by redirecting to a registered URI that the app receives on the device. Match that URI exactly, except for a local URI’s port. If an HTTPS URI opens in a browser instead, have its server discard the code and redirect to an error page.
3. The app checks `state` on return and redeems the code with its verifier.

These rules apply to both routes:

* Never let anyone paste the callback’s URL, or a code from the callback, into the app.
* If the callback can’t reach the device that started the sign-in, as with a chatbot, don’t start sign-ins there.
* Don’t start sign-ins on a page that identifies a chatbot’s or app’s user from something a person can forward. Examples are a token in the page’s URL and a code from the chatbot or app.
* For a CLI over SSH, have the user forward the local redirect URI’s port.

### If a logged-in user adds Claude to their account

Someone can trick your user’s browser into logging in to the wrong account, such as with an emailed sign-in link. If you then link Claude to that account, your user’s later sign-ins go there. To let a logged-in user add Claude as a way to log in, change the steps as follows:

1. Start Step 1 from a `POST` form, not a plain link. Cover the form with your cross-site request forgery (CSRF) protection. Use a token tied to the session.
2. Show the account’s verified email address on the form so that the user sees which account it is. Don’t let other sites show the form in a frame.
3. Put the account’s ID in the form. When the form arrives, continue only if that ID matches the account that’s logged in to this browser’s session. Store the session’s account ID on your server with `state`, `nonce`, and the code verifier.
4. Redirect from the form with status 302 or 303 because a 307 sends the form’s contents on. If your Content Security Policy has a `form-action` directive, add `https://auth.claude.com` to it.
5. Before Step 3, check that the stored account is still the one logged in to this browser’s session. If it isn’t, or if no one is logged in, redirect to an error page and don’t exchange the code.
6. In Step 5, skip the email lookup and store the `sub` on that account. If another account already has that `sub`, show an error instead.
7. After you link the account or show an error, delete the values that you stored in item 3 so that nobody can reuse them.

### If you use an authentication library

If you replace the library’s token request with your own, the library might skip the checks in Steps 2 and 4, including the signature. NextAuth.js v4 does. In that case, make the checks yourself. Before you let a library link accounts, see [Compare email addresses](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#compare-email-addresses).

### If you want to keep the values out of the browser

With a pushed authorization request (PAR), your back end sends the values to `auth.claude.com` with its client assertion and receives a short-lived `request_uri`. The browser then carries only your client ID and the `request_uri`. A [public client](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#public-clients) leaves out the client assertion.

<CodeGroup exclude="shell:CLI">
  ```bash cURL
  curl https://auth.claude.com/v1/oauth/par \
    -H "content-type: application/json" \
    -d @- <<'JSON'
  {
    "response_type": "code",
    "client_id": "clid_01ABcDeFgHiJkLmNoPqRsTuV",
    "redirect_uri": "https://app.example.com/claude/callback",
    "scope": "openid email",
    "state": "RANDOM_STATE",
    "nonce": "RANDOM_NONCE",
    "code_challenge": "BASE64URL_SHA256_OF_VERIFIER",
    "code_challenge_method": "S256",
    "client_assertion_type": "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
    "client_assertion": "YOUR_CLIENT_ASSERTION_JWT"
  }
  JSON
  ```

  <CodeGroupItem language="CLI">
    The `ant` CLI has no command for `auth.claude.com`. Send the request with cURL or in your application’s language.
  </CodeGroupItem>

  ```python Python
  def push_authorization_request() -> dict:
      state = secrets.token_urlsafe(32)
      nonce = secrets.token_urlsafe(32)
      code_verifier = secrets.token_urlsafe(64)
      code_challenge = create_s256_code_challenge(code_verifier)

      response = httpx.post(
          f"{AUTH}/v1/oauth/par",
          json={
              "response_type": "code",
              "client_id": CLIENT_ID,
              "redirect_uri": REDIRECT_URI,
              "scope": "openid email",
              "state": state,
              "nonce": nonce,
              "code_challenge": code_challenge,
              "code_challenge_method": "S256",
              "client_assertion_type": JWT_BEARER,
              "client_assertion": client_assertion(),
          },
      )
      response.raise_for_status()  # on an error, do not redirect the browser

      return {
          "state": state,
          "nonce": nonce,
          "code_verifier": code_verifier,
          "request_uri": response.json()["request_uri"],  # valid for 600 seconds
      }


  par = push_authorization_request()  # on each click, store it in the user's session
  ```

  ```typescript TypeScript
  // Call this on each click, and store the result in the user's session.
  async function pushAuthorizationRequest() {
    const state = randomBytes(32).toString("base64url");
    const nonce = randomBytes(32).toString("base64url");
    const codeVerifier = randomBytes(64).toString("base64url");

    // On an error, do not redirect the browser
    const response = await postJson("/v1/oauth/par", {
      response_type: "code",
      client_id: CLIENT_ID,
      redirect_uri: REDIRECT_URI,
      scope: "openid email",
      state,
      nonce,
      code_challenge: createHash("sha256").update(codeVerifier).digest("base64url"),
      code_challenge_method: "S256",
      client_assertion_type: JWT_BEARER,
      client_assertion: await clientAssertion()
    });

    // The request URI is valid for 600 seconds
    return { state, nonce, codeVerifier, requestUri: response.request_uri as string };
  }
  ```

  ```csharp C#
  // Call this on each click, and store the result in the user's session.
  async Task<Dictionary<string, string>> PushAuthorizationRequest()
  {
      var state = RandomValue(32);
      var nonce = RandomValue(32);
      var codeVerifier = RandomValue(64);

      // On an error, do not redirect the browser
      var response = await PostJson(
          "/v1/oauth/par",
          new()
          {
              ["response_type"] = "code",
              ["client_id"] = ClientId,
              ["redirect_uri"] = RedirectUri,
              ["scope"] = "openid email",
              ["state"] = state,
              ["nonce"] = nonce,
              ["code_challenge"] = CodeChallenge(codeVerifier),
              ["code_challenge_method"] = "S256",
              ["client_assertion_type"] = JwtBearer,
              ["client_assertion"] = await ClientAssertion(),
          }
      );

      return new()
      {
          ["state"] = state,
          ["nonce"] = nonce,
          ["code_verifier"] = codeVerifier,
          ["request_uri"] = response.GetProperty("request_uri").GetString()!, // valid for 600 seconds
      };
  }
  ```

  ```go Go
  // Call this on each click, and store the result in the user's session.
  func pushAuthorizationRequest() (signIn, error) {
  	state := rand.Text()
  	nonce := rand.Text()
  	codeVerifier := rand.Text() + rand.Text() // PKCE needs at least 43 characters
  	assertion, err := clientAssertion()
  	if err != nil {
  		return signIn{}, err
  	}

  	var result struct {
  		RequestURI string `json:"request_uri"` // valid for 600 seconds
  	}
  	err = postJSON("/v1/oauth/par", map[string]string{
  		"response_type":         "code",
  		"client_id":             clientID,
  		"redirect_uri":          redirectURI,
  		"scope":                 "openid email",
  		"state":                 state,
  		"nonce":                 nonce,
  		"code_challenge":        codeChallenge(codeVerifier),
  		"code_challenge_method": "S256",
  		"client_assertion_type": jwtBearer,
  		"client_assertion":      assertion,
  	}, &result)
  	if err != nil {
  		return signIn{}, err // do not redirect the browser
  	}

  	return signIn{
  		State:        state,
  		Nonce:        nonce,
  		CodeVerifier: codeVerifier,
  		RequestURI:   result.RequestURI,
  	}, nil
  }
  ```

  ```java Java
  // Call this on each click, and store the result in the user's session.
  Map<String, String> pushAuthorizationRequest() throws Exception {
      var state = randomValue(32);
      var nonce = randomValue(32);
      var codeVerifier = randomValue(64);

      // On an error, do not redirect the browser
      var response = postJson("/v1/oauth/par", Map.of(
          "response_type", "code",
          "client_id", CLIENT_ID,
          "redirect_uri", REDIRECT_URI,
          "scope", "openid email",
          "state", state,
          "nonce", nonce,
          "code_challenge", codeChallenge(codeVerifier),
          "code_challenge_method", "S256",
          "client_assertion_type", JWT_BEARER,
          "client_assertion", clientAssertion()));

      return Map.of(
          "state", state,
          "nonce", nonce,
          "code_verifier", codeVerifier,
          "request_uri", response.get("request_uri").asText()); // valid for 600 seconds
  }
  ```

  ```php PHP
  /**
   * Call this on each click, and store the result in the user's session.
   *
   * @return array<string, string>
   */
  function pushAuthorizationRequest(): array
  {
      $state = base64Url(random_bytes(32));
      $nonce = base64Url(random_bytes(32));
      $codeVerifier = base64Url(random_bytes(64));

      // On an error, do not redirect the browser
      /** @var array{request_uri: string} $response */
      $response = postJson('/v1/oauth/par', [
          'response_type' => 'code',
          'client_id' => CLIENT_ID,
          'redirect_uri' => REDIRECT_URI,
          'scope' => 'openid email',
          'state' => $state,
          'nonce' => $nonce,
          'code_challenge' => base64Url(hash('sha256', $codeVerifier, binary: true)),
          'code_challenge_method' => 'S256',
          'client_assertion_type' => JWT_BEARER,
          'client_assertion' => clientAssertion(),
      ]);

      return [
          'state' => $state,
          'nonce' => $nonce,
          'code_verifier' => $codeVerifier,
          'request_uri' => $response['request_uri'], // valid for 600 seconds
      ];
  }
  ```

  ```ruby Ruby
  # Call this on each click, and store the result in the user's session.
  def push_authorization_request
    state = SecureRandom.urlsafe_base64(32)
    nonce = SecureRandom.urlsafe_base64(32)
    code_verifier = SecureRandom.urlsafe_base64(64)

    # On an error, do not redirect the browser
    response = post_json("/v1/oauth/par", {
      response_type: "code",
      client_id: CLIENT_ID,
      redirect_uri: REDIRECT_URI,
      scope: "openid email",
      state:,
      nonce:,
      code_challenge: code_challenge(code_verifier),
      code_challenge_method: "S256",
      client_assertion_type: JWT_BEARER,
      client_assertion:
    })

    # The request URI is valid for 600 seconds
    {
      "state" => state,
      "nonce" => nonce,
      "code_verifier" => code_verifier,
      "request_uri" => response.fetch("request_uri")
    }
  end
  ```
</CodeGroup>

`auth.claude.com` responds with HTTP 201:

```json
{
  "request_uri": "urn:ietf:params:oauth:request_uri:EXAMPLE",
  "expires_in": 600
}
```

Redirect the browser with the client ID and the `request_uri`:

<CodeGroup exclude="shell:cURL, shell:CLI">
  <CodeGroupItem language="cURL">
    Build this URL with your application’s code.
  </CodeGroupItem>

  <CodeGroupItem language="CLI">
    Build this URL with your application’s code.
  </CodeGroupItem>

  ```python Python
  def authorize_url(par: dict) -> str:
      query = urlencode({"client_id": CLIENT_ID, "request_uri": par["request_uri"]})
      return f"{AUTH}/oauth/authorize?{query}"


  redirect_to = authorize_url(par)  # answer the click with a 302 to this URL
  ```

  ```typescript TypeScript
  // Answer the click with a 302 to this URL
  function authorizeUrl(par: { requestUri: string }) {
    const query = new URLSearchParams({ client_id: CLIENT_ID, request_uri: par.requestUri });
    return `${AUTH}/oauth/authorize?${query}`;
  }
  ```

  ```csharp C#
  // Answer the click with a 302 to this URL
  string AuthorizeUrl(Dictionary<string, string> par) =>
      AuthorizeEndpoint(new() { ["client_id"] = ClientId, ["request_uri"] = par["request_uri"] });
  ```

  ```go Go
  // Answer the click with a 302 to this URL
  func authorizeURL(par signIn) string {
  	query := url.Values{"client_id": {clientID}, "request_uri": {par.RequestURI}}
  	return auth + "/oauth/authorize?" + query.Encode()
  }
  ```

  ```java Java
  // Answer the click with a 302 to this URL
  String authorizeUrl(Map<String, String> par) {
      return authorizeEndpoint(Map.of("client_id", CLIENT_ID, "request_uri", par.get("request_uri")));
  }
  ```

  ```php PHP
  /**
   * Answer the click with a 302 to this URL.
   *
   * @param array<string, string> $par
   */
  function authorizeUrl(array $par): string
  {
      $query = http_build_query(['client_id' => CLIENT_ID, 'request_uri' => $par['request_uri']]);

      return AUTH . "/oauth/authorize?{$query}";
  }
  ```

  ```ruby Ruby
  # Answer the click with a 302 to this URL
  def authorize_url(par)
    query = URI.encode_www_form(client_id: CLIENT_ID, request_uri: par.fetch("request_uri"))
    "#{AUTH}/oauth/authorize?#{query}"
  end
  ```
</CodeGroup>

Steps 2 to 4 use the `state`, `nonce`, and code verifier that you stored.

### If you need a refresh token

A refresh gives your app a new ID token without sending the user back to Claude. To get a refresh token, follow these steps:

1. On the app’s **Permissions** tab, turn on **Offline access**.
2. In Step 1, add `offline_access` to `scope`. The approval page then asks the user to let your app keep this access without signing in again.
3. In Step 3, keep the `refresh_token` that the response adds. In Step 5, store it with the user’s `sub` in place of any earlier one.

To use it, see [Refresh rules](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#refresh-rules) and [ID tokens from a refresh](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#id-tokens-from-a-refresh). The token belongs to a [sign-in connection](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-connections), which you or the user can end.

## Next steps

<CardGroup cols={2}>
  <Card title="Set up and publish your sign-in app" icon="rocket" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#manage-test-users">
    Add test users, and then publish the app so that any Claude user can sign in
  </Card>

  <Card title="Let people sign up from your connector" icon="link" href="https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-from-your-connector">
    Run these steps on your connector’s authorization server
  </Card>
</CardGroup>
