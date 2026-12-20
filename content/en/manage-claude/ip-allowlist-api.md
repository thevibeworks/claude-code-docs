---
title: Manage the IP allowlist with the Admin API
url: https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api
description: Read and replace your organization's IP allowlist from the systems that manage your networks.
featureMetadata:
  status: beta
  betaHeader: admin-ip-allowlist-2026-10-22
---

Suppose your organization’s [IP allowlist](https://platform.claude.com/docs/en/manage-claude/ip-allowlist) is on and your office moves to a new IP address. The allowlist blocks requests from that address until someone adds it. With the Admin API, your own systems can make that change or any other change to the list, such as removing ranges that you no longer use. They can also read the list to audit it.

The API changes the same list as the settings page in the Claude Console or claude.ai. It can’t turn the allowlist on or off. Someone who manages the allowlist, such as an admin or owner, does that in settings: see [Turn on the allowlist](https://platform.claude.com/docs/en/manage-claude/ip-allowlist#turn-on-the-allowlist).

## Before you begin

Get a credential for the organization whose list you want to manage. The credential depends on the type of organization.

### Claude Console organizations

If you have an individual account in the Claude Console, first [set up an organization](https://platform.claude.com/docs/en/manage-claude/admin-api#availability). Then, use any of the [Admin API credentials](https://platform.claude.com/docs/en/manage-claude/admin-api#authentication) to read and replace the list:

* An [access token with the `org:admin` scope](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#get-a-token-with-the-org-admin-scope), which the examples on this page use
* A [personal key or service account key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types)
* A [Console Admin API key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-console-organization)

If you use a personal key or service account key, choose one that isn’t scoped to a workspace and whose linked account has the admin role.

### Claude Enterprise organizations

Your primary owner [creates an Enterprise Admin API key](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization) in claude.ai, in the organization whose list you want to manage. The key reaches only that organization’s list and needs one of these scopes:

| Scope | What it allows |
| ----- | ----- |
| `read:ip_allowlist` | Read the list |
| `write:ip_allowlist` | Read and replace the list |
| `read:org_audit` | Read the list and [other organization data](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#across-several-apis) |

## Update the list

A write replaces the whole list, so read the list first, and then send the full list that you want. If you’re replacing a range that is in use, follow the steps in [If you move traffic to a new range](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api#if-you-move-traffic-to-a-new-range) instead.

Every request must include the [`anthropic-version` header](https://platform.claude.com/docs/en/api/versioning) and the [beta header](https://platform.claude.com/docs/en/api/beta-headers) `anthropic-beta: admin-ip-allowlist-2026-10-22`. While the allowlist is on, send requests from an address that is on the list. IPv4 and IPv6 each need their own range. The SDK and the `ant` CLI send the beta header for you. They read a token from `ANTHROPIC_AUTH_TOKEN` or a key from `ANTHROPIC_API_KEY`. When both are set, they send the key, so unset it to use a token.

<Steps>
  <Step title="Read the current list">
    Send `GET /v1/organizations/ip_allowlist`:

    <CodeGroup>
      <CodeGroupItem>
        Set the `ANTHROPIC_AUTH_TOKEN` environment variable to your [access token](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#get-a-token-with-the-org-admin-scope). To use a key, such as an Enterprise Admin API key, send it in the `x-api-key` header in place of `authorization`.

        ```bash cURL
        curl "https://api.anthropic.com/v1/organizations/ip_allowlist" \
          -H "authorization: Bearer $ANTHROPIC_AUTH_TOKEN" \
          -H "anthropic-version: 2026-10-21" \
          -H "anthropic-beta: admin-ip-allowlist-2026-10-22"
        ```
      </CodeGroupItem>

      ```bash CLI
      ant beta:organization:ip-allowlist retrieve
      ```

      ```python Python
      client = anthropic.Anthropic()

      allowlist = client.beta.organization.ip_allowlist.retrieve()

      print(f"ranges: {', '.join(allowlist.ip_ranges)}")
      print(f"version: {allowlist.ip_ranges_version}")
      ```

      ```typescript TypeScript
      const client = new Anthropic();

      const allowlist = await client.beta.organization.ipAllowlist.retrieve();

      console.log(`ranges: ${allowlist.ip_ranges.join(", ")}`);
      console.log(`version: ${allowlist.ip_ranges_version}`);
      ```

      ```csharp C#
      AnthropicClient client = new();

      var allowlist = await client.Beta.Organization.IPAllowlist.Retrieve();

      Console.WriteLine($"ranges: {string.Join(", ", allowlist.IPRanges)}");
      Console.WriteLine($"version: {allowlist.IPRangesVersion}");
      ```

      ```go Go
      client := anthropic.NewClient()

      allowlist, err := client.Beta.Organization.IPAllowlist.Get(context.Background(), anthropic.BetaOrganizationIPAllowlistGetParams{})
      if err != nil {
      	log.Fatal(err)
      }

      fmt.Printf("ranges: %s\n", strings.Join(allowlist.IPRanges, ", "))
      fmt.Printf("version: %s\n", allowlist.IPRangesVersion)
      ```

      ```java Java
      AnthropicClient client = AnthropicOkHttpClient.fromEnv();

      var allowlist = client.beta().organization().ipAllowlist().retrieve();

      IO.println("ranges: " + String.join(", ", allowlist.ipRanges()));
      IO.println("version: " + allowlist.ipRangesVersion());
      ```

      ```php PHP
      $client = new Client();

      $allowlist = $client->beta->organization->ipAllowlist->retrieve();

      echo 'ranges: ' . implode(', ', $allowlist->ipRanges) . "\n";
      echo "version: {$allowlist->ipRangesVersion}\n";
      ```

      ```ruby Ruby
      client = Anthropic::Client.new

      allowlist = client.beta.organization.ip_allowlist.retrieve

      puts "ranges: #{allowlist.ip_ranges.join(", ")}"
      puts "version: #{allowlist.ip_ranges_version}"
      ```

      ```rust Rust
      // cargo add anthropic --features admin
      let client = Client::from_env()?;

      let params = IpAllowlistRetrieveParams::new();
      let allowlist = client
          .beta()
          .organization()
          .ip_allowlist()
          .retrieve(params)
          .await?;

      println!("ranges: {}", allowlist.ip_ranges.join(", "));
      println!("version: {}", allowlist.ip_ranges_version);
      ```
    </CodeGroup>

    The response has the ranges, a version that identifies this list, and the state of the allowlist:

    ```json
    {
      "type": "ip_allowlist",
      "ip_ranges": ["198.51.100.0/24", "203.0.113.0/24"],
      "ip_ranges_version": "09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8",
      "enforcement": {
        "type": "enabled",
        "admin_access": { "type": "any_address" }
      }
    }
    ```

    `enforcement.type` is `enabled` when the allowlist is on. When the allowlist is off, `enforcement` is `{ "type": "disabled" }`. Before your first write, use `admin_access` to check that you have [a way back in](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api#keep-a-way-back-in).
  </Step>

  <Step title="Send the new list">
    <Warning>
      Any range that you leave out is removed, so one request can block your users and your other systems.
    </Warning>

    The API checks only that the list keeps the address you send the request from, and only while the allowlist is on. You can’t add back a removed range that is over the [allowlist limits](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api#limits).

    Send `POST /v1/organizations/ip_allowlist` with every range that the list should hold and the `ip_ranges_version` from your read. Both fields are required. Write each range in the allowlist’s [entry format](https://platform.claude.com/docs/en/manage-claude/ip-allowlist#entry-format). This example keeps both ranges and adds one:

    <CodeGroup>
      ```bash cURL
      curl "https://api.anthropic.com/v1/organizations/ip_allowlist" \
        -H "authorization: Bearer $ANTHROPIC_AUTH_TOKEN" \
        -H "anthropic-version: 2026-10-21" \
        -H "anthropic-beta: admin-ip-allowlist-2026-10-22" \
        -H "content-type: application/json" \
        -d '{
          "ip_ranges": ["198.51.100.0/24", "203.0.113.0/24", "2001:db8::/48"],
          "ip_ranges_version": "09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8"
        }'
      ```

      ```bash CLI
      ant beta:organization:ip-allowlist update \
        --ip-range 198.51.100.0/24 \
        --ip-range 203.0.113.0/24 \
        --ip-range 2001:db8::/48 \
        --ip-ranges-version 09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8
      ```

      ```python Python
      client = anthropic.Anthropic()

      allowlist = client.beta.organization.ip_allowlist.update(
          ip_ranges=["198.51.100.0/24", "203.0.113.0/24", "2001:db8::/48"],
          ip_ranges_version="09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8",
      )

      print(f"ranges: {', '.join(allowlist.ip_ranges)}")
      print(f"version: {allowlist.ip_ranges_version}")
      ```

      ```typescript TypeScript
      const client = new Anthropic();

      const allowlist = await client.beta.organization.ipAllowlist.update({
        ip_ranges: ["198.51.100.0/24", "203.0.113.0/24", "2001:db8::/48"],
        ip_ranges_version: "09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8"
      });

      console.log(`ranges: ${allowlist.ip_ranges.join(", ")}`);
      console.log(`version: ${allowlist.ip_ranges_version}`);
      ```

      ```csharp C#
      AnthropicClient client = new();

      var allowlist = await client.Beta.Organization.IPAllowlist.Update(new()
      {
          IPRanges = ["198.51.100.0/24", "203.0.113.0/24", "2001:db8::/48"],
          IPRangesVersion = "09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8"
      });

      Console.WriteLine($"ranges: {string.Join(", ", allowlist.IPRanges)}");
      Console.WriteLine($"version: {allowlist.IPRangesVersion}");
      ```

      ```go Go
      client := anthropic.NewClient()

      allowlist, err := client.Beta.Organization.IPAllowlist.Update(context.Background(), anthropic.BetaOrganizationIPAllowlistUpdateParams{
      	IPRanges:        []string{"198.51.100.0/24", "203.0.113.0/24", "2001:db8::/48"},
      	IPRangesVersion: "09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8",
      })
      if err != nil {
      	log.Fatal(err)
      }

      fmt.Printf("ranges: %s\n", strings.Join(allowlist.IPRanges, ", "))
      fmt.Printf("version: %s\n", allowlist.IPRangesVersion)
      ```

      ```java Java
      import com.anthropic.models.beta.organization.ipallowlist.IpAllowlistUpdateParams;

      void main() {
          AnthropicClient client = AnthropicOkHttpClient.fromEnv();

          var params = IpAllowlistUpdateParams.builder()
              .addIpRange("198.51.100.0/24")
              .addIpRange("203.0.113.0/24")
              .addIpRange("2001:db8::/48")
              .ipRangesVersion("09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8")
              .build();
          var allowlist = client.beta().organization().ipAllowlist().update(params);

          IO.println("ranges: " + String.join(", ", allowlist.ipRanges()));
          IO.println("version: " + allowlist.ipRangesVersion());
      }
      ```

      ```php PHP
      $client = new Client();

      $allowlist = $client->beta->organization->ipAllowlist->update(
          ipRanges: ['198.51.100.0/24', '203.0.113.0/24', '2001:db8::/48'],
          ipRangesVersion: '09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8',
      );

      echo 'ranges: ' . implode(', ', $allowlist->ipRanges) . "\n";
      echo "version: {$allowlist->ipRangesVersion}\n";
      ```

      ```ruby Ruby
      client = Anthropic::Client.new

      allowlist = client.beta.organization.ip_allowlist.update(
        ip_ranges: ["198.51.100.0/24", "203.0.113.0/24", "2001:db8::/48"],
        ip_ranges_version: "09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8"
      )

      puts "ranges: #{allowlist.ip_ranges.join(", ")}"
      puts "version: #{allowlist.ip_ranges_version}"
      ```

      ```rust Rust
      let client = Client::from_env()?;

      let params = IpAllowlistUpdateParams::builder()
          .ip_ranges(["198.51.100.0/24", "203.0.113.0/24", "2001:db8::/48"])
          .ip_ranges_version("09b7842f4c2732d8848f1d4c2fa72b037903aaa8568c48d3db55a3c7bed395a8")
          .build();
      let allowlist = client
          .beta()
          .organization()
          .ip_allowlist()
          .update(params)
          .await?;

      println!("ranges: {}", allowlist.ip_ranges.join(", "));
      println!("version: {}", allowlist.ip_ranges_version);
      ```
    </CodeGroup>

    The request saves all of its changes or none of them. The response has the new list, sorted as text, and its new version:

    ```json
    {
      "type": "ip_allowlist",
      "ip_ranges": ["198.51.100.0/24", "2001:db8::/48", "203.0.113.0/24"],
      "ip_ranges_version": "689c039da40902589d41bbc4bfddb1afce63a936dfdc53d9a5243dd68cab4c91",
      "enforcement": {
        "type": "enabled",
        "admin_access": { "type": "any_address" }
      }
    }
    ```

    If the version no longer matches the stored list and the request would change it, the request returns 409 and saves nothing. Read the list again, apply your change to it, and send the result.
  </Step>

  <Step title="Wait for the change to apply">
    Changes, including removals, can take up to 15 minutes to reach your traffic. In Claude Enterprise, some connections take longer: see [Turn on the allowlist](https://platform.claude.com/docs/en/manage-claude/ip-allowlist#turn-on-the-allowlist). Watch your applications for 403 responses, and add any address that you missed.
  </Step>
</Steps>

## Keep a way back in

While the allowlist is on, `enforcement.admin_access.type` shows where the people who manage it, such as admins or owners, can open the settings page to fix a bad write. To change this setting, see [Avoid locking yourself out](https://platform.claude.com/docs/en/manage-claude/ip-allowlist#avoid-locking-yourself-out).

| Value | Where they can open the settings page |
| ----- | ----- |
| `any_address` | From any address, if the page is available to your organization. Test this from outside the list before you rely on it. |
| `listed_addresses_only` | Only from an address on the list |

A credential that can replace the list can also fix the list from an address that is still on it. If neither works, contact [Anthropic support](https://support.claude.com).

## Protect the write credential

A credential that can replace the list can widen it to admit every IPv4 address. It can also block every system that the allowlist covers except its own, including your production API traffic in a Claude Console organization. An Enterprise Admin API key with `write:ip_allowlist` [keeps working after its creator changes role or leaves](https://platform.claude.com/docs/en/manage-claude/user-management#what-happens-to-an-admin-api-key-when-the-person-who-created-it-leaves). To reduce these risks, follow these practices:

* **Limit who holds it:** Store a key in a secrets manager, and delete it when you no longer use it. In a Claude Console organization, an automated job whose platform has an identity provider can use a short-lived token instead of a stored key: see [Manage WIF with the Admin API](https://platform.claude.com/docs/en/manage-claude/wif-admin-api#workload-ci-and-automation). In Claude Enterprise, give `read:ip_allowlist` to tools that only read the list. Every Console Admin API key can replace the list, including keys that you created before you used this API.
* **Review the list before you turn on the allowlist:** While the allowlist is off, a stolen credential can change the list from any address, and that list applies when someone turns on the allowlist.
* **Watch for changes:** If you [set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access), its [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) records each range that a request adds or removes. Without it, a Claude Console organization has no record of who changed the list. A write can also block the system that reads the feed, so alert when that system gets a 403.

## Rules and special cases

### Limits

These limits apply to the list and to your requests:

| Limit | Value |
| ----- | ----- |
| Ranges in the list | 1,000 |
| Ranges added plus ranges removed in one request | 450 |
| Broadest range that you can add | `/8` for IPv4, `/32` for IPv6 |
| Reads | 300 requests per minute for each organization |
| Writes | 60 requests per minute for each organization |

These rate limits are separate from those of other Admin API endpoints. A write that changes nothing still counts. A range or list that is already over these limits can stay.

### If you move traffic to a new range

Keep both ranges on the list until the move is done:

1. Add the new range, and keep the old one.
2. Wait about 15 minutes, and confirm that the apps and traffic you’re moving work from the new range. These endpoints follow a change within seconds, so a successful call to them isn’t proof.
3. Move the traffic.
4. Remove the old range with a request from an address that stays on the list.

### If you need more than 450 changes

Each range that you add or remove is one change. Every list that you save along the way takes effect, so keep your own address in each one.

1. Read the list, and choose up to 450 changes toward your target. Add ranges before you remove the ones they replace.
2. Send the list with those changes.
3. Repeat from the response until the list matches your target.

A full list has no room to hold old and new ranges together. First, remove ranges that nothing uses, or combine several into one broader range.

### If you compare the list with your own copy

The API normalizes each range:

| You send | The list holds |
| ----- | ----- |
| `203.0.113.5/24` | `203.0.113.0/24` |
| `203.0.113.5` | `203.0.113.5/32` |
| `2001:DB8:0:0::/48` | `2001:db8::/48` |

`ip_ranges_version` depends only on the ranges, so identical lists have the same version, whether the allowlist is on or off.

### If a request fails

A refused request saves nothing. After a timeout, a 503, or an automatic retry, an earlier attempt might have been saved. Wait a few seconds and read the list before you try again. If nothing else changed the list, repeating a write that was saved changes nothing.

Errors follow the format in [Claude API errors](https://platform.claude.com/docs/en/api/errors). The code is in `error.details.error_code`, and the other fields named here are beside it in `error.details`.

| Status and code | Cause and solution |
| ----- | ----- |
| 400 | The body, a range, a query parameter, or the `anthropic-version` header isn’t valid. Fix the field that the message names. |
| 400 `ip_allowlist_would_lock_out` | The allowlist is on, and the new list leaves out your address. Add a range that covers the address returned in `current_ip`. |
| 400 `ip_allowlist_cannot_remove_last_range` | The allowlist is on, and the new list is empty. Keep a range, or turn off the allowlist in settings first. |
| 400 `ip_allowlist_duplicate_range` | Two entries are the same network. Keep one entry for the network returned in `ip_range`. |
| 400 `ip_allowlist_range_too_broad` | A range that you add is broader than the [broadest allowed range](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api#limits). Split the range returned in `ip_range` into narrower ones. |
| 400 `ip_allowlist_too_many_ranges` | The list would grow past the [list size limit](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api#limits). Remove or combine ranges. |
| 400 `ip_allowlist_too_many_changes` | The request makes too many changes. [Use several requests](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api#if-you-need-more-than-450-changes). |
| 400 `organization_type_not_supported` | These endpoints don’t serve the organization’s type, such as an organization that is no longer on Claude Enterprise. Use a credential from a Claude Console or Claude Enterprise organization. |
| 401 | The credential is missing or not valid, it’s scoped to a workspace, or it was created for a parent organization and not in one of its organizations. Use a credential for this organization from [Before you begin](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api#before-you-begin). |
| 403 | The Enterprise Admin API key lacks the scope, or the linked account’s role can’t manage the allowlist. Use a credential that has the access. |
| 403 `sandbox_egress_restricted` | The request came from a Claude sandbox with restricted network access. Send the request from outside the sandbox. |
| 403 or 404 | A cloud platform manages the organization. These endpoints aren’t available there: see [Limitations](https://platform.claude.com/docs/en/manage-claude/ip-allowlist#limitations). |
| 403 `ip_not_in_allowed_range` | The allowlist is on, and your address isn’t on it. Send the request from a listed address. If you just added its range, try again later. |
| 403 `ip_allowlist_changes_disabled` | Anthropic sets this organization’s list, so you can read it but not replace it. Contact [Anthropic support](https://support.claude.com). |
| 404 | The beta header is missing, the OAuth token lacks the `org:admin` scope, the credential doesn’t match your organization type, the account is an individual Claude Console account, or the endpoints aren’t available to your organization. Send the header with a credential from [Before you begin](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api#before-you-begin). If that fails, contact Anthropic support. |
| 409 `ip_allowlist_version_mismatch` | The version doesn’t match the stored list. Read the list, apply your change, and send it again. |
| 409 `ip_allowlist_busy` | Another change to the organization was in progress. Wait a few seconds, and send the request again. |
| 429 | You are over a rate limit. Wait for the time in the `retry-after` header. |
| 503 | The list couldn’t be read or saved, or the save couldn’t be confirmed. Read the list, and then try again. |
