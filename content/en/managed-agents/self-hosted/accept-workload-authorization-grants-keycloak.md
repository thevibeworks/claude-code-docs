---
title: Set up Keycloak for workload authorization grants
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants-keycloak
description: Set up a Keycloak realm as the authorization server for the grants that a self-hosted Claude Managed Agents deployment signs.
---

[Keycloak](https://www.keycloak.org) is an open-source identity and access management server that you can run as an authorization server. It can [accept workload authorization grants](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants) from a [self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted) deployment, but it doesn’t check `typ`, `agent_id`, or `resource`. These steps make up for those checks, so skip none.

As a Keycloak administrator, set up the realm once, and then add its scopes and agents. Repeat those steps for each new scope or agent. Keep each default that the steps on this page don’t change.

## Before you begin

Make sure that you have the following:

* Keycloak at an `https` URL with no redirect
* Clocks on Keycloak and the deployment’s servers that differ by less than 30 seconds
* The deployment’s issuer URL and key set file
* The MCP server’s exact URL and scope names

## Set up the realm

Do these steps once for each MCP server. Another MCP server or deployment needs its own realm.

<Warning>
  In a shared realm, one MCP server can get a token that another accepts.
</Warning>

<Steps>
  <Step title="Create the realm">
    In place of the `resource` check, create a realm for only one deployment’s agents and one MCP server with one tenant.
  </Step>

  <Step title="Add the identity provider">
    Add the deployment as a **JWT Authorization Grant** identity provider, with its issuer URL. Turn off **Use JWKS URL**, and paste the key set into **Validating public key**.
  </Step>

  <Step title="Add the deployment’s client">
    Add a client whose ID isn’t the deployment’s issuer URL, with **Client authentication** on and **JWT Authorization Grant** as its only flow. Allow the provider that you added, and change these tabs:

    * **Credentials:** Select **Signed JWT**.
    * **Keys:** Import the key set as a **JSON Web Key Set**.
    * **Client scopes:** Remove all but `basic`. The list’s second page has two more to remove, `roles` and `web-origins`. In the dedicated scope, turn off **Full scope allowed**.
    * **Advanced:** Add a **Custom audience mapping** from the provider to the realm’s issuer URL, such as `https://keycloak.example.com/realms/tickets`.
  </Step>

  <Step title="Require the platform claim">
    In place of the `typ` check, require the claim `platform`, which only grants carry. Add a client profile whose `jwt-claim-enforcer` executor limits it to `managed_agents`. Apply the profile with a client policy whose `identity-provider-alias` condition lists the provider.
  </Step>

  <Step title="Add an introspection client, if you need one">
    If the MCP server introspects tokens, add a second client with **Client authentication** on and **Standard Token Exchange** off.
  </Step>

  <Step title="Brief the deployment’s operator">
    Follow step 7 of [Trust the deployment](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants#trust-the-deployment). Have the operator list only this MCP server’s full URL for the realm, with no other server under its path.
  </Step>

  <Step title="Have the owner set up the MCP server">
    Have the MCP server’s owner follow [Set up the MCP server](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants#set-up-the-mcp-server). An agent that lacks a role still gets a token, which only the audience and scope checks stop.
  </Step>
</Steps>

## Add a scope

Do these steps for each of the MCP server’s scopes, and again for each new scope.

<Steps>
  <Step title="Add a role">
    Add a realm role that holds no other role. Keep it out of the default roles and out of every group.
  </Step>

  <Step title="Add a client scope">
    Add a client scope with the scope’s name, and change these tabs:

    * **Settings:** Turn on **Include in token scope**.
    * **Mappers:** Add an **Audience** mapper with the MCP server’s URL in **Included Custom Audience**. If you have an introspection client, add a second **Audience** mapper with that client in **Included Client Audience**.
    * **Scope:** Assign the role. A scope with no role goes to every agent.
  </Step>

  <Step title="Add the scope to the deployment’s client">
    Add the client scope to the deployment’s client as optional.
  </Step>

  <Step title="Give a new scope to its agents">
    Skip this step during the first setup. For each scope that you add later, assign the role to any users that its agents already have. Then, run the [role removal test](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants-keycloak#check-the-result).
  </Step>
</Steps>

## Add an agent

In place of the `agent_id` check, each agent and subagent has its own user. Do these steps for each existing one, with its ID and scopes from the operator. After the operator has [set up their server](https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants#set-up-your-server), repeat them for each new one. Until then, the deployment can refuse to save an agent that names the MCP server.

<Steps>
  <Step title="Add a user">
    Add a user with no group.
  </Step>

  <Step title="Assign its roles">
    On the **Role mapping** tab, assign only the roles of that agent’s scopes. The `default-roles-` role that Keycloak adds can stay.
  </Step>

  <Step title="Link the user to the agent">
    On the **Identity provider links** tab, link the provider, with the agent ID as **Username** and the grant’s `sub` as **User ID**. The `sub` is the deployment’s issuer URL with `wimse` in place of `https`, then `/issuers/default/agent/` and the agent ID. If the operator gives you a tenant ID for the agent, use it in place of `default`.
  </Step>
</Steps>

## Check the result

Before use, run the [tests for accepting grants](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants#check-the-result), the operator’s too. In the operator’s scope test, the added scope is `roles`, and it must get `invalid_scope`. The URL change in the table covers the test with another audience.

Whoever can start a test agent’s sessions has every scope, so delete its user after any testing. To add it, follow [Add an agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants-keycloak#add-an-agent) with the role of every scope.

For each row, make the change, have that agent call a tool, and undo the change. After each undo, the same call must work. Each call needs a new session and a vault credential with every scope.

| Change | The session’s deployment log must have |
| ----- | ----- |
| For each role, remove only it from the user, and call a tool that needs it | `did not accept` |
| Change the MCP server’s URL in every scope’s mapper | `did not accept` |
| Change the **Custom audience mapping** value | An `answer` of `invalid_grant` |
| Replace the executor’s claim name with one that grants lack, such as `platform_test` | An `answer` of `invalid_request` |

If a call that must work gets an `answer` of `invalid_client` or `invalid_grant`, the clocks can be the cause. If a test fails, fix that check and repeat every test. Repeat them after any upgrade too, while no agent works, because every change but the role removal can stop any agent.

## Handle other changes

Handle each change as follows:

* **A change to roles:** Repeat the role removal test.
* **A new key set:** At once, replace the set in the provider and the deployment’s client. Then, click **Save** on that client’s **Settings** tab, or a removed key can keep working.
* **A new `sub` or `platform`:** Grants fail until you update the links or profile, so have the operator tell you [before an upgrade](https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants#if-you-upgrade).
* **An agent must stop:** Disable each user that the operator names. An issued token can work for 5 more minutes, unless the MCP server introspects it each time.
