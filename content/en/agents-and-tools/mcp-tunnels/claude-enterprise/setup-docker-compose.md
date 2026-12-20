---
title: Set up an MCP tunnel in Claude Enterprise with Docker Compose
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose
description: Create a tunnel in claude.ai, deploy the tunnel stack on a Linux host with Docker Compose, and add your MCP servers as connectors.
---

You, the engineer, deploy the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) on a Linux host. An Owner (Owner or Primary Owner) does the steps in claude.ai. Run the commands in bash or zsh. For Kubernetes, [set up the tunnel with Helm](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup) instead.

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

## Prerequisites

You need the following for the deployment:

* A Linux host or VM with Docker Compose 2.24 or later
* A user with access to Docker and `sudo`
* [cosign 3 or later](https://docs.sigstore.dev/cosign/system_config/installation/)
* OpenSSL 3

You also need the following in your organization and its network:

* [Access to MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#get-access), which you request from your Anthropic account team
* The Enterprise plan, an Owner, and a location in one of the [supported regions](https://platform.claude.com/docs/en/api/supported-regions)
* API key creation turned on, because an Owner [can’t create the tunnel’s tokens](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#creating-tunnel-tokens-is-turned-off-for-this-organization) without it
* If you have an [IP allowlist](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements#ip-allowlist), the egress address of the deployment or its forward proxy, added by an Owner
* A firewall that allows DNS and [outbound connections](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements#outbound-connections) on TCP 443 to the required hostnames

Your MCP servers must use the Streamable HTTP transport, [require OAuth](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#require-authentication), and fit the [limits for MCP servers](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#limits-to-design-for).

If your network has a forward proxy, first [set up the forward proxy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy). Skip that if you already did it for this install, or if you’re following [Add a host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#add-a-host), which copies the first host’s files.

## Choose who creates the certificates

The stack’s proxy (`mcp-proxy`) needs a server certificate from a certificate authority (CA) that the tunnel trusts. The stack’s setup component can create both and add the CA with an Owner’s setup token through the [tunnel certificate API](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-certificate-api), which is in beta.

Choose the first option that fits, and tell the Owner whether you need a setup token.

| Option | Use when | Trade-off |
| ----- | ----- | ----- |
| Your own server certificate | The CA key must stay out of the deployment | You create a dedicated CA, and you issue and renew the certificate |
| Your own CA | The deployment can’t have a setup token or access to `api.anthropic.com` | You create the CA, and its key is in the deployment |
| Setup token | Neither of the others fits | The CA key is in the deployment |

The first two options are [your own certificates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates).

## Create a tunnel and its tokens

If you only need one more host beside a running Docker Compose install, [add a host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#add-a-host) instead of following this page.

For another install of an existing tunnel, the Owner opens that tunnel’s page in place of step 1 and names the new connect token for this install.

After your organization has [access to MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#get-access), an Owner creates the tunnel and its tokens with these steps:

<Steps>
  <Step title="Create the tunnel">
    In claude.ai, go to [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) and click **Create tunnel**. Enter a name, which can’t be changed later.
  </Step>

  <Step title="Create a connect token">
    <Warning>
      Any tunnel client that connects with this token can receive any request for the tunnel.
    </Warning>

    On the tunnel’s page, under **Connect tokens**, click **Create connect token**. Enter a name and select a lifetime under **Expires in**. Copy the token, which is shown once, and record when it expires to [track expiry dates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#track-expiry-dates).
  </Step>

  <Step title="Copy the ID and the domain">
    Copy the **Tunnel ID**, which starts with `tnl_`, and the **Domain**, which looks like `abc123.tunnel.anthropic.com`.
  </Step>

  <Step title="Create a setup token">
    <Warning>
      A setup token’s holder can add or revoke a CA on the tunnel.
    </Warning>

    Skip this step if the engineer uses their own certificates.

    Under **Setup tokens**, click **Create setup token** and enter a name. The token expires after 1 day unless you select 7 days under **Expires in**. Copy the token, which is shown once.
  </Step>

  <Step title="Hand over the values">
    Give the engineer the ID and the domain, and send the tokens through your organization’s secrets manager.
  </Step>
</Steps>

## Verify the release

If you built images for a forward proxy on a release different from the one that you verify here, [build the images again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#add-the-ca-to-the-images) on this one.

Anthropic’s release workflow signs the Helm chart and both images, `tunnel-gateway` (the proxy) and `tunnel-client`. Helm, Argo CD, and Docker don’t check these signatures, so check them before each install or upgrade.

Take the chart version and the three digests from [MCP tunnel releases](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases), not from the registry, because older signed releases also pass the signature check. Use the version and digests in place of the placeholders in each command, here and in later steps. Each digest starts with `sha256:`. If the signing identity changes, the releases page gives the new value for `--certificate-identity-regexp`.

With cosign 3 or later, check the signatures and the provenance.

```bash
(
  set -- \
    --certificate-identity-regexp '^https://github\.com/anthropics/(mcp-gateway|tunnel)/\.github/workflows/publish\.yml@refs/heads/main$' \
    --certificate-oidc-issuer https://token.actions.githubusercontent.com
  for REF in \
    us-docker.pkg.dev/anthropic-public-registry/charts/tunnel@<chart-digest> \
    us-docker.pkg.dev/anthropic-public-registry/images/tunnel-gateway@<gateway-digest> \
    us-docker.pkg.dev/anthropic-public-registry/images/tunnel-client@<client-digest>
  do
    cosign verify "$@" "$REF" > /dev/null &&
      cosign verify-attestation --type slsaprovenance1 "$@" "$REF" > /dev/null &&
      echo "Verified $REF" || exit 1
  done
)
```

Count the `Verified` lines:

* **Three:** Deploy by these digests. To use a [private registry](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-your-own-registry), copy the release to it.
* **Fewer:** Don’t deploy the release. Find the fix under [Verification fails](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#verification-fails).

## Write the deployment files

These steps give you a reference deployment, and you are responsible for adapting it to your organization’s security requirements.

For more hosts, set up the first one here, and then [add a host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#add-a-host).

### Prepare the deployment directory

For another install of an existing tunnel, use the same tunnel ID and domain. For any install, if you copied the release to a private registry, use your copies’ addresses in `PROXY_IMAGE` and `TUNNEL_CLIENT_IMAGE`.

<Warning>
  If the host already runs a tunnel stack from a directory named `mcp-tunnel`, use another [install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name). The same name replaces that stack’s containers and can overwrite its files.
</Warning>

Create the directory and its `.env` file with your tunnel ID, tunnel domain, and image digests.

```bash
mkdir -p mcp-tunnel/config && cd mcp-tunnel
cat > .env <<'EOF'
TUNNEL_ID=tnl_01...
TUNNEL_DOMAIN=abc123.tunnel.anthropic.com
PROXY_IMAGE=us-docker.pkg.dev/anthropic-public-registry/images/tunnel-gateway@<gateway-digest>
TUNNEL_CLIENT_IMAGE=us-docker.pkg.dev/anthropic-public-registry/images/tunnel-client@<client-digest>
EOF
sudo install -d -m 0700 -o 65532 -g 65532 data
```

Run the remaining commands from this directory.

Ask an Owner to compare the tunnel ID and domain in `values.yaml` (Helm) or `.env` (Docker Compose) with the tunnel’s page, because the setup component can’t detect a wrong domain.

### Write docker-compose.yaml

<Warning>
  The proxy doesn’t authenticate its caller, so any process that can reach it can reach your MCP servers.
</Warning>

Keep other processes away from the proxy:

* Keep the Compose file free of `ports` entries.
* Keep other containers off the Docker network that Compose creates.
* Limit who can run processes on the host.

Create the Compose file.

```bash
cat > docker-compose.yaml <<'EOF'
x-hardening: &hardening
  user: "65532:65532"
  read_only: true
  security_opt:
    - no-new-privileges:true
  cap_drop:
    - ALL
  logging:
    options:
      max-size: "10m"
      max-file: "3"

services:
  setup:
    <<: *hardening
    image: ${PROXY_IMAGE:?}
    entrypoint: ["/setup"]
    command:
      - init
      - --api-url=https://api.anthropic.com
      - --output=dir:/data
      - --transport=relay
      - --tunnel-id=${TUNNEL_ID:?}
      - --tunnel-domain=${TUNNEL_DOMAIN:?}
      - --skip-token
      - --register-ca
    volumes:
      - ./data:/data
    profiles: ["setup"]

  mcp-proxy:
    <<: *hardening
    image: ${PROXY_IMAGE:?}
    command: ["-config=/etc/mcp-gateway/config.yaml", "-tunnel-domain=${TUNNEL_DOMAIN:?}"]
    # Only these files: the proxy must not read the CA key or the connect token.
    volumes:
      - {type: bind, source: ./config/mcp-proxy.yaml, target: /etc/mcp-gateway/config.yaml, read_only: true, bind: {create_host_path: false}}
      - {type: bind, source: ./data/tls.crt, target: /data/tls.crt, read_only: true, bind: {create_host_path: false}}
      - {type: bind, source: ./data/tls.key, target: /data/tls.key, read_only: true, bind: {create_host_path: false}}
    restart: unless-stopped
    # Longer than shutdown_timeout in the proxy config
    stop_grace_period: 35s

  tunnel-client:
    <<: *hardening
    image: ${TUNNEL_CLIENT_IMAGE:?}
    command: ["connect", "--config=/etc/tunnel-client/config.yaml"]
    environment:
      TUNNEL_ID: ${TUNNEL_ID:?}
    # Compose stops the client before the proxy, and restarts it with the proxy.
    depends_on:
      mcp-proxy: {condition: service_started, restart: true}
    volumes:
      - {type: bind, source: ./config/tunnel-client.yaml, target: /etc/tunnel-client/config.yaml, read_only: true, bind: {create_host_path: false}}
      - {type: bind, source: ./data/connect-token, target: /etc/tunnel-client/connect-token, read_only: true, bind: {create_host_path: false}}
    restart: unless-stopped
    # Longer than drain_timeout in the client config
    stop_grace_period: 70s
EOF
```

### Add forward proxy values

Skip this section unless your network has a forward proxy.

<Steps>
  <Step title="Prepare the forward proxy’s address">
    Give the setup component and the tunnel client the forward proxy’s address in the `HTTPS_PROXY` environment variable:

    * Start the address with `http://`.
    * Don’t set `HTTP_PROXY`. You need no `NO_PROXY`, because only connections to Anthropic use the forward proxy.
    * If the forward proxy requires credentials, prefer a rule that lets the stack through without them.
  </Step>

  <Step title="Add the address to the Compose file">
    In `docker-compose.yaml`, add a line such as `HTTPS_PROXY: http://proxy.example.corp:3128` under `environment` for each of these services:

    * **`tunnel-client`:** Use its existing `environment` key.
    * **`setup`:** Add an `environment` key. If you deleted this service to use your own server certificate, skip it.
  </Step>

  <Step title="Use any images that you built">
    Point the deployment at each image that you built for the forward proxy, if any.

    In `.env`, set `PROXY_IMAGE` for `tunnel-gateway` and `TUNNEL_CLIENT_IMAGE` for `tunnel-client`, each as `<repository>@<digest>`. Sign in to your registry on each host.
  </Step>
</Steps>

### Write the proxy and client configs

The tunnel stack needs at least one [route to a server](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works). Each route follows these rules:

* **Name:** Use lowercase letters, digits, and hyphens.
* **Internal URL:** Use the form `scheme://host:port` with no path. An `https://` URL also needs `include_system_cas` or a mounted `ca_file` from the [proxy settings](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#proxy-settings).
* **Server:** Route only to MCP servers that [require OAuth](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#require-authentication) and, if sign-in needs it, to their authorization server. That server needs a route for [OAuth sign-in through a tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth) if it’s inside your network or its source-IP allowlist blocks Anthropic.

For another install of an existing tunnel, use the same routes.

From the deployment directory, create the config files with these edits:

* Replace `docs` and `search` with your routes. List each one twice: under `routes` in the proxy config and by name under `servers` in the tunnel client config.
* To protect against server-side request forgery, set `upstream.allowed_ips` to the narrowest ranges that cover the servers that you route to.
* Leave `${TUNNEL_ID}` as written.

```bash
cat > config/mcp-proxy.yaml <<'EOF'
listen_addr: ":8080"
log_level: info
shutdown_timeout: 30s
# The proxy then refuses unknown keys in this file.
local_tunnel_client: true
tls:
  cert_file: /data/tls.crt
  key_file: /data/tls.key
routes:
  docs: http://docs-mcp.example.corp:8080
  search: http://10.0.12.7:9000
upstream:
  allowed_ips:
    - 10.0.0.0/8
EOF

cat > config/tunnel-client.yaml <<'EOF'
relay:
  tunnel_id: ${TUNNEL_ID}
  token_file: /etc/tunnel-client/connect-token
proxy:
  url: http://mcp-proxy:8080
  allow_non_loopback: true
drain_timeout: 60s
servers:
  - name: docs
  - name: search
EOF

chmod 644 config/*.yaml
```

## Set up the certificates

If you use your own certificates and the tunnel already has a setup token, first [revoke the setup token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#revoke-the-setup-token) and check the tunnel’s CAs. Then, return here, and skip that step when you reach it.

<Tabs>
  <Tab title="Setup token">
    From the deployment directory, run the setup component, which writes its CA and the proxy’s server certificate to `data/` and keeps a CA that it finds there. Paste the setup token at the prompt.

    ```bash
    (
      printf 'Setup token: '; read -rs API_TOKEN; echo
      export API_TOKEN
      docker compose run --rm -T -e API_TOKEN setup </dev/null
    )
    ```

    The log ends with `init completed successfully`.

    If setup fails, keep `data/`, correct the [setup error](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#setup-errors), and run the command again.
  </Tab>

  <Tab title="Your own CA">
    The CA lasts 5 years, and you [replace your own CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#replace-your-own-ca) more than 90 days before it expires.

    Reuse a CA that you already created for this option if it’s active on the tunnel and setup hasn’t refused it, as when several clusters share it. In that case, use its files (`ca.crt` and `ca.key`) and skip the first two steps.

    <Steps>
      <Step title="Create the CA">
        <Warning>
          Keep your company CA out of the deployment. Anyone who can read the namespace’s Secrets (Kubernetes) or `data/` (Docker Compose) can read the CA key.
        </Warning>

        In a new, empty directory, create a CA for this tunnel only.

        ```bash
        (umask 077; openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:secp384r1 \
          -pkeyopt ec_param_enc:named_curve -nodes -sha384 -days 1825 -keyout ca.key -out ca.crt \
          -config <(printf '%s\n' '[req]' prompt=no distinguished_name=dn x509_extensions=ca \
            '[dn]' 'CN=MCP Tunnel CA' '[ca]' basicConstraints=critical,CA:TRUE,pathlen:0 \
            keyUsage=critical,keyCertSign,cRLSign subjectKeyIdentifier=hash))
        ```
      </Step>

      <Step title="Add the CA to the tunnel">
        With an Owner, [add the CA to the tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#add-a-ca-to-the-tunnel).
      </Step>

      <Step title="Point the setup component at the CA">
        In `docker-compose.yaml`, replace the `--register-ca` line with this one.

        ```yaml docker-compose.yaml
              - --ca-dir=/data/own-ca
        ```
      </Step>

      <Step title="Copy the CA and run setup">
        From the deployment directory, copy the CA into `data/` and run setup.

        ```bash
        sudo install -d -m 0700 -o 65532 -g 65532 data/own-ca &&
          sudo install -m 0400 -o 65532 -g 65532 /path/to/ca.crt /path/to/ca.key data/own-ca/ &&
          docker compose run --rm -T setup
        ```

        The log ends with `init completed successfully`. If it doesn’t, correct the [setup error](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#setup-errors).
      </Step>

      <Step title="Secure the CA key">
        Move the CA’s `ca.key` from the directory where you created it to your secrets manager. If you reused a CA, delete your working copy of `ca.key`.

        Keep the copy in `data/own-ca`, which setup reads.
      </Step>
    </Steps>
  </Tab>

  <Tab title="Your own server certificate">
    The deployment runs no setup component and no renewal job, so [renew your server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#renew-your-server-certificate) before it expires.

    <Warning>
      Dedicate the CA to the tunnel. Anyone who holds a connect token can impersonate your proxy if they can get a certificate for your tunnel domain from your CA.
    </Warning>

    If you already created a CA for this option and it’s active on the tunnel, use its `ca.crt` and skip steps 1 and 3, because a new CA takes one of the tunnel’s two places.

    Create and check the certificates before you deploy:

    <Steps>
      <Step title="Create the CA">
        In your certificate system, create a self-signed root CA that meets all the [CA certificate requirements](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements#ca-certificate-requirements). Save its certificate as `ca.crt`.
      </Step>

      <Step title="Issue the server certificate">
        Directly from that CA, issue `tls.crt` and `tls.key` that meet all the [server certificate requirements](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements#server-certificate-requirements). With the domain from the tunnel’s page, name one of these:

        * The wildcard `*.<your-tunnel-domain>`
        * Each route’s hostname, such as `docs.abc123.tunnel.anthropic.com`
      </Step>

      <Step title="Add the CA to the tunnel">
        With an Owner, [add the CA to the tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#add-a-ca-to-the-tunnel).
      </Step>

      <Step title="Check the server certificate">
        [Check the server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#check-a-server-certificate), and continue only if it passes.
      </Step>

      <Step title="Remove the setup component">
        Delete the `setup` service from `docker-compose.yaml`.
      </Step>

      <Step title="Give the certificate to the proxy">
        From the deployment directory, copy the certificate and its key into `data/`.

        ```bash
        sudo install -m 0600 -o 65532 -g 65532 /path/to/tls.crt /path/to/tls.key data/
        ```
      </Step>
    </Steps>
  </Tab>
</Tabs>

### Revoke the setup token

With the **Setup token** option, revoke the token as soon as setup passes. A running install and its renewals don’t need it.

If no setup token was created for the tunnel, skip the following steps.

<Warning>
  Until the setup token is revoked or expires, its holder can add or revoke a CA on the tunnel.
</Warning>

To revoke a setup token and check the tunnel’s CAs, do these steps once for each token:

<Steps>
  <Step title="Revoke the token">
    If the token isn’t revoked yet, ask an Owner to revoke it under **Setup tokens** on the tunnel’s page.
  </Step>

  <Step title="Print the CA fingerprints">
    [Print the CA fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint) of each install of the tunnel, including stopped ones and any that share a cluster or host. Use each install’s own name and cluster context on Helm or its own deployment directory on Docker Compose. An added host uses its first host’s CA.
  </Step>

  <Step title="Compare the fingerprints with the tunnel’s page">
    Ask the Owner to compare the fingerprints with **Certificates** on the tunnel’s page, because revoking the token doesn’t remove a CA that it added. Don’t expect a forward proxy’s CA among them.
  </Step>
</Steps>

If nobody can account for a listed CA, work with an Owner to follow [Revoke an unused certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#revoke-an-unused-certificate), which first rules out an old CA that an install still serves. If the CA is still unexplained after that check, also [respond to a compromised MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise), even if the Owner revoked it.

## Start the stack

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

Then, start the stack.

```bash
docker compose up -d
```

### Schedule certificate renewal

Skip this section only if you use your own server certificate.

A daily command [renews the server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#renew-the-server-certificate), which lasts 90 days, when 30 days or less remain. To test and schedule the command, follow these steps:

<Steps>
  <Step title="Test the command">
    Put the deployment directory’s path in this command and run it once.

    ```bash
    cd /path/to/mcp-tunnel && docker compose run --rm -T setup renew-cert --output=dir:/data --renew-before=720h
    ```

    On a new install, the log shows `server certificate not yet due for renewal; skipping`.
  </Step>

  <Step title="Schedule the command">
    Schedule the command daily as a user with access to Docker, for example with cron, and alert when it fails.
  </Step>
</Steps>

### Protect the data directory

The `data/` directory holds the TLS key, the connect token, and, unless you use your own server certificate, the CA key. Protect it with your file-permission and encryption-at-rest controls. Treat access to Docker as root access, and keep an encrypted backup. Renew the backup after each new CA or token.

### Check the connection

Search the tunnel client’s log for `relay authenticated`, which shows that Anthropic accepted the [connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials).

```bash
docker compose logs tunnel-client | grep -E "relay authenticated|at capacity"
```

The `relay authenticated` lines list your route names, and no `at capacity` line appears.

If your output differs, find your case in [Check an MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#check-the-connection). Only the tool call in [Verify the tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#verify) proves that the domain and the certificate are correct.

## Add your servers as connectors

For another install of an existing tunnel, skip each server that already has a connector.

Each MCP server needs one custom connector. Its URL joins the route name, the tunnel domain from the tunnel’s page, and the server’s path, as in `https://docs.abc123.tunnel.anthropic.com/mcp`.

If the OAuth authorization server is inside your network or its source-IP allowlist blocks Anthropic, first find its case:

* **No route on the tunnel:** [Set up OAuth sign-in](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth) in place of the following steps.
* **A route and no [split metadata](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#publish-split-metadata):** [Set the Tunnel OAuth configuration](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#set-the-tunnel-oauth-configuration) in place of the following steps.
* **A route and split metadata:** Check that `authorization_servers` in this MCP server’s `/.well-known/oauth-protected-resource` lists that route’s hostname, or sign-in can fail. If it does, continue. If it doesn’t, edit that document as step 4 of [Publish split metadata](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#publish-split-metadata) shows.

Give an Owner the connector URL, the [authentication settings](https://claude.com/docs/connectors/custom/add-unlisted#choose-authentication-settings) to choose, and any OAuth client ID. To add the connector, the Owner then follows these steps:

<Steps>
  <Step title="Start a custom connector">
    In claude.ai, go to **Organization settings > Connectors** and click **Add** or **Add connector**. Select the custom connector option. If the dialog asks for a type, select **Web**.
  </Step>

  <Step title="Enter the URL, name, and authentication settings">
    Enter the connector URL, check or enter the name, and then choose the authentication settings.
  </Step>

  <Step title="Add the connector">
    Leave **Tunnel OAuth configuration** off and click **Add**.
  </Step>
</Steps>

## Verify

For another install of an existing tunnel, repeat the test until the `mcp-proxy` log of this install shows `request completed` with status `200` or `202`.

Test the tunnel with a member of your organization. The member finds the connector in their connector settings in claude.ai and clicks **Connect** to sign in, as [Add a connector by URL](https://claude.com/docs/connectors/custom/add-unlisted#add-a-connector-by-url) describes. Then, the member asks Claude to use one of the connector’s tools.

Within 2 minutes of the call, run the following command.

```bash
docker compose logs --since 2m mcp-proxy | grep "request completed"
```

Find the line with the connector’s hostname in `request_host`. Your MCP server’s response is in `status`:

* **`200` or `202` at the time of the request:** The tunnel works.
* **`401` before sign-in:** This is normal.
* **No line or another status for the call:** [Find where the request failed](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#find-where-a-request-failed).

With several clusters or hosts, read the log on each, and repeat the call until each one shows a new line, unless your procedure names the install to test.

## Clean up

Only when you don’t need the tunnel anymore, [remove the tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/remove-a-tunnel).

## More on MCP tunnels

<CardGroup cols={2}>
  <Card title="How MCP tunnels work" icon="link" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview">
    Get access and follow a request’s path.
  </Card>

  <Card title="Set up with Helm" icon="rocket" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup">
    Deploy on Kubernetes and test a tool call.
  </Card>

  <Card title="Migration" icon="code" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration">
    Upgrade a release or leave research preview.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting">
    Match a symptom or an error to its fix.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Configuration" icon="settings" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration">
    Proxy settings and chart values.
  </Card>

  <Card title="Network requirements" icon="link" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements">
    Hostnames, ports, and forward proxy settings.
  </Card>

  <Card title="Limits and credentials" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits">
    Credential lifetimes and maximums.
  </Card>

  <Card title="Security model" icon="shield" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security">
    What a tunnel protects and what remains.
  </Card>

  <Card title="Setup repairs" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs">
    Run setup again or revoke an unused CA.
  </Card>

  <Card title="Releases" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases">
    Versions and digests.
  </Card>

  <Card title="Wrong domain or ID" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id">
    Correct the value that setup stored.
  </Card>

  <Card title="Certificate requirements" icon="lock" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements">
    Rules for your CA and server certificate.
  </Card>
</CardGroup>
