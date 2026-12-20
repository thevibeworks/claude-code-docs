---
title: Respond to a leaked MCP tunnel credential in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak
description: Revoke a leaked setup or connect token, check the tunnel for changes, and deploy new tokens.
---

Whoever copies a connect token could take requests meant for your MCP servers.

To cut off that access, an Owner starts immediately on the tunnel’s page. The engineer who runs the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) does the steps that don’t name the Owner.

An Owner (Owner or Primary Owner) opens the tunnel’s page from [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) in claude.ai.

## When to respond to a leak

Respond to a leak when you:

* Find a [connect token or a setup token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials) where others can read it
* Suspect that someone copied one

To choose your response, first check these cases in order:

* If the tunnel’s page shows a **Beta** badge or a **Beta token**, or has no **Connect tokens** section, start at [Respond for a research preview tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak#if-you-have-a-research-preview-tunnel).
* If both kinds of token or anything else could be exposed, such as stored keys, a host, or an Owner’s account, check [when to respond to a compromise](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise#when-to-respond-to-a-compromise).

## Respond to a leaked token

These steps cover one kind of exposed token. The last applies only to a connect token.

### Revoke the token (Owner)

<Warning>
  Each cluster or host that uses a revoked connect token disconnects until it gets a new one.
</Warning>

Find the token under **Setup tokens** or **Connect tokens** by its partial **Token** value, and select **Revoke** in its three-dot menu. If the revoke fails twice, [respond to a compromised MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise). Otherwise, continue, and don’t wait for a connect token’s [open connections to end](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak#considerations).

### Check the certificates and tokens

Until you revoke a setup token, its holder can add or revoke a certificate authority (CA). An added CA stays active after the revoke.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

<Warning>
  When a CA is revoked, requests fail immediately on any install that still uses it, until an Owner adds it again or you replace it.
</Warning>

Never add a CA again if its key could be exposed.

To check the tunnel’s certificates and tokens, the engineer lists the CAs that should be there, and the Owner compares:

<Steps>
  <Step title="List the CAs in use">
    [Print the CA fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint) of each install of the tunnel, including stopped ones and any that share a cluster or host. Use each install’s own name and cluster context on Helm or its own deployment directory on Docker Compose. An added host uses its first host’s CA.
  </Step>

  <Step title="Add any other CA that a proxy might still serve">
    The Owner helps with this step.

    The proxy can use an old CA that the command doesn’t print. Add the old fingerprint from your records in either case:

    * A CA replacement failed or isn’t finished, or a CA was lost, and a proxy, including one on an added host, might still serve the old server certificate.
    * An install that has ever connected to this tunnel prints either nothing or a fingerprint that an Owner doesn’t find under **Certificates**.

    If you went back to the old CA, and a proxy, including one on an added host, might still serve a certificate from the new one, add the new CA’s fingerprint.
  </Step>

  <Step title="Allow for a CA that you have no record of">
    A CA from the previous step, old or new, accounts for one certificate in the next step only if all of these are true:

    * A case in the previous step applies, including a return to the old CA.
    * A running proxy might still serve that CA.
    * You have no record of its fingerprint.

    If all three are true, the Owner revokes no certificate on the tunnel, contacts your Anthropic account team, and still checks the tokens.
  </Step>

  <Step title="Compare the list with the tunnel’s page (Owner)">
    The engineer gives the list to the Owner, who compares **Certificates** with it and checks each token. Follow the first case that applies, if any:

    * **A certificate or token is unknown:** No cluster or host uses it, and no Owner recognizes it. Revoke it unless the previous step rules that out. In either case, [respond to a compromised MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise).
    * **Your CA was revoked:** Calls fail until the CA is replaced. If a connect token leaked, first have [new connect tokens](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak#deploy-new-connect-tokens) deployed. Then, ask the engineer to follow [If the CA was revoked](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#if-the-ca-was-revoked).
  </Step>
</Steps>

### Deploy new connect tokens

For each cluster or host that used the leaked token, the Owner creates a token under **Connect tokens** and sends it through your secrets manager. The engineer deploys each one. On Helm, a Ready pod is connected.

<Tabs>
  <Tab title="Helm">
    If you store the token yourself, switch to a new Secret:

    <Steps>
      <Step title="Record the old Secret’s name">
        Record the old name from `tunnel.connectTokenSecret` in your values.
      </Step>

      <Step title="Create the new Secret">
        Store the new connect token in a new Secret.

        ```bash
        (
          printf 'Connect token: '; read -rs TOKEN; echo
          [ -n "$TOKEN" ] && printf %s "$TOKEN" |
            kubectl -n mcp-tunnel create secret generic "tunnel-connect-$(date +%Y%m%d%H%M)" \
              --from-file=connect-token=/dev/stdin
        )
        ```

        `kubectl` prints the new Secret’s name.
      </Step>

      <Step title="Switch to the new Secret">
        Set `tunnel.connectTokenSecret` to the new name. Don’t set the old name again or roll back to a revision that names it, because that Secret holds the leaked token.

        [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change), and wait until no old pod is left and each new pod is Ready (connected to Anthropic).
      </Step>

      <Step title="Check the Secret in use">
        Print the connect token Secret that each pod reads.

        ```bash
        kubectl -n mcp-tunnel get pods -l app.kubernetes.io/instance=mcp-tunnel,app.kubernetes.io/component=gateway \
          -o jsonpath='{..env[?(@.name=="TUNNEL_TOKEN")].valueFrom.secretKeyRef.name}'
        ```

        Continue only if the output holds the new name and no other.
      </Step>

      <Step title="Delete the old Secret">
        Delete the Secret that you recorded. Keep the `mcp-tunnel` Secret.
      </Step>
    </Steps>
  </Tab>

  <Tab title="Helm with a secrets tool">
    If a secrets tool writes the token, keep the existing Secret, and never write the leaked token back:

    <Steps>
      <Step title="Write the new token">
        Have the tool write the new token, and confirm that the Secret holds it.
      </Step>

      <Step title="Restart the pods">
        Change `tunnel.tokenVersion` to any new value and [apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change). Wait until no old pod is left and each new pod is Ready.
      </Step>
    </Steps>
  </Tab>

  <Tab title="Docker Compose">
    <Steps>
      <Step title="Store the new token">
        From the deployment directory, store the connect token in `data/connect-token`.

        ```bash
        (
          sudo -v && printf 'Connect token: ' && read -rs TOKEN; echo
          [ -n "$TOKEN" ] && printf %s "$TOKEN" |
            sudo install -m 0400 -o 65532 -g 65532 /dev/stdin data/connect-token &&
            sudo ls -l data/connect-token
        )
        ```

        The listing shows the current time and a size above zero.
      </Step>

      <Step title="Recreate the tunnel client">
        Run `docker compose up -d --force-recreate --no-deps tunnel-client`.
      </Step>

      <Step title="Check the log">
        Check that `docker compose logs tunnel-client` shows `relay authenticated` and no `at capacity` line. If it doesn’t, find the cause in [Tunnel client errors](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#tunnel-client-connection).
      </Step>
    </Steps>
  </Tab>
</Tabs>

If your CA was revoked, [replace the revoked CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#if-the-ca-was-revoked) now.

## Respond for a research preview tunnel

For a [research preview tunnel in claude.ai](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview), go by the banner or token on its page, not the **Beta** badge.

If your organization doesn’t have [access to MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#get-access), the tunnel’s page shows a **Tunnel token** instead of a banner or **Beta token**. Choose your steps by what you can do with that token:

* **You can show its value:** Follow the steps for “This is a beta tunnel.”
* **You can only rotate it:** Follow the steps for a **Beta token**.

### If the banner says “This is a beta tunnel”

To cut off the tunnel’s access after any leak, follow these steps, which archive it permanently:

<Steps>
  <Step title="Revoke the Tunnels API keys (Owner)">
    On the **Tunnels** page, an Owner revokes each active Tunnels API key with **Manage keys** under **Tunnels API**.
  </Step>

  <Step title="Remove the connectors (Owner)">
    In [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors), an Owner removes each custom connector that points at the tunnel domain.
  </Step>

  <Step title="Archive the tunnel (Owner)">
    <Warning>
      Archiving the tunnel is permanent.
    </Warning>

    The Owner archives the tunnel.
  </Step>

  <Step title="Notify Anthropic">
    Contact your Anthropic account team. If the tunnel’s page showed no banner, also ask for [access to MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#get-access). You need this access to set up a new tunnel.
  </Step>
</Steps>

To complete the response, also follow the first case that applies, if any:

* **A private key, cluster, or host could be exposed:** [Respond to a compromised MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise). Each of these counts as one of its cases, and it also covers an Owner’s account that could be exposed.
* **An Owner’s account could be exposed:** Secure it and [check each tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise#if-an-owners-account-could-be-compromised).

### If the page says “Use connect tokens for this tunnel” or shows a Beta token

If you have to check a tunnel on a release before 3.0.0, ask your Anthropic account team for the check, and revoke no certificate until then.

To respond to the leak, follow each case that applies:

<Steps>
  <Step title="If the Beta token could be exposed">
    It has no **Revoke**, so an Owner rotates it, which disconnects the tunnel clients that use it. The Owner also contacts your Anthropic account team.
  </Step>

  <Step title="If a Tunnels API key, cluster, host, or Owner’s account could be exposed">
    On the **Tunnels** page, an Owner revokes each active key with **Manage keys** under **Tunnels API**. Then, in order, follow each case that applies:

    * **A cluster, host, or Owner’s account:** [Respond to a compromised MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise), which includes the check of each tunnel.
    * **A key:** Treat each tunnel’s Beta token as exposed, as in **If the Beta token could be exposed**. For a tunnel marked “This is a beta tunnel,” follow the [beta tunnel steps](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak#beta-tunnel). Then, [check each tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise#if-an-owners-account-could-be-compromised).
  </Step>

  <Step title="If anything else could be exposed">
    If a [compromise case](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise#when-to-respond-to-a-compromise) applies, follow that page. Otherwise, [respond to a leaked token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak#respond-to-a-leaked-token).
  </Step>
</Steps>

## Considerations

A revoked connect token can’t open new connections. Its open ones end within about 5 minutes or, during an outage of Anthropic’s token check, within 1 hour. Until then, the token’s holder can take your requests, which can fail, but can’t read them with only the token.

## Reference

<CardGroup cols={2}>
  <Card title="Configuration" icon="settings" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration">
    Proxy settings and chart values.
  </Card>

  <Card title="Security model" icon="shield" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security">
    What a tunnel protects and what remains.
  </Card>
</CardGroup>
