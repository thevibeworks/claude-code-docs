---
title: Workload authorization grants
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants
description: Have your self-hosted Claude Managed Agents server get an OAuth access token for each agent, so that agents can call MCP servers that an authorization server protects.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

Workload authorization grants (WAG) are part of [agent identity](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#agent-identity) in self-hosted Claude Managed Agents. With grants, your server can get an OAuth access token for each agent, in place of a token that you supply. The server signs a grant, a short-lived JSON Web Token (JWT) that identifies the agent, not a user. The server then trades the grant at the authorization server that protects an MCP server. Grants are in beta.

## Before you begin

Make sure that you have the following:

* The [latest release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade) on every server
* An [issuer and signing key](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#set-up-the-issuer) that no other deployment uses
* An [authorization server that fits](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants#check-that-your-authorization-server-fits), or the open-source server [Keycloak with extra setup](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants-keycloak)
* An MCP server that uses the streamable HTTP transport, at an `https` URL with no query or `%`
* An [API client that points at your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#point-your-client-at-your-server)

## Whom you trust with an agent’s access

Before you set up grants, consider who can use an agent’s access:

* **The authorization server sets the limits.** By default, any caller with a [role on your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure#what-each-role-can-do) can create agents and vaults, and so choose the scope. An authorization server rule that’s wider than one agent admits other agents. Whoever can start or message an agent’s sessions uses its access.
* **An MCP server can use or pass on each token that it receives.** It can write one into a tool result, which [joins the session history](https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access#grants-and-access-tokens). List only MCP servers whose operator you trust.
* **Whoever holds the signing key can sign as any agent.** A leaked key works until every authorization server drops it.

## Set up your server

Do these steps as the server’s operator, once for each MCP server.

<Warning>
  Anyone who can save an agent or start a session can have your server send MCP requests to any path on allowed hosts and ports.
</Warning>

Never allow ports where a service trusts requests from your network. Before step 3, have both owners in step 1 confirm that no port needed for grants has such a service. If either can’t, these steps don’t cover your case, so stop. The `urls` setting doesn’t limit those requests. For other ways to protect that service, see the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start).

<Steps>
  <Step title="Have the other owners set up their servers">
    Have the owners of the authorization server and the MCP server follow [Accept workload authorization grants](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants).
  </Step>

  <Step title="Check that these steps fit your server">
    List agents through the API. Go on only if a server’s `info`-level log has that call’s `/v1/agents` `request` line with status `200` and no `workspace` field. If the line is missing or has another status, fix the call or the log level, and try again. If it has the field, these steps can open other hosts, so stop. For that case, see the rules for `config.mcp.allowed_hostnames` in the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start).
  </Step>

  <Step title="Allow the hosts and list the authorization server">
    In the [settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go), allow the host and port of the MCP server, the authorization server, and its token endpoint. Then, [list the authorization server](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#workload-authorization-grant-settings):

    ```yaml
    mcp:
      allowed_hostnames:
        # Keep your other entries here
        - mcp.example.com:443
        # The issuer URL and the token endpoint share this host
        - login.example.com:443
    agent_identity:
      # Keep your own issuer and signing key settings here
      wag:
        authorization_servers:
          - issuer: https://login.example.com
            # client_id: cma-deployment-1  # If it requires a client
            urls:
              # With Keycloak, list only one MCP server's full URL
              - https://mcp.example.com/tickets
    ```

    Keep each token endpoint out of `agent_identity.direct.audiences`, because an MCP server could offer an agent token there as a grant.
  </Step>

  <Step title="Check all host entries">
    Check each entry for these cases:

    * **No port:** It allows every port, so name each port in use instead.
    * **A new private host:** If you control its DNS records, list its name under [`mcp.private_hostnames`](https://platform.claude.com/docs/en/managed-agents/self-hosted/differences#mcp-servers-need-an-allowlist-entry) too, with no port.
    * **`CMA_MCP__ALLOWED_HOSTNAMES` is set, even empty:** It overrides the file, so [change the variable](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#pass-a-credential-to-the-compose-stack) too.
  </Step>

  <Step title="Restart your servers">
    [Restart your servers](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file). Each must log your `mcp.allowed_hostnames` list, `workload authorization grants are signed`, and `cma-server listening`.
  </Step>
</Steps>

## Give an agent access

Do these steps as the agent’s developer, for each agent that calls the MCP server.

<Steps>
  <Step title="Declare the MCP server">
    [Declare the MCP server on the agent](https://platform.claude.com/docs/en/managed-agents/mcp-connector#declare-mcp-servers-on-the-agent), not the session, with its toolset, its exact URL, and no `auth` field.
  </Step>

  <Step title="Have the authorization server allow the agent">
    Have the authorization server allow the IDs of the agent and each [subagent that calls the MCP server](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#connect-agents-to-mcp-servers), for this MCP server and scope.
  </Step>

  <Step title="Create a vault and add the credential">
    [Create a vault](https://platform.claude.com/docs/en/managed-agents/vaults#create-a-vault), and add a `wag` credential. Its scope is a space-separated list. Without it, the authorization server’s rules set the access. With Keycloak, always set it.

    <CodeGroup exclude="python, typescript, csharp, go, java, php, ruby">
      <CodeGroupItem>
        With [single sign-on](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure#single-sign-on), replace the `x-api-key` header with `Authorization: Bearer <token>`.

        ```bash cURL
        curl -sS --fail-with-body "$ANTHROPIC_BASE_URL/v1/vaults/vlt_011CZkZDLs7fYzm3hXhGLUvx/credentials" \
          -H "x-api-key: $ANTHROPIC_API_KEY" \
          -H "anthropic-version: 2026-10-21" \
          -H "anthropic-beta: managed-agents-2026-04-01,self-hosted-2026-12-01" \
          -H "content-type: application/json" \
          -d '{
            "display_name": "Tickets",
            "auth": {
              "type": "wag",
              "mcp_server_url": "https://mcp.example.com/tickets",
              "scope": "tickets:read"
            }
          }'
        ```
      </CodeGroupItem>

      <CodeGroupItem>
        Pass `auth` in the `--auth` flag, because some `ant` releases drop `scope` from standard input with no error. The `--beta` flag replaces the default beta, so name both.

        ```bash CLI
        ant beta:vaults:credentials create \
          --vault-id vlt_011CZkZDLs7fYzm3hXhGLUvx \
          --display-name Tickets \
          --beta managed-agents-2026-04-01,self-hosted-2026-12-01 \
          --auth '{type: wag, mcp_server_url: "https://mcp.example.com/tickets", scope: "tickets:read"}'
        ```
      </CodeGroupItem>
    </CodeGroup>

    Only this request needs the `self-hosted-2026-12-01` beta.
  </Step>

  <Step title="Check the response">
    If the scope or tenant that you sent is missing or `null` in the response, delete the credential and add it as step 3 says.
  </Step>
</Steps>

## Check the result

Before agents rely on the grant, run these tests in order:

1. [Start a session with only this vault](https://platform.claude.com/docs/en/managed-agents/vaults#reference-the-vault-at-session-creation), ask for an MCP tool, and [confirm the tool call](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#confirm-a-tool-call) if it waits. The [session’s events](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#list-past-events) must have an `agent.mcp_tool_result` event with the tool’s answer.
2. Repeat with no vault. A `session.error` event must show `no credential is stored` for this MCP server’s entry.
3. Repeat with an agent that the authorization server doesn’t know, with the same entry and vault.
4. Repeat with the allowed agent and a test vault whose credential adds only an existing scope that the agent can’t have.
5. Find the session IDs of steps 3 and 4 in your servers’ logs. Each must show a `cause` of `grant_refused` and an `answer` of `invalid_grant` (step 3) or `invalid_scope` (step 4). Otherwise, step 4 passes only if the administrator confirms that they issued its token without that scope.

If a step fails, fix the cause, wait 5 minutes, and repeat every step in new sessions before agents rely on the grant. For other failures or private certificate authorities, see the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start).

The [validation endpoint for OAuth credentials](https://platform.claude.com/docs/en/api/beta/vaults/credentials/mcp_oauth_validate) can’t test a `wag` credential, so it returns a `400` error.

If the credential replaces another, revoke the earlier secret where it was issued once nothing uses it, and delete its credential. [Archiving can leave a secret stored](https://platform.claude.com/docs/en/managed-agents/self-hosted/differences#features-that-behave-differently).

## Stop an agent’s access

<Warning>
  If you delete or archive the `wag` credential or its vault, running sessions call the MCP server with another credential or none.
</Warning>

Leave both in place. An issued token can work until it expires, even if it’s revoked. Your servers reuse a session’s token until it nears expiry, for an hour at most. Until then, that session can miss changes at the authorization server. These steps stop the agent, not its author, who can use other allowed agents:

1. Remove the MCP server’s entries and toolsets from the agent and from each subagent that any of its versions lists. New calls under the grant then fail. A call that’s already running can still finish.
2. Have the authorization server refuse the agent and those subagents, and revoke their tokens.
3. [Restart your servers](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file). Until all have restarted, a held token works again if the entry comes back.
4. Revoke any other vault credential for that MCP server where it was issued.

## Special cases

### If the signing key leaks

To cut off a leaked key, follow these steps:

1. Right away, follow each leak rule under [Set up the issuer](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#set-up-the-issuer). Receivers include authorization servers.
2. Have each authorization server revoke your agents’ tokens. Revoked tokens can work until expiry.

### If you upgrade

[Before you upgrade](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#before-you-upgrade), check the new release’s `CHANGELOG.md` for changes to grants. Tell each authorization server’s administrator about them.

### If you roll back an upgrade

Before you [roll back an upgrade](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#roll-back), save the API’s record of each active `wag` credential. Use a caller that can read every vault, such as an `admin`. For the full steps, see the [documentation in the archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start) of the release that you’re leaving. A 0.17 or earlier release lacks grants and can’t start if `agent_identity.wag` is set. A release that lacks `client_id` under that setting can’t start if `client_id` is set.

<Warning>
  A restore can remove a `wag` credential. Sessions then call its MCP server with another credential or none.
</Warning>

In any case, keep to these rules:

* Leave each credential whose record you saved, and its vault, in place, even if an error says to delete the credential.
* For a 0.17 or earlier release, have clients stop sending the `self-hosted-2026-12-01` beta. That release refuses it on environment and skill requests.
* The old release’s files can bring back access that you removed and an earlier [signing key](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#set-up-the-issuer). Repeat those changes in the files before you start the old release.
* Keep each authorization server’s issuer URL and token endpoint out of the old release’s `agent_identity.direct.audiences`. An MCP server could otherwise offer an agent token there as a grant.
* Keep the host of each `wag` credential and authorization server out of the old release’s `mcp` lists and `CMA_MCP__ALLOWED_HOSTNAMES`. If a server can’t start because another setting lists those hosts, remove them and any emptied entry there too.
* On a release with grants, set `agent_identity.wag`, and replace each missing or changed credential as in [Give an agent access](https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants#give-an-agent-access). After a restore, also repeat each deletion that you made after the backup, and [stop an agent’s access](https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants#stop-an-agents-access) again if you had stopped it. Only then, put back what the previous rule removed.
