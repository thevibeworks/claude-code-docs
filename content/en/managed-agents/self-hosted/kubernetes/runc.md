---
title: Run sandboxes under runc
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes/runc
description: Set up sandboxes as ordinary containers on Kubernetes nodes that can't run gVisor or Kata.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

On Kubernetes, self-hosted Claude Managed Agents uses a sandboxed runtime, gVisor or Kata, to separate agents’ commands from the node’s kernel. Anthropic recommends that you use one. If your nodes can run neither, you can run sandboxes under `runc`, the standard container runtime.

## Before you begin

<Warning>
  Under `runc`, agents’ commands share the node’s kernel. A flaw in that kernel can give an agent control of the node and every pod on it.
</Warning>

To run sandboxes under `runc`, you need the following:

* **A cluster outside Google Kubernetes Engine (GKE):** Apart from the sandboxed runtime, it must meet the [requirements for other clusters](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#other-clusters).
* **Nodes for sandboxes alone:** Run no other workloads on them.
* **Your sandbox values file:** Its `platform` must be `eks`, `aks`, or `generic`. For a first install, follow [Install the stack](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#install-the-stack) until you save `cma-values.yaml`. Stop before the last `helm install`.

## Set up `runc`

A Kubernetes RuntimeClass selects both the runtime and the nodes for sandbox pods. To create one for `runc` and use it, follow these steps:

<Steps>
  <Step title="Reserve the sandbox nodes">
    Give each sandbox node the label `cma.anthropic.com/sandbox-node=true` and the taint `cma.anthropic.com/sandbox-node=true:NoSchedule`, which keeps other pods off it.
  </Step>

  <Step title="Create the RuntimeClass">
    Save this definition as `runc.yaml` and run `kubectl apply -f runc.yaml`. Keep the `scheduling` block, because without it sandboxes can run beside your other workloads.

    ```yaml
    apiVersion: node.k8s.io/v1
    kind: RuntimeClass
    metadata:
      name: runc
    handler: runc
    scheduling:
      nodeSelector:
        cma.anthropic.com/sandbox-node: "true"
      tolerations:
        - key: cma.anthropic.com/sandbox-node
          operator: Equal
          value: "true"
          effect: NoSchedule
    ```
  </Step>

  <Step title="Name the class in the sandbox values file">
    Add these values to `cma-values.yaml`. On Amazon EKS, `create: false` stops the chart from creating a class of its own.

    ```yaml
    runtimeClass:
      name: runc
      create: false
    ```
  </Step>

  <Step title="Install or update the sandbox chart">
    On an existing Amazon EKS install, this step removes the `gvisor` class, so wait until you’re finished with the sessions that use it. Run this command from the top directory of the archive for your server’s release. For a first install, replace `upgrade` with `install`.

    ```bash
    helm upgrade cma kubernetes/chart --namespace cma -f cma-values.yaml --wait
    ```
  </Step>
</Steps>

## Check the result

[Run a session](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#run-a-session) so that a sandbox starts. Then, list the RuntimeClass and the sandbox pods:

```bash
kubectl get runtimeclass runc
kubectl -n cma get pods -l anthropic.com/role=sandbox \
  -o custom-columns=NAME:.metadata.name,RUNTIME:.spec.runtimeClassName,NODE:.spec.nodeName
```

The first command shows `runc` as the handler. The second shows the session’s pod with `runc` under `RUNTIME` and one of your sandbox nodes under `NODE`.

## Archive sessions after you move off `runc`

After you move to gVisor or Kata, earlier sessions still run under `runc`. To end them, copy out any files that you need and archive the sessions, which [deletes their `/workspace` volumes](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#free-a-sessions-volume).

## Next steps

<CardGroup cols={2}>
  <Card title="Deploy on Kubernetes" icon="cube" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#put-tls-in-front-of-the-server">
    Put TLS in front of the server and limit what sandboxes can reach.
  </Card>
</CardGroup>
