---
title: IP addresses
url: https://platform.claude.com/docs/en/api/ip-addresses
description: Anthropic services use fixed IP addresses for outbound and inbound connections. These addresses don't change without notice. Some traffic uses other addresses.
---

This page groups Anthropic’s IP addresses by the direction of traffic, from Anthropic’s point of view:

* **[Outbound IP addresses](https://platform.claude.com/docs/en/api/ip-addresses#outbound-ip-addresses):** Anthropic connects to your systems, such as an MCP server, from these addresses.
* **[Inbound IP addresses](https://platform.claude.com/docs/en/api/ip-addresses#inbound-ip-addresses):** Your network connects to these addresses to reach the Claude API, Claude Console, and claude.ai (including Team and Enterprise plans).

If you use Claude Models on Google Cloud (Anthropic managed) or Claude Platform on AWS, your API requests go to the cloud provider’s endpoint. See [Cloud platforms](https://platform.claude.com/docs/en/api/ip-addresses#cloud-platforms).

This page also lists [phased-out outbound addresses](https://platform.claude.com/docs/en/api/ip-addresses#phased-out-ip-addresses) to remove from your firewall or IP allowlist.

## Outbound IP addresses

Anthropic sends requests to your systems from these fixed IP addresses (for example, tool calls to your MCP server). For your network, these requests are incoming traffic. Allow these addresses only if your firewall or an IP allowlist restricts connections from Anthropic services, such as MCP connectors. Otherwise, you don’t need to change anything.

To allow connections from your network to the Claude API, Claude Console, or claude.ai, see [Inbound IP addresses](https://platform.claude.com/docs/en/api/ip-addresses#inbound-ip-addresses) instead.

All Anthropic customers share these outbound addresses. A request from them shows that it came through Anthropic, not which customer sent it, so don’t use them as your only access control.

On Claude Platform on AWS, [OpenTelemetry trace deliveries](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#delivery-and-health) come from other addresses, which can change.

### IPv4

```text wrap
160.79.104.0/21
153.61.208.0/20
```

Don’t identify these requests by their TLS fingerprint, such as JA3 or JA4. A software update on Anthropic’s side can change the fingerprint at any time.

### Which traffic uses which range

`160.79.104.0/21` carries a mix of traffic. `153.61.208.0/20` contains two smaller ranges, `153.61.208.0/21` and `153.61.216.0/21`. A rule for the `/20` covers both. A rule for `160.79.104.0/21` alone doesn’t cover them.

Each kind of traffic can come from either range listed for it.

* **From `160.79.104.0/21` or `153.61.216.0/21`:**

  * Git hosts
  * Connectors
  * Webhooks
  * Inference hooks
  * Encryption key services
  * Identity federation
  * OpenTelemetry trace deliveries
  * Claude Tag’s connected services

* **File downloads:** `160.79.104.0/21` or `153.61.208.0/21`.

This list doesn’t cover every kind of traffic.

Claude’s hosted browser uses the addresses listed under `Claude-Agent` at [claude.com/.well-known/sail](https://claude.com/.well-known/sail), which can change over time. For details, see [how Anthropic-hosted browsers identify themselves](https://support.claude.com/en/articles/18234133-how-do-anthropic-hosted-browsers-identify-themselves-when-they-browse-the-web-on-a-user-s-behalf).

On Claude Platform on AWS and some other clouds and regions, some calls come from unlisted addresses, which can change.

## Inbound IP addresses

To reach the Claude API, Claude Console, and claude.ai (including Team and Enterprise plans), your network connects to these IP addresses. If your network restricts outgoing traffic, allow connections to these addresses.

Claude Console and claude.ai also load resources from other hosts that these addresses don’t cover. For example, sign-in loads a browser check from hCaptcha and can fail if the check is blocked. To let the check load, also allow `hcaptcha.com` and `*.hcaptcha.com`.

If you use Claude Models on Google Cloud (Anthropic managed) or Claude Platform on AWS, these addresses don’t apply to your API requests. See the [Cloud platforms](https://platform.claude.com/docs/en/api/ip-addresses#cloud-platforms) section.

### IPv4

```text wrap
160.79.104.0/23
153.61.224.0/22
```

The inbound range 160.79.104.0/23 is part of the outbound range 160.79.104.0/21. That’s intended, and a firewall rule for one direction doesn’t cover the other.

### IPv6

```text wrap
2607:6bc0::/48
```

## Cloud platforms

On the following platforms, your API requests go to the cloud provider’s endpoint, not to Anthropic’s inbound IP addresses:

* **[Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws):** The endpoint (`aws-external-anthropic.{region}.api.aws`) resolves to [AWS IP address ranges](https://docs.aws.amazon.com/vpc/latest/userguide/aws-ip-ranges.html). Replace `{region}` with your workspace’s AWS region (see [Workspace scoping](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#workspace-scoping)).
* **[Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed):** Requests go to Google Cloud’s gateway at `claude.googleapis.com`, which forwards them to Anthropic.

## Phased-out IP addresses

Anthropic no longer uses the following outbound IP addresses. If you allowlisted them, remove them from your firewall rules or IP allowlist.

```text wrap
34.162.46.92/32
34.162.102.82/32
34.162.136.91/32
34.162.142.92/32
34.162.183.95/32
```
