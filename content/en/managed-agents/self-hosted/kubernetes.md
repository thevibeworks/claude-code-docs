---
title: Deploy on Kubernetes
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes
description: Install the self-hosted Claude Managed Agents server and its sandboxes on a Kubernetes cluster with the two Helm charts in the release archive, then run a first session in a sandbox pod.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

This page takes an empty Google Kubernetes Engine (GKE) cluster to a session that runs a tool in a sandbox pod. It uses the two Helm charts in the release archive, which run the whole stack on the cluster:

* **`cma-server`:** Applies the database schema and runs two servers behind a Service, in the namespace `cma-server`.
* **`cma-sandboxes`:** Runs a dispatcher and the sandbox pods in the namespace `cma`. The dispatcher polls the server for work and gives each session its own sandbox pod, where a worker runs the agent’s shell and file tools.

Your PostgreSQL database stays outside both. On another kind of cluster, the steps are the same, but the cluster prerequisites and a few chart values differ. See [Other clusters](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#other-clusters).

## Prerequisites

* **A cluster:** Kubernetes 1.30 or later, with:

  * The Agent Sandbox controller (on GKE, the [Agent Sandbox add-on](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#set-up-the-add-on-on-gke))
  * Nodes that run gVisor (on GKE, a [GKE Sandbox node pool](https://docs.cloud.google.com/kubernetes-engine/docs/how-to/sandbox-pods))
  * A network plugin that enforces NetworkPolicy (on GKE, Dataplane V2 or Calico)

* **A database:** PostgreSQL 16 or later that the cluster can reach.

* **A registry:** One that the cluster can pull from. You build the images yourself.

* **A Claude API key:** The server uses it for model calls. To use another provider, see [Inference provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider).

* **Permissions:** Cluster-admin rights or the equivalent. The install creates namespaces, Roles, and a ClusterRoleBinding.

* **Tools on your machine:** `helm`, `kubectl`, `docker buildx`, `openssl`, and the [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart#installation).

* **The release archive:** To request access to the download, contact your Anthropic account team. If your organization already has access, follow the note at the top of this page. After you download the archive, extract it. Run every command on this page from its top directory.

## Install the stack

<Steps>
  <Step title="Build and push the images">
    Set these variables to your own values. `PLATFORM` is your nodes’ architecture. `TAG` is the release’s version, which is in the archive’s name after the `v`. Both charts expect images that have this version as their tag.

    ```bash
    REGISTRY=us-docker.pkg.dev/my-project/cma
    TAG=1.2.3
    PLATFORM=linux/amd64
    ```

    Then build and push the three images:

    ```bash
    docker buildx build --platform "$PLATFORM" -f kubernetes/server/Dockerfile -t "$REGISTRY/cma-server-image:$TAG" --push .
    docker buildx build --platform "$PLATFORM" -f kubernetes/dispatcher/Dockerfile -t "$REGISTRY/cma-dispatcher:$TAG" --push .
    docker buildx build --platform "$PLATFORM" -t "$REGISTRY/cma-sandbox:$TAG" --push kubernetes/sandbox
    ```
  </Step>

  <Step title="Create a secrets file and the database">
    Create a file with a generated database password and a placeholder for your Claude API key:

    ```bash
    cat > secrets.env <<EOF
    PG_PASSWORD=$(openssl rand -hex 32)
    UPSTREAM_KEY=sk-ant-...
    EOF
    chmod 600 secrets.env
    ```

    Open `secrets.env` in an editor and replace `sk-ant-...` with your Claude API key. Then connect to your database server as an administrator, for example, with `psql`. Run this SQL, with the value of `PG_PASSWORD` in place of `...`:

    ```sql
    CREATE ROLE cma_server LOGIN PASSWORD '...';
    GRANT cma_server TO CURRENT_USER;
    CREATE DATABASE cma_server OWNER cma_server;
    ```
  </Step>

  <Step title="Create the server’s namespace and Secrets">
    Create the server’s namespace and its Secrets:

    ```bash
    source secrets.env
    ENCRYPTION_KEY=$(openssl rand -base64 32)
    kubectl create namespace cma-server
    kubectl label namespace cma-server pod-security.kubernetes.io/enforce=restricted pod-security.kubernetes.io/enforce-version=latest
    kubectl -n cma-server create secret generic cma-server-db --from-env-file=/dev/stdin <<EOF
    PGPASSWORD=$PG_PASSWORD
    EOF
    kubectl -n cma-server create secret generic cma-server-keys --from-env-file=/dev/stdin <<EOF
    CMA_SERVER__API_KEY=$(openssl rand -hex 32)
    CMA_STORE__CREDENTIALS_ENCRYPTION_KEY=$ENCRYPTION_KEY
    EOF
    kubectl -n cma-server create secret generic cma-server-upstream --from-env-file=/dev/stdin <<EOF
    ANTHROPIC_API_KEY=$UPSTREAM_KEY
    EOF
    ```

    Print the encryption key with `echo "$ENCRYPTION_KEY"`, and keep a copy outside the cluster. The server uses this key to encrypt the credentials that it stores, and a restored database needs it. Then delete `secrets.env`. The `cma-server-db` Secret keeps the database password.
  </Step>

  <Step title="Create the sandboxes’ namespace and certificate">
    Create the sandboxes’ namespace, and a certificate that the dispatcher serves and the sandboxes trust:

    ```bash
    kubectl create namespace cma
    kubectl label namespace cma pod-security.kubernetes.io/enforce=restricted pod-security.kubernetes.io/enforce-version=latest
    (umask 077 && openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-384 -pkeyopt ec_param_enc:named_curve -nodes -days 825 \
      -subj "/CN=cma-dispatcher.cma.svc" \
      -addext "subjectAltName=DNS:cma-dispatcher.cma.svc,DNS:cma-dispatcher.cma.svc.cluster.local" \
      -keyout tls.key -out tls.crt)
    kubectl -n cma create secret tls cma-dispatcher-tls --cert=tls.crt --key=tls.key --dry-run=client -o yaml | kubectl apply -f - &&
    kubectl -n cma create configmap cma-dispatcher-ca --from-file=ca.crt=tls.crt --dry-run=client -o yaml | kubectl apply -f - && rm -f tls.key
    ```
  </Step>

  <Step title="Install the server">
    Save this as `cma-server-values.yaml`, with your registry and your database’s address:

    ```yaml
    earlierNames: false   # a new install
    image:
      registry: us-docker.pkg.dev/my-project/cma   # REGISTRY in the build commands
    database:
      # If the database doesn't store passwords as SCRAM, leave out require_auth.
      url: host=10.20.0.5 port=5432 user=cma_server dbname=cma_server sslmode=require require_auth=scram-sha-256   # your database's address
    environments:
      - name: default
        namespace: cma
    ```

    Add this line at the top level of the file. Replace `1.2.3` with the version that you set as `TAG` in the first step:

    ```yaml
    release: 1.2.3
    ```

    Without `release`, the install works, but the chart refuses any later `helm upgrade`, even one that only changes a setting.

    Then, install the chart:

    ```bash
    helm install cma-server kubernetes/server/chart --namespace cma-server -f cma-server-values.yaml --wait
    kubectl -n cma-server logs job/cma-server-environment-default
    ```

    The install creates the environment `default` and stores its key in the Secret `cma-environment` in the namespace `cma`. The second command prints one line that starts `filled Secret cma/cma-environment`. If a first `helm install` fails, run `helm uninstall` for that release before you install again.
  </Step>

  <Step title="Find the cluster addresses to block">
    This install lets sandboxes reach the public internet. A cluster’s API endpoint usually has a public address, so sandboxes could reach it too. To block it, you list its address under `egress.clusterCIDRs` in the next step.

    To print the address, run `gcloud container clusters describe my-cluster --format 'value(endpoint)'` with your cluster’s name.

    The chart itself blocks the private ranges `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`, and `100.64.0.0/10`. If your cluster has a pod, service, or node range outside those four, list that range as well.
  </Step>

  <Step title="Install the sandboxes">
    <Warning>
      With `egress.mode: publicInternet`, code in a sandbox can send any data that it can read to the public internet. If your agents handle sensitive data or untrusted content, [choose a narrower mode](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#what-sandboxes-can-reach) before you install.
    </Warning>

    Save this as `cma-values.yaml`, with your registry and the addresses from the previous step:

    ```yaml
    platform: gke
    image:
      registry: us-docker.pkg.dev/my-project/cma   # REGISTRY in the build commands
    egress:
      mode: publicInternet
      clusterCIDRs:
        - 203.0.113.10/32                          # the cluster's API endpoint
      cmaServer:
        pods:
          namespace: cma-server
          matchLabels:
            anthropic.com/role: server
        port: 8400
    ```

    Copy the `release` line from `cma-server-values.yaml` into this file, because this chart also refuses `helm upgrade` without it.

    `egress.cmaServer` opens the path to your servers.

    If your cluster uses one of these DNS setups, add a line to the file:

    * **Cloud DNS for GKE, which Autopilot clusters use:** `gke: {dns: cloudDns}`
    * **NodeLocal DNSCache:** `gke: {dns: nodeLocalCache, kubeDnsUpstreamIP: <address>}`. To print the address, run `kubectl -n kube-system get svc kube-dns-upstream -o jsonpath='{.spec.clusterIP}'`.

    By default, sandboxes can’t start while your registry is down. To use images already on the nodes, set `image.pullPolicy` to `IfNotPresent`. With that policy, never reuse a tag, or nodes keep running the old image.

    Then, install the chart:

    ```bash
    helm install cma kubernetes/chart --namespace cma -f cma-values.yaml --wait
    ```
  </Step>
</Steps>

## Run a session

These steps use a new install’s names. If your server values file has `earlierNames: true`, find the names to use instead in [Earlier object and command names](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#object-names).

<Steps>
  <Step title="Forward the server’s port">
    In one terminal, forward the server’s port to your machine:

    ```bash
    kubectl -n cma-server port-forward --address 127.0.0.1 svc/cma-server 8400:8400
    ```

    With `--address 127.0.0.1`, the command fails if another program already holds the port. In that case, free the port and run the command again before you continue, because that program could read the keys that you send there. Use `127.0.0.1`, not `localhost`, to reach the server.
  </Step>

  <Step title="Point the CLI at your server">
    In a second terminal, point the `ant` CLI at the forwarded port and read the server API key from the `cma-server-keys` Secret:

    ```bash
    export ANTHROPIC_BASE_URL=http://127.0.0.1:8400
    export ANTHROPIC_API_KEY=$(kubectl -n cma-server get secret cma-server-keys -o jsonpath='{.data.CMA_SERVER__API_KEY}' | base64 -d)
    ```
  </Step>

  <Step title="Create an agent and ask it to run a command">
    Follow three steps of the quickstart’s [Run your first session](https://platform.claude.com/docs/en/managed-agents/self-hosted/quickstart#run-your-first-session): Create an agent, Start a session, and Ask the agent to run a command. In Start a session, replace `compose-sandbox` with `default`, the name of the environment that the charts create.
  </Step>

  <Step title="Find the sandbox pod">
    The agent replies with the hostname of the pod that ran the command. In a third terminal, `kubectl -n cma get pods` lists a pod of that name beside the dispatcher’s. By default, the pod goes away about 5 minutes after the agent’s turn ends. If it isn’t in the list, ask the agent to run `hostname` again.

    To leave the chat, press Ctrl+C.
  </Step>
</Steps>

## Put TLS in front of the server

The server speaks plain HTTP on port 8400, and requests from your applications carry the server API key. Before clients outside the cluster connect, put a load balancer or ingress that terminates TLS in front of the `cma-server` Service. It must:

* Pass request paths and headers through unchanged.
* Accept request bodies up to 32 MiB. If you use the Files API, set [higher limits for uploads](https://platform.claude.com/docs/en/managed-agents/self-hosted/files#considerations).
* Pass responses through unbuffered.
* Set a default read timeout of 2 minutes. For Git requests, set a read timeout of 10 minutes for paths matching `^/cma-[a-z]+/git/`.
* Send traffic only to servers that are ready. The `cma-server` Service already does this. A load balancer that reaches the pods directly must probe `/cma-server/readyz` on each pod and skip one that returns `503`.
* Never resend a `POST` that a server already accepted.
* Never cache a response.

To check it from outside the cluster, run `curl -s https://<host>/cma-server/healthz`. The response is `{"status":"ok"}`.

## What sandboxes can reach

In `cma-values.yaml`, `egress.mode` sets what sandboxes can reach:

| `egress.mode` | What sandboxes can reach |
| ----- | ----- |
| `closed`, the default | Your servers and the dispatcher, and no DNS server |
| `publicInternet` | Your servers, the dispatcher, a DNS server, and the public internet |
| `gateway` | Your servers, the dispatcher, and, through the egress gateway, the hosts that you list. See [Turn on the gateway on Kubernetes](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#turn-on-the-gateway-on-kubernetes). |

A prompt injection can make an agent send data to any address that its sandbox can reach. Use the narrowest mode in which your agents’ commands work:

* **`closed`, if commands need no network:** Commands such as `pip install` and `curl` to a website fail in this mode. See [Block internet access](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#closed-mode).
* **`gateway`, if commands need only certain hosts:** List only those hosts. Code in a sandbox can send data to any host on the list that accepts uploads, such as a Git host. Leave out `api.anthropic.com`. These sandboxes don’t need it, and code that brings a Developer API key of its own can send data out through it. If you haven’t installed the sandboxes yet, replace `upgrade` with `install` in the last `helm` command of the [gateway’s steps](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#install-the-gateway).
* **`publicInternet`, if commands need the whole internet:** Use it only for agents that handle neither sensitive data nor untrusted content.

Choose a mode before you run real sessions. After a change to or from `closed` or `gateway`, existing sandboxes stop working, and replacing them deletes their `/workspace` files.

The mode limits only the sandbox’s own traffic. Your server makes the model calls and connects to MCP servers, so they work in every mode. An agent can still send data through them.

### Block internet access

On AKS, first meet the [requirements for `closed` mode](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#other-clusters). On any cluster, a sandbox doesn’t start in this mode if it can reach a DNS server on its node, such as NodeLocal DNSCache. See [Startup checks](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#startup-checks).

A `closed` sandbox has no DNS, so it needs your server’s IP address. Print the address after you install the server:

```bash
kubectl -n cma-server get svc cma-server -o jsonpath='{.spec.clusterIP}'
```

If your server values file has `earlierNames: true`, the Service is named `cma-onprem`. Use that name in this command and in the next block’s `name` value.

In `cma-values.yaml`, replace the whole `egress` block with this one and set your server’s address:

```yaml
egress:
  mode: closed
  closed:
    hosts:
      - name: cma-server.cma-server.svc
        address: 10.96.0.20   # your server's address
  cmaServer:
    pods:
      namespace: cma-server
      matchLabels:
        anthropic.com/role: server
    port: 8400
```

Then, apply the file:

* **On a first install:** Install the sandboxes as in the last step of [Install the stack](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#install-the-stack).
* **On an existing install:** This permanently deletes every session’s `/workspace` files, even if the session has finished. Let running sessions finish and [copy the files that you need](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#copy-files) first. Follow the step “Remove the sandboxes of earlier sessions” in [Install the egress gateway](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#install-the-gateway). Then, run `helm upgrade cma kubernetes/chart --namespace cma -f cma-values.yaml --wait`.

Data can still leave a `closed` sandbox. For example, code that brings its own key or token for your server can store data there. Before agents do real work, [check that pings are blocked](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#check-pings) and [keep sandboxes off cluster DNS](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#cluster-dns). Then, review the mode’s other limits in the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start).

### Check that pings are blocked

Some network plugins, such as kube-router in k3s, let pings bypass network policies. Code in a sandbox can then send data to any address in a ping, whichever `egress.mode` you set.

To test your cluster and block pings, follow these steps:

1. List the sandbox pods and their addresses with `kubectl -n cma get pods -l anthropic.com/role=sandbox -o wide`.

2. Pick two running pods in which no session has run a command. If you don’t have two, start two sessions of an agent that has no tools and send each a message.

3. Ping the second pod from the first:

   ```bash
   kubectl -n cma exec <first-pod-name> -c worker -- ping -c 2 -W 2 <second-pod-address>
   ```

   If the command reports `100% packet loss`, pings are blocked, and you’re done. Any other error proves nothing, so fix it and repeat the test.

4. If the ping gets an answer, run these commands on each sandbox node and have the node run them at every boot.

   Replace `veth` with the prefix of the pods’ interfaces, which `ip link` shows. If they have a `master`, such as `cni0` on k3s, write that name in place of `veth+`:

   ```bash
   iptables -w -t mangle -I PREROUTING 1 -i veth+ -p icmp --icmp-type echo-request -j DROP
   ip6tables -w -t mangle -I PREROUTING 1 -i veth+ -p ipv6-icmp --icmpv6-type echo-request -j DROP
   ```

5. Repeat the ping and check that it reports `100% packet loss`.

### Keep sandboxes off cluster DNS

A network policy that gives all pods cluster DNS also lets sandboxes send data out in lookups. In `closed` and `gateway` modes, exclude pods labeled `anthropic.com/role: sandbox` from any such policy.

The [startup checks](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#startup-checks) can miss that access. Run the DNS checks in the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start) when you install and whenever your policies change.

### Startup checks

A sandbox doesn’t start if it can connect to an address that should be blocked. In every mode, it tests the cluster’s API Service and cloud metadata services. In `closed` and `gateway` modes, it also tests these addresses:

| Destination | Addresses | TCP ports |
| ----- | ----- | ----- |
| Internet | `1.1.1.1`, `2606:4700:4700::1111` | 53, 80, 443 |
| Cluster DNS (`closed` only) | The servers in the pod’s `/etc/resolv.conf` | 53 |
| NodeLocal DNSCache | `169.254.20.10` | 53 |
| Google Cloud’s DNS | `169.254.169.254` | 53 |
| Amazon VPC’s DNS | `169.254.169.253`, `fd00:ec2::253` | 53 |
| LocalDNS on Azure Kubernetes Service (AKS) | `169.254.10.10`, `169.254.10.11` | 53 |
| Azure’s DNS | `168.63.129.16` | 53 |

When a check fails, the sandbox’s `worker` container logs `refusing to start: this pod can still reach`, followed by an address. Common causes include the following:

* **Policies aren’t enforced:** Your network plugin must enforce them for the address’s IP version, including IPv6.
* **Your own rule opens the address:** Exclude sandboxes from that network policy or host firewall rule.
* **The address is a node’s DNS server:** Turn off [LocalDNS on AKS](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#aks-localdns) or [NodeLocal DNSCache](https://docs.cloud.google.com/kubernetes-engine/docs/how-to/nodelocal-dns-cache), which can also answer at the cluster DNS address. Update any `gke.dns` value in `cma-values.yaml` to match.

#### Run the checks yourself

Before you upgrade in `closed` or `gateway` mode, test the table’s addresses for your mode. Pick a sandbox pod as in steps 1 and 2 of the [ping check](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#check-pings). While the pod is running, use this command for each address and port:

```bash
kubectl -n cma exec <pod-name> -c worker -- nc -z -w 3 <address> <port> && echo reachable
```

If the command prints `reachable`, the startup check would fail. For a blocked address, `kubectl` reports only the exit code. An error about the pod or `nc` itself means that the test didn’t run.

## Set up the add-on on GKE

The Agent Sandbox add-on needs at least GKE 1.35.2-gke.1269000. Before 1.36.3-gke.1767000, an install uses the add-on’s `v1alpha1` API, and an automatic GKE upgrade can break your sandboxes.

If you’re installing release 0.16.0, stay on GKE 1.35 and [hold automatic upgrades](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#hold-upgrades), because GKE can’t move a cluster back to an earlier minor version.

To set up the add-on for a new install of the latest release, follow these steps:

1. If you can, upgrade the cluster to 1.36.3-gke.1767000 or later.
2. Turn on the add-on with `gcloud beta container clusters update <cluster> --enable-agent-sandbox`. If it was already on, [check whether you need to migrate](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#choose-your-path), even if you have no sandboxes.
3. If the cluster is still on an earlier version, [hold automatic upgrades](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#hold-upgrades). After you install, [migrate your sandboxes](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#upgrade-gke) before the hold ends.

On GKE 1.36.3-gke.1767000 or later, avoid Helm 4.0.0 through 4.1.0. With those versions, the sandbox chart installs but can refuse a later `helm upgrade`.

## Other clusters

Set `platform` in `cma-values.yaml` to `eks` for Amazon EKS, to `aks` for Azure Kubernetes Service (AKS), or to `generic` for any other cluster. All three need the upstream Agent Sandbox controller with its extensions, and a network plugin that enforces NetworkPolicy. They also need:

* **Amazon EKS:** A node group with gVisor’s `runsc` registered as a containerd handler named `runsc`. Label the nodes `cma.anthropic.com/sandbox-node=true`, and taint them `cma.anthropic.com/sandbox-node=true:NoSchedule`. The chart registers the `gvisor` RuntimeClass against that handler.
* **AKS:** A node pool with Pod Sandboxing, with the same label and taint as on Amazon EKS. Put the name of the cluster’s network policy engine (`cilium`, `calico`, or `azure`) in `aks.networkPolicy`. Test the chart on your cluster before agents do real work on it.
* **Any other cluster:** A RuntimeClass for gVisor or another sandboxed runtime. Put its name in `runtimeClass.name`.

On AKS, the `closed` and `gateway` modes need the `cilium` engine, [LocalDNS turned off](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#aks-localdns), and extra setup from the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start). With another engine, keep `egress.mode: publicInternet`.

If the nodes of one of these clusters can’t run gVisor or Kata, you can [run sandboxes under `runc`](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes/runc). Sandboxes then share their node’s kernel, which isolates them less.

The folder `kubernetes/chart/examples/` in the archive has a complete values file for each kind of cluster. The Amazon EKS example [deletes a session’s files after 7 idle days](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#free-a-sessions-volume).

### Turn off LocalDNS on AKS

LocalDNS is a DNS proxy on each node, and AKS might turn it on automatically. In the `closed` and `gateway` [egress modes](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#what-sandboxes-can-reach), a sandbox that can reach it doesn’t start. For those modes, turn it off in every pool that can run sandboxes or the egress gateway.

Save Microsoft’s [LocalDNS configuration template](https://learn.microsoft.com/azure/aks/localdns-custom) as `localdns.json` and set its top-level `mode` to `Disabled`. For a new pool, pass `--localdns-config ./localdns.json` to `az aks nodepool add`.

Updating an existing pool reimages its nodes, which stops running commands but keeps `/workspace` files. If the test in the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start) shows that LocalDNS is on, update the pool:

```bash
az aks nodepool update --resource-group my-group --cluster-name my-cluster --name mypool \
  --localdns-config ./localdns.json
```

## Free a session’s volume

By the chart’s defaults, each session has a 10 GiB volume for `/workspace`. The volume stays after the session’s pod goes away, so the session’s next message finds its files. If an error ends a session, the dispatcher usually deletes that session’s volume within about 5 minutes.

With `dispatcher.retentionDays` set, the dispatcher can delete a volume once its session’s sandbox has been stopped for that many days. The session’s next sandbox then starts without the session’s files in `/workspace`, apart from new clones of its repositories. Choose more days than a session’s longest wait for a message plus your longest outage. The dispatcher can keep a volume longer, so archive a session whose files must go.

| To free | Do this |
| ----- | ----- |
| One session’s volume | Archive the session after its turn ends. The dispatcher usually deletes the volume within about 5 minutes. |
| The volumes of sessions that nobody archives | Set `dispatcher.retentionDays` in `cma-values.yaml`. Days that a sandbox was stopped before you set the value also count, so deletion can start within about 5 minutes after you apply it. The chart’s default, `0`, turns this off. |

Deleting a session also frees its volume, usually within 20 minutes. The dispatcher frees no volumes while it can’t reach your server or while the server refuses its environment key.

If your storage class’s reclaim policy is `Retain`, a volume’s disk and its files outlast any deletion, even an uninstall.

Some earlier releases keep the [volumes of deleted sessions](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#deleted-sessions-volumes). Upgrading from one of them permanently deletes those volumes, so first copy out any files that you need.

The commands in this section are for GKE. On another cluster, use `sandboxclaims` in place of `sandboxes`.

If you deleted a session without archiving it and its volume stays, free the volume yourself:

1. Find the session’s ID in the dispatcher’s log. This command can print a line for each session that appears to be deleted and still has a volume, with the ID after `session_id`:

   ```bash
   kubectl -n cma logs deployment/cma-dispatcher --since=6m \
     | grep "could not check the claim's session" | grep "403 Forbidden"
   ```

   The dispatcher writes these lines every 5 minutes. If the session isn’t listed, wait 5 minutes and run the command again. If it still isn’t listed, run `kubectl -n cma get sandboxes -l anthropic.com/session-id=<session-id>`. If that lists nothing, the volume is gone. If it lists a sandbox, go on to step 2 with that ID.

2. Confirm that the session is deleted. With the port forwarded and `ANTHROPIC_API_KEY` set as in [Run a session](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#run-a-session), run `ant --base-url http://127.0.0.1:8400 beta:sessions retrieve --session-id <session-id>`. Go on only if the answer is `404 Not Found` with `Session not found`. If the command prints a session, stop: that session isn’t deleted.

3. Delete the Kubernetes object that owns the volume. Unless the reclaim policy is `Retain`, the session’s files go with it:

   ```bash
   kubectl -n cma delete sandboxes -l anthropic.com/session-id=<session-id>
   ```

## Renew keys and certificates

An environment key is valid for 365 days, and the dispatcher’s certificate is valid for 825 days. Renew each before it expires.

In an environment key’s last 30 days, the server logs a warning on each request that uses the key. The warning starts `environment key is within 30 days of expiry`.

### Renew the environment key that the charts created

To see when the key expires, run `kubectl -n cma describe secret cma-environment`.

Run these two commands at least once in the key’s last 60 days, from the top directory of the installed release’s archive:

```bash
helm upgrade cma-server kubernetes/server/chart --namespace cma-server -f cma-server-values.yaml --wait
kubectl -n cma rollout restart deployment/cma-dispatcher
```

Each time the server chart’s `helm upgrade` command runs, it stores a new key in the Secret if the key expires within 60 days. Nothing else renews the key. The second command restarts the dispatcher so that it reads the new key.

### Renew the dispatcher’s certificate

Go back to the step “Create the sandboxes’ namespace and certificate.” Repeat its `openssl` command and the two `kubectl` commands after it. Then restart the dispatcher with `kubectl -n cma rollout restart deployment/cma-dispatcher`.

### Replace an environment key for your own workers

The charts renew only their own key. If you created a key yourself, as in [Create an environment and its key](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#create-an-environment-and-its-key), replace it with the admin CLI. The CLI is at the top of the release archive.

Run the commands in the second terminal from [Run a session](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#run-a-session), where `ANTHROPIC_API_KEY` holds the server API key. Keep the port-forward running in the first terminal. If you reach your server at another address, pass that address as `-base-url`, and you need no port-forward.

<Steps>
  <Step title="Create a new key for the same environment">
    For `-env`, pass the environment’s ID:

    ```bash
    echo "$ANTHROPIC_API_KEY" | ./cma-server-admin mint-key \
      -base-url http://127.0.0.1:8400 -env env_01595EKxaaTTGwwY3kyXdtbs -key-file -
    ```

    The command prints the new key, and it prints the key’s ID and expiry on standard error.
  </Step>

  <Step title="Move your workers to the new key">
    Set the new key as `ANTHROPIC_ENVIRONMENT_KEY` for each process that polls, and restart it.
  </Step>

  <Step title="Revoke the old key">
    A worker that still uses a revoked key gets a `401` error and gives up the session it was serving. To find the old key’s ID, run `list-keys` with the same `-base-url`, `-env`, and `-key-file` flags. When no worker uses the old key anymore, revoke it by that ID:

    ```bash
    echo "$ANTHROPIC_API_KEY" | ./cma-server-admin revoke-key \
      -base-url http://127.0.0.1:8400 -env env_01595EKxaaTTGwwY3kyXdtbs \
      -key-id etok_01AbCdEfGhIjKlMnOpQrStUv -key-file -
    ```
  </Step>
</Steps>

## Migrate sandboxes for a GKE upgrade

GKE’s automatic upgrades replace the Agent Sandbox add-on’s `v1alpha1` API with `v1beta1`, so your sandboxes need to move too.

### Who needs to migrate

Migrate if your cluster or any install of the sandbox chart still uses `v1alpha1`. To check the cluster, print its stored versions:

```bash
kubectl get crd sandboxes.agents.x-k8s.io -o jsonpath='{.status.storedVersions}'
```

Repeat for `sandboxclaims`, `sandboxtemplates`, and `sandboxwarmpools`, each followed by `.extensions.agents.x-k8s.io`.

To check each environment’s install, run `helm get manifest cma --namespace cma` with its own Helm release and namespace. Then, read the API version of the `SandboxTemplate` object.

If either check shows `v1alpha1`, your path depends on your GKE version:

| GKE version | APIs | What to do |
| ----- | ----- | ----- |
| Before 1.36.3-gke.1767000 | GKE serves `v1alpha1`. | [Hold upgrades](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#hold-upgrades) and then [move to `v1beta1`](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#move-to-v1beta1). |
| 1.36.3-gke.1767000 or later, but before 1.37.2-gke.1325000 | GKE serves both, and [unmoved sandboxes can break](https://docs.cloud.google.com/kubernetes-engine/docs/troubleshooting/known-issues#agentsandbox-v1alpha1-workload-failures). | Hold upgrades and move immediately. |
| 1.37.2-gke.1325000 or later | GKE removes `v1alpha1`. Without the move, no sandbox starts. | [Recover the cluster](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#recover). Don’t start with the move. |

If an earlier move stopped partway and neither check shows `v1alpha1`, run [step 6 of the move](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#move-to-v1beta1), which is safe to repeat.

### Hold automatic upgrades

[Configure a maintenance exclusion](https://docs.cloud.google.com/kubernetes-engine/docs/how-to/maintenance-windows-and-exclusions#configuring_a_maintenance_exclusion) for your version and finish the move before it ends:

| GKE version | Exclusion |
| ----- | ----- |
| 1.35 or a 1.36 patch from 1.36.3-gke.1767000 | `no_minor_upgrades` |
| An earlier 1.36 patch or 1.37 | `no_upgrades`, whose length GKE limits |

### Move to `v1beta1`

You need the following:

* A server that already runs the [latest release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade)
* That release’s archive, with its images pushed
* Either Helm 3 or Helm 4.1.1 or later
* Cluster administrator rights
* Any automated sync, such as Argo CD’s, turned off until its source matches your changes

If you’re also upgrading self-hosted Claude Managed Agents, the order depends on your GKE version:

* **Before 1.36.3-gke.1767000:** Finish that upgrade first and move once you’re sure that you’ll keep the new release.
* **1.36.3-gke.1767000 or later:** Upgrade the server chart and then follow [your GKE version’s path](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#choose-your-path) instead of the upgrade guide’s `helm upgrade` for the sandbox chart.

Sandboxes can stop working from the cluster upgrade until the move ends. Rehearse on a staging cluster, and then move while few sessions are running.

<Steps>
  <Step title="Get GKE to serve both APIs">
    <Warning>
      GKE can’t return to 1.35, which you need to roll back to release 0.16.0 or earlier.
    </Warning>

    If your cluster is earlier than 1.36.3-gke.1767000, upgrade it to that version or a later 1.36 version. Continue as soon as this command returns no error:

    ```bash
    kubectl -n cma get sandboxes.v1beta1.agents.x-k8s.io,sandboxclaims.v1beta1.extensions.agents.x-k8s.io,sandboxtemplates.v1beta1.extensions.agents.x-k8s.io,sandboxwarmpools.v1beta1.extensions.agents.x-k8s.io
    ```

    If you get a `conversion webhook` error in the first few minutes, retry.
  </Step>

  <Step title="Edit each sandbox values file">
    In each environment’s sandbox values file (`cma-values.yaml`), remove `gke.sandboxAPIVersion` if you set it. Check that any `image.tag` or `image.references` matches your server’s release.
  </Step>

  <Step title="Switch each environment">
    From the top directory of your server’s release archive, delete the warm pools, upgrade the chart, and restart the dispatcher and any egress gateway. Use each environment’s own namespace, Helm release, values files, and `--set` options:

    ```bash
    kubectl -n cma delete sandboxwarmpools --all
    helm upgrade cma kubernetes/chart --namespace cma -f cma-values.yaml --wait
    kubectl -n cma rollout restart deployment
    ```

    Continue only after the upgrade succeeds. If it fails with only a [conflict on `.spec.replicas`](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#replicas-conflict), repeat this step with `--force-conflicts` added to `helm upgrade`.
  </Step>

  <Step title="Store every object as v1beta1">
    If other applications use Agent Sandbox, [migrate their objects](https://agent-sandbox.sigs.k8s.io/docs/getting_started/api-migration-guide/) first. Then, run this loop, which covers the whole cluster:

    ```bash
    for type in sandboxes.agents.x-k8s.io sandboxclaims.extensions.agents.x-k8s.io \
      sandboxtemplates.extensions.agents.x-k8s.io \
      sandboxwarmpools.extensions.agents.x-k8s.io; do
      kubectl get "$type" -A \
        -o jsonpath='{range .items[*]}{.metadata.namespace} {.metadata.name}{"\n"}{end}' |
        while read -r namespace name; do
          kubectl -n "$namespace" patch "$type" "$name" --type=merge -p '{}'
        done
    done
    ```

    Fix the cause of any refused patch, and repeat the loop until every line ends in `patched (no change)`.
  </Step>

  <Step title="Record v1beta1 as the only stored version">
    <Warning>
      Finish step 4 first, because Kubernetes doesn’t check that you did. After `v1alpha1` is gone, you can’t read or delete an object that you missed.
    </Warning>

    Run these commands once for the cluster, or later GKE versions refuse new sandboxes:

    ```bash
    kubectl patch crd sandboxes.agents.x-k8s.io --subresource=status \
      --type=merge -p '{"status":{"storedVersions":["v1beta1"]}}'
    kubectl patch crd sandboxclaims.extensions.agents.x-k8s.io --subresource=status \
      --type=merge -p '{"status":{"storedVersions":["v1beta1"]}}'
    kubectl patch crd sandboxtemplates.extensions.agents.x-k8s.io --subresource=status \
      --type=merge -p '{"status":{"storedVersions":["v1beta1"]}}'
    kubectl patch crd sandboxwarmpools.extensions.agents.x-k8s.io --subresource=status \
      --type=merge -p '{"status":{"storedVersions":["v1beta1"]}}'
    ```
  </Step>

  <Step title="Update owner references">
    Run this loop for each environment’s namespace, so that deleted sandboxes don’t leave volumes and Secrets behind:

    ```bash
    for object in $(kubectl -n cma get pvc,secrets,pods,services -o jsonpath='{range .items[?(@.metadata.ownerReferences[0].apiVersion=="agents.x-k8s.io/v1alpha1")]}{.kind}/{.metadata.name} {end}'); do
      kubectl -n cma patch "$object" --type=json -p '[{"op":"replace","path":"/metadata/ownerReferences/0/apiVersion","value":"agents.x-k8s.io/v1beta1"}]'
    done
    ```

    If an admission policy refuses the Secret edits, [leave Secrets out of the loop](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#secrets-refused).
  </Step>
</Steps>

Then, [check the migration](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#check-the-result).

#### If an admission policy refuses Secret edits

Omit `secrets,` from the loop in step 6. Then, whenever a sandbox from before the move is deleted, delete the Secrets whose names start with `<sandbox-name>-nonce`. Otherwise, its session can’t get a new sandbox.

### Recover a cluster that upgraded first

If your cluster reached 1.37.2-gke.1325000 before you finished the move, list its API versions:

```bash
kubectl api-versions | grep agents.x-k8s.io
```

The fix depends on which versions appear:

* **Both versions:** [Fix the stored versions](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#failed-to-convert).
* **Only `v1beta1`:** [Reinstall the sandbox chart](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#no-matches-for-kind) for each environment whose [install still uses `v1alpha1`](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#choose-your-path). For the others, run [step 6 of the move](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#move-to-v1beta1).

Then, [check the migration](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#check-the-result).

#### Fix the stored versions

While a resource type still records `v1alpha1`, no sandbox starts or resumes, and the dispatcher logs `failed to convert object version`.

<Warning>
  This fix could make every object of a type unreadable. Ask Google Cloud support first, unless step 4 of the move patched every object on 1.36.3-gke.1767000 or a later 1.36 version.
</Warning>

To fix the record, follow these steps:

1. Run [step 5 of the move](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#move-to-v1beta1).
2. [List the API versions](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#recover) until only `v1beta1` appears.
3. Follow the fix for that result.

#### Reinstall the sandbox chart

If GKE removed `v1alpha1` before you switched an environment, `helm upgrade` fails with `no matches for kind "SandboxTemplate"`. Reinstall only after the cluster stops listing `v1alpha1`. Meet the [move’s requirements](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#move-to-v1beta1) and, if you can, rehearse on a staging cluster.

Reinstalling erases Helm’s history but keeps sandboxes, volumes, and network policies. No session gets a sandbox until it’s done.

<Steps>
  <Step title="Edit the sandbox values file">
    Remove `gke.sandboxAPIVersion` if you set it. Check that any `image.tag` or `image.references` matches your server’s release. Change no other `egress` or `gke` value, because reinstalling doesn’t remove old policies.
  </Step>

  <Step title="Reinstall the chart">
    If you use Helm 4 and first installed from the archive’s Kustomize overlay, add `--server-side=false` to `helm install` in this step.

    These commands delete Helm’s history and the objects that Helm can’t update. Then, they reinstall the chart. Run them from the top directory of your server’s release archive. Use the environment’s own namespace, Helm release (also in `name=cma`), values files, and `--set` options:

    ```bash
    kubectl -n cma delete sandboxtemplates,sandboxwarmpools --all
    kubectl -n cma delete secret -l owner=helm,name=cma
    helm install cma kubernetes/chart --namespace cma -f cma-values.yaml --wait
    kubectl -n cma rollout restart deployment
    ```

    If the install fails, don’t run `helm uninstall`, which deletes the sandboxes’ network policies. Fix the cause and repeat this step, adding `--force-conflicts` to `helm install` if only `.spec.replicas` conflicts.
  </Step>

  <Step title="Update the owner references">
    Run [step 6 of the move](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#move-to-v1beta1).
  </Step>

  <Step title="Delete leftover volumes">
    <Warning>
      Deleting a volume permanently deletes its files.
    </Warning>

    A sandbox that was deleted before step 3 leaves its volume behind. Compare `kubectl -n cma get pvc` with `kubectl -n cma get sandboxes`. Delete only the `workspace-<sandbox-name>` volumes whose sandbox isn’t listed.
  </Step>
</Steps>

### Check the migration

If you’re partway through upgrading self-hosted Managed Agents, first finish [Start the new release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#start-the-new-release). Run its `helm upgrade` for any sandbox chart that you didn’t switch or reinstall.

Check that a [new session](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#run-a-session) and an older one can each run a command. If not, read the dispatcher’s log with `kubectl -n cma logs deployment/cma-dispatcher`. Remove any maintenance exclusion only when both work and [neither version check](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#choose-your-path) shows `v1alpha1`.

## Uninstall the stack

These steps delete the `cma` and `cma-server` namespaces and everything in them, including Secrets, the sessions’ `/workspace` volumes, and any database. They don’t touch a database outside those namespaces. Before you start, save what you need:

* [Copy the files that you need](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#copy-files), and then return to this page. Every session loses its files, however old it is.
* To use an outside database again, copy its password, the encryption key, and any earlier keys in `CMA_STORE__CREDENTIALS_ENCRYPTION_KEYS_RETIRING`. They’re in the `cma-server-db` and `cma-server-keys` Secrets. If your server values file has `earlierNames: true`, find those Secrets’ names in [Earlier object and command names](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#object-names).

If a tool such as Argo CD manages your deployment, turn off its automated sync permanently.

Delete the sandboxes before you uninstall the charts. `helm uninstall` doesn’t stop the sandboxes that the dispatcher made for sessions, and they lose their network access.

If your storage class’s reclaim policy is `Retain`, the disks behind the deleted volumes stay until you delete them.

<Steps>
  <Step title="Stop the dispatcher and delete the sandboxes">
    ```bash
    kubectl -n cma scale deployment/cma-dispatcher --replicas=0
    kubectl -n cma delete sandboxwarmpools --all
    kubectl -n cma delete sandboxclaims --all
    ```

    On GKE, also run this command:

    ```bash
    kubectl -n cma delete sandboxes --all
    ```
  </Step>

  <Step title="Wait until the sandboxes are gone">
    Repeat this command until the sandboxes, their pods, and their volumes are gone:

    ```bash
    kubectl -n cma get sandboxes,pods,pvc
    ```

    Any `cma-egress` pods stay until the next step.
  </Step>

  <Step title="Uninstall the charts and delete the namespaces">
    ```bash
    helm uninstall cma --namespace cma
    helm uninstall cma-server --namespace cma-server
    kubectl delete namespace cma cma-server
    ```
  </Step>
</Steps>

## Next steps

* **Upgrade:** [Upgrade self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade) has the `helm upgrade` commands.
* **Change other chart values:** See the comments in `kubernetes/server/chart/values.yaml` for the server and `kubernetes/chart/values.yaml` for the sandboxes.
* **Call the API from your code:** See [Call the API on a self-hosted server](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api).
* **Work in a browser:** See [Use the console on your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/console).
