---
title: Stop a sandbox on your server
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox
description: Learn how to stop a sandbox by hand on a self-hosted Claude Managed Agents server when a pause doesn't stop it.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

Compromised code can freeze its worker and keep running with the sandbox’s network access. Stop a sandbox yourself if you suspect that it’s compromised or if its session is still `pausing` after a minute.

## Before you begin

You need an administrator’s credential and a terminal, set up as for [pausing an agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#before-you-begin).

## Stop a sandbox

First, [pause the session’s own agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#pause-the-agent), which can be a coordinator. Otherwise, a new sandbox can repeat the tool call. If the session has ended, stopping its sandbox can delete its files, so decide whether to [copy the session’s files](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#files-in-workspace) first. Its code runs while you copy. These steps lose memory edits that the worker hasn’t uploaded.

<Steps>
  <Step title="Stop the sandbox">
    Stop the sandbox with your session’s ID in the command. If nothing matches, check the ID and the Docker host or namespace. On Kubernetes, also [stop a `Terminating` pod](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox#stop-a-terminating-pod) of the session.

    <Tabs>
      <Tab title="Docker Compose">
        ```bash
        docker kill $(docker ps -q \
          --filter label=cma-server.session=sesn_local_011CZkZAtmR3yMPDzynEDxu7)
        ```
      </Tab>

      <Tab title="GKE">
        Delete only the pod, because the `/workspace` volume goes with the `sandbox` object. The second command finds the pod’s name where it differs from the sandbox’s:

        ```bash
        SANDBOX=$(kubectl -n cma get sandboxes \
          -l anthropic.com/session-id=sesn_local_011CZkZAtmR3yMPDzynEDxu7 \
          -o jsonpath='{.items[*].metadata.name}')
        POD=$(kubectl -n cma get sandbox "${SANDBOX:?}" \
          -o jsonpath='{.metadata.annotations.agents\.x-k8s\.io/pod-name}')
        kubectl -n cma delete pod "${POD:-${SANDBOX:?}}" --grace-period=1
        ```
      </Tab>

      <Tab title="Other Kubernetes">
        Delete only the pod, because the `/workspace` volume goes with the `sandboxclaim` and `sandbox` objects. The second command finds the pod’s name where it differs from the sandbox’s:

        ```bash
        SANDBOX=$(kubectl -n cma get sandboxclaims \
          -l anthropic.com/session-id=sesn_local_011CZkZAtmR3yMPDzynEDxu7 \
          -o jsonpath='{.items[*].status.sandbox.name}')
        POD=$(kubectl -n cma get sandbox "${SANDBOX:?}" \
          -o jsonpath='{.metadata.annotations.agents\.x-k8s\.io/pod-name}')
        kubectl -n cma delete pod "${POD:-${SANDBOX:?}}" --grace-period=1
        ```
      </Tab>

      <Tab title="Your workers">
        Stop the container or VM that runs the session’s tools.
      </Tab>
    </Tabs>

    On Kubernetes, a replacement pod can start. `kubectl` prints `deleted` before the pod has stopped, so the old pod can run until the command returns. Don’t add `--force`, which hides the pod and doesn’t stop it. If the command hangs after it prints `deleted`, press Ctrl+C, which leaves the delete in effect. Then, start at step 3 of [Stop a `Terminating` pod](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox#stop-a-terminating-pod), with `${POD:-$SANDBOX}` as the pod’s name.
  </Step>

  <Step title="Force-stop the work item">
    As an administrator, force-stop the session’s work item, its entry in the environment’s queue. This ends the worker’s token for the session. A deleted session gets a `404` error. Use the IDs of the session and its environment, and check that the work item is `stopped`:

    <CodeGroup>
      <CodeGroupItem>
        With a token, change the header as [Pause the agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#pause-the-agent) says:

        ```bash cURL
        curl "$ANTHROPIC_BASE_URL/v1/environments/env_local_01595EKxaaTTGwwY3kyXdtbs/work/sesn_local_011CZkZAtmR3yMPDzynEDxu7/stop" \
          -sS \
          --fail-with-body \
          -H "x-api-key: $ANTHROPIC_API_KEY" \
          -H "anthropic-version: 2026-10-21" \
          -H "anthropic-beta: managed-agents-2026-04-01" \
          -H "content-type: application/json" \
          -d '{"force": true}'
        ```
      </CodeGroupItem>

      ```bash CLI
      ant beta:environments:work stop \
        --environment-id env_local_01595EKxaaTTGwwY3kyXdtbs \
        --work-id sesn_local_011CZkZAtmR3yMPDzynEDxu7 \
        --force
      ```

      ```python Python
      client = Anthropic()

      work = client.beta.environments.work.stop(
          "sesn_local_011CZkZAtmR3yMPDzynEDxu7",
          environment_id="env_local_01595EKxaaTTGwwY3kyXdtbs",
          force=True,
      )
      print(work.state)
      ```

      ```typescript TypeScript
      const client = new Anthropic();

      const work = await client.beta.environments.work.stop("sesn_local_011CZkZAtmR3yMPDzynEDxu7", {
        environment_id: "env_local_01595EKxaaTTGwwY3kyXdtbs",
        force: true
      });
      console.log(work.state);
      ```

      ```csharp C#
      AnthropicClient client = new();

      var work = await client.Beta.Environments.Work.Stop(
          "sesn_local_011CZkZAtmR3yMPDzynEDxu7",
          new() { EnvironmentID = "env_local_01595EKxaaTTGwwY3kyXdtbs", Force = true }
      );
      Console.WriteLine(work.State);
      ```

      ```go Go
      client := anthropic.NewClient()

      work, err := client.Beta.Environments.Work.Stop(
      	context.Background(),
      	"sesn_local_011CZkZAtmR3yMPDzynEDxu7",
      	anthropic.BetaEnvironmentWorkStopParams{
      		EnvironmentID: "env_local_01595EKxaaTTGwwY3kyXdtbs",
      		BetaSelfHostedWorkStopRequest: anthropic.BetaSelfHostedWorkStopRequestParam{
      			Force: anthropic.Bool(true),
      		},
      	},
      )
      if err != nil {
      	panic(err)
      }
      fmt.Println(work.State)
      ```

      ```java Java
      import com.anthropic.models.beta.environments.work.BetaSelfHostedWorkStopRequest;
      import com.anthropic.models.beta.environments.work.WorkStopParams;

      void main() {
          AnthropicClient client = AnthropicOkHttpClient.fromEnv();

          var work = client.beta().environments().work().stop(
              WorkStopParams.builder()
                  .environmentId("env_local_01595EKxaaTTGwwY3kyXdtbs")
                  .workId("sesn_local_011CZkZAtmR3yMPDzynEDxu7")
                  .betaSelfHostedWorkStopRequest(
                      BetaSelfHostedWorkStopRequest.builder().force(true).build()
                  )
                  .build()
          );
          IO.println(work.state());
      }
      ```

      ```php PHP
      $client = new Client();

      $work = $client->beta->environments->work->stop(
          'sesn_local_011CZkZAtmR3yMPDzynEDxu7',
          environmentID: 'env_local_01595EKxaaTTGwwY3kyXdtbs',
          force: true,
      );
      echo $work->state . "\n";
      ```

      ```ruby Ruby
      client = Anthropic::Client.new

      work = client.beta.environments.work.stop(
        "sesn_local_011CZkZAtmR3yMPDzynEDxu7",
        environment_id: "env_local_01595EKxaaTTGwwY3kyXdtbs",
        force: true
      )
      puts work.state
      ```

      ```rust Rust
      let client = Client::from_env()?;

      let params = WorkStopParams::builder()
          .environment_id("env_local_01595EKxaaTTGwwY3kyXdtbs")
          .work_id("sesn_local_011CZkZAtmR3yMPDzynEDxu7")
          .force(true)
          .build();
      let work = client.beta().environments().work().stop(params).await?;
      println!("{}", work.state);
      ```
    </CodeGroup>
  </Step>

  <Step title="Revoke and replace credentials">
    Revoke and replace each credential that the sandbox could read, such as the environment key of a worker that polls for work. Code that has the server API key can unpause agents. A restart erases a server that has no database. However, event streams that a leaked key or worker token opened can stay open until you restart the servers. A stream that a single sign-on token opened ends a minute after the token expires.
  </Step>
</Steps>

## Stop a `Terminating` pod

Minutes after a session ends, the dispatcher, which starts sandboxes on Kubernetes, deletes the session’s sandbox, so step 1 of [Stop a sandbox](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox#stop-a-sandbox) finds nothing. While the pod shows `Terminating`, its code can keep running for up to 6 minutes on a `Ready` node. Another delete doesn’t always end it sooner, and `--force` only hides it.

`/workspace` can go with the pod, so decide whether to [copy the session’s files](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#files-in-workspace) first.

<Steps>
  <Step title="List the pods">
    List the sandbox pods and their nodes:

    ```bash
    kubectl -n cma get pods -l anthropic.com/role=sandbox -o wide
    ```
  </Step>

  <Step title="Find the session of each pod">
    Print the session ID of each `Terminating` pod, with the pod’s name in the command. If nothing prints, add `--previous` after `fetch`. Treat a pod that still shows no ID as your session’s:

    ```bash
    kubectl -n cma logs cma-sandbox-x7k2p -c fetch \
      | grep "assigned session"
    ```
  </Step>

  <Step title="End the processes">
    End the processes in each pod of your session. In another session’s pod, this command ends that session’s work:

    ```bash
    kubectl -n cma exec cma-sandbox-x7k2p -c worker -- \
      /bin/sh -c 'kill -KILL -1'
    ```
  </Step>

  <Step title="Check the pod">
    Repeat step 1 to check that the pod no longer shows `Terminating`. A new pod can have the same name.
  </Step>

  <Step title="Force-stop the work item">
    Force-stop the work item, as in step 2 of [Stop a sandbox](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox#stop-a-sandbox).
  </Step>

  <Step title="Decide whether to power off the node">
    If the pod still shows `Terminating`, its code can still run, with no time limit if its node isn’t `Ready`. Powering off the node’s machine stops it, but also ends the node’s other pods. Their commands can run again, and all the node’s sessions wait until it’s repaired or deleted. If you can’t wait, power off the machine, and delete the node only after that.
  </Step>

  <Step title="Revoke and replace credentials">
    Revoke and replace credentials, as in step 3 of [Stop a sandbox](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox#stop-a-sandbox).
  </Step>
</Steps>

After step 7, skip steps 2 and 3 of [Stop a sandbox](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox#stop-a-sandbox).
