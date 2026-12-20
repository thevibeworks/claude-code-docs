---
title: Email
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/email
description: Connect your self-hosted Claude Managed Agents server to an SMTP server so that it can send risk detection alerts and tell you when it pauses an agent.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

[Risk detection](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection) emails you when a daily check finds new high-risk sessions and when it pauses an agent. Set up email once, on the server, before you turn on risk detection.

## Before you begin

* **A self-hosted Claude Managed Agents release that includes risk detection:** [Upgrade every server](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade) first.
* **An SMTP server:** It must offer STARTTLS with a certificate that your server trusts. You can [trust your own certificate authority](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#trust-your-own-certificate-authority). Your server must reach it directly on port 587 unless you set [another port](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#email-settings).

## Set up email

1. Add your SMTP server to the [settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go). Every email goes to all the addresses in `recipients`, and each recipient sees the others. The emails link to the address in `console.url`.

   ```yaml
   mail:
     host: smtp.example.com
     from: cma-server@example.com
     recipients:
       - alerts@example.com
     username: mailer
   console:
     url: https://cma.example.com
   ```

   If the file already has a `console` section, add `url` to it. The server doesn’t start if the file has two `console` sections. On Kubernetes, put the settings under `config` in your existing `server` block. Helm keeps only the last of two blocks with the same name and shows no error. With the quickstart’s mock sign-in provider, the file is `compose.config.oidc.yaml`.

2. Set the password as `CMA_MAIL__PASSWORD` in the server’s environment. If the SMTP server needs no sign-in, remove `username` and set no password.

   <Tabs>
     <Tab title="Docker Compose">
       Add the password to `.env` in single quotes. Write a single quote in the password as `\'`. The password can’t have a backslash at the end or right before a single quote.

       ```text wrap
       CMA_MAIL__PASSWORD='your-password'
       ```
     </Tab>

     <Tab title="Kubernetes">
       To keep the password out of your shell history, run this command on its own, type the password, and press Enter:

       ```bash
       IFS= read -rs SMTP_PASSWORD
       ```

       Then, add it to the `cma-server-keys` Secret with this command, which keeps the Secret’s other keys. If `server.secretName` is set, use that name instead. If your values file has `earlierNames: true`, find the names to use on this page in [Earlier object and command names](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#object-names).

       ```bash
       [ -n "$SMTP_PASSWORD" ] && printf '{"data":{"CMA_MAIL__PASSWORD":"%s"}}' "$(printf %s "$SMTP_PASSWORD" | base64 | tr -d '\n')" \
         | kubectl -n cma-server patch secret cma-server-keys --type merge --patch-file /dev/stdin
       unset SMTP_PASSWORD
       ```

       The command prints `patched` when it works.
     </Tab>
   </Tabs>

3. Restart the server. A restart fails a check that is running.

   <Tabs>
     <Tab title="Docker Compose">
       Use a terminal with no `ANTHROPIC_`, `CMA_`, `SSL_CERT_`, or proxy variables set. Use the same `COMPOSE_FILE` value or `-f` options that started the stack.

       Run `docker compose up -d --force-recreate cma-server`, and check that `docker compose ps cma-server` shows `healthy`. If it doesn’t, run `docker compose logs migrate cma-server`.
     </Tab>

     <Tab title="Kubernetes">
       Follow [Apply a change to the settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file).
     </Tab>
   </Tabs>

## Check the result

Send a test email to each recipient. Replace `user@example.com` with the address.

<Tabs>
  <Tab title="Docker Compose">
    On an Arm host, replace `linux_amd64` with `linux_arm64`.

    ```bash
    docker compose exec cma-server /opt/cma-server/bin/linux_amd64/cma-server check-mail \
      -config /etc/cma-server/config.yaml -to user@example.com
    ```
  </Tab>

  <Tab title="Kubernetes">
    ```bash
    kubectl -n cma-server exec deployment/cma-server -- /usr/local/bin/cma-server check-mail \
      -config /etc/cma-server/config.yaml -to user@example.com
    ```
  </Tab>
</Tabs>

The command says whether the SMTP server accepted the email. If it fails, see [Settings errors](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/troubleshooting#settings-errors). To confirm that the servers use the settings, find `risk detection digest email: on` in the startup log.

Then, [turn on risk detection for your agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/setup).

## Technical details

### Trust your own certificate authority

* **Docker Compose:** If `.env` already sets `SSL_CERT_FILE`, add the certificate to that file. Otherwise, save it beside `docker-compose.yml` as `ca.pem`, and run `chmod go+r ca.pem`. Uncomment the mount to `/etc/cma-server/ca.pem` in `docker-compose.yml`, and set `SSL_CERT_FILE=/etc/cma-server/ca.pem` in `.env`. If the `cma-server` service has its own `volumes:` list, add the mount there too. At each upgrade, copy `ca.pem` and repeat the `docker-compose.yml` edits before you start the new stack.
* **Kubernetes:** If `server.trustedCA.configMapName` is set, add the certificate to that ConfigMap’s `ca.pem` because other connections can use it. Otherwise, run `kubectl -n cma-server create configmap cma-trusted-ca --from-file=ca.pem`, and set that value to `cma-trusted-ca`.

Then, restart the server as in [Set up email](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#set-up-email).

### Email settings

For what each label in this table means, see [How to read the tables](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#how-settings-work). On Docker Compose and Kubernetes, put every setting except the password in the settings file. If you set any `mail` setting other than the password, the server doesn’t start without the three required ones.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `mail.host`<br />`CMA_MAIL__HOST` | None | Required. The hostname or IP address of the SMTP server with no port. The SMTP server’s certificate must match it. On Docker Compose, use the full hostname. |
| `mail.port`<br />`CMA_MAIL__PORT` | `587` | The port of the SMTP server. Your server connects only with STARTTLS, and it doesn’t start if you set `465`. |
| `mail.from`<br />`CMA_MAIL__FROM` | None | Required. The address that the emails come from. It can’t include a display name. |
| `mail.recipients`<br />`CMA_MAIL__RECIPIENTS` | None | Required. The addresses that get every alert, each with no display name. |
| `mail.username`<br />`CMA_MAIL__USERNAME` | None | The name that your server signs in to the SMTP server with. Set both this and `mail.password`, or set neither. With only one, your server can’t send email. For when it also doesn’t start, see the [risk detection settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#settings). |
| `mail.password`<br />`CMA_MAIL__PASSWORD`<br />Environment only | None | The password for `mail.username`. |
| `console.url`<br />`CMA_CONSOLE__URL` | None | The address where people open the [console on your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/console). It must use `https` and have no path. Plain `http` works only for a loopback address or `localhost`. The alerts link to it, and without it they have no link. |
