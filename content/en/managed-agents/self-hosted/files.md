---
title: Files API for self-hosted Claude Managed Agents
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/files
description: Give your server a file store so that clients can give files to an agent and download the files that it writes.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

The Files API lets your clients upload an image or a document once and show it to an agent in any message by its ID. On a self-hosted Claude Managed Agents server, the Files API is in preview, and it’s off until you provide a file store. That’s a bucket or, for servers on one host, a directory.

## When to use the Files API

Use the Files API when you:

* Have images or documents that you want an agent to read
* Want an agent to work on files in its sandbox and return the results
* Want to reuse a file across messages or sessions without uploading it again

## What works on your server

Clients can upload files, list them, read their metadata, and delete them, but they can’t download an upload. When a message uses a file in an `image` or `document` block, your server includes the file in the session’s model requests.

Your server can also copy files in and out of sandboxes:

* **Files in:** A file that you attach as a session resource appears under `/mnt/session/uploads`, where it’s read-only.
* **Files out:** Clients can [download the files](https://platform.claude.com/docs/en/managed-agents/self-hosted/files#download-outputs) that an agent writes under `/mnt/session/outputs`. Your server tells the agent about that directory.

On Docker Compose, copying starts when you turn on the Files API. On Kubernetes, you also [turn on copying](https://platform.claude.com/docs/en/managed-agents/self-hosted/files#copy-on-kubernetes). Workers that you start yourself need another way to [move data in and out](https://platform.claude.com/docs/en/managed-agents/self-hosted/sandbox-files#move-data).

## Turn on the Files API

The file store holds each file’s contents. A database backup doesn’t include them, and your server doesn’t encrypt them. Back up and encrypt the store yourself.

Give only this deployment access to the store. A server that runs on a copy of your database, such as for staging, can delete your files.

<Tabs>
  <Tab title="Kubernetes">
    To store files in a bucket, follow these steps:

    1. Create a private bucket that holds nothing else. Don’t give it rules that delete, archive, or lock objects. On AWS, create it in the same account as your server’s identity.

    2. Give your server’s [workload identity](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider#give-the-server-a-cloud-credential) the following access to the bucket:

       * **Amazon S3:** Permission to get, put, delete, and list objects, and to abort multipart uploads
       * **Google Cloud Storage:** The Storage Object User role
       * **Azure Blob Storage:** The Storage Blob Data Contributor role

    3. In the `server` block of your server values file, name the store and add 1 GiB of memory. This example uses Azure Blob Storage and starts from the chart’s default memory:

       ```yaml
       server:
         resources:
           requests: {memory: 2560Mi}
           limits: {memory: 7Gi}
         config:
           files:
             store:
               backend: azure
               azure: {account: acmecmafiles, container: files}
       ```

       For another cloud, replace the value of `store`:

       * **Amazon S3:** `{backend: s3, s3: {bucket: <bucket>, region: <region>}}`
       * **Google Cloud Storage:** `{backend: gcs, gcs: {bucket: <bucket>}}`

    4. [Apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file).

    5. Print the result of the store test that each server runs when it starts:

       ```bash
       kubectl -n cma-server logs -l anthropic.com/role=server --tail=-1 | grep 'file store'
       ```
  </Tab>

  <Tab title="Docker Compose">
    Set up the terminal where you run Compose commands:

    * Run `unset ANTHROPIC_BASE_URL ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN`. Otherwise, Compose passes their values to your server, which uses them for model calls.
    * If your stack uses extra Compose files, list every file in `COMPOSE_FILE`, including `docker-compose.yml` and any `docker-compose.override.yml`. For example, run `export COMPOSE_FILE=docker-compose.yml:docker-compose.egress.yml`.
    * If your stack has a custom project name, export it as `COMPOSE_PROJECT_NAME`.

    To store files in the stack’s `files` volume, follow these steps:

    1. Check that the host has 1 GiB of memory to spare.

    2. Add this setting to `compose.config.yaml`:

       ```yaml
       files:
         store: {backend: directory, directory: {path: /srv/files}}
       ```

    3. Stop your clients. From a separate terminal, check that no session is `running`. Then, wait 1 minute longer than `CMA_SANDBOX_MAX_IDLE` so that idle sandboxes save their memory store files. If you haven’t set that variable, wait 2 minutes.

    4. In your Compose terminal, restart the server and the sandbox service:

       ```bash
       docker compose stop sandbox
       docker compose up -d --force-recreate cma-server sandbox
       ```

    5. Print the result of the store test that your server runs when it starts:

       ```bash
       docker compose logs cma-server | grep 'file store'
       ```

    6. Check that `docker compose logs sandbox` shows `sessions get their files under /mnt/session`.

    After both checks pass, start your clients again. Repeat steps 3–6 whenever you change `files.store`. Running `docker compose down -v` deletes the `files` volume and every file in it.
  </Tab>
</Tabs>

If the store is ready, the log says `the file store works: the server wrote, read and deleted an object`. If it says `the file store failed its check`, that line’s `error` field gives the cause. If neither line appears, [read the logs](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#read-the-logs) to check that your server started.

## Turn on copying on Kubernetes

If your sandboxes run on Kubernetes, each sandbox pod needs an extra container to copy files in and out. The container adds 0.5 CPU and 128 MiB of memory to the pod’s limits.

<Warning>
  Before you turn on copying, build every sandbox image, including your own, with the scripts and `ant` version in your release’s archive. With an earlier image, new sandbox pods can’t run any session.
</Warning>

To add the container, follow these steps in the top directory of the archive for the release that you’re running:

<Steps>
  <Step title="Set the build variables">
    Set `$REGISTRY`, `$TAG`, and `$PLATFORM` as you did to [build the other images](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#build-and-push-the-images).
  </Step>

  <Step title="Build the image">
    Build and push the container’s image:

    ```bash
    docker buildx build --platform "$PLATFORM" -f kubernetes/filesync/Dockerfile -t "$REGISTRY/cma-filesync:$TAG" --push .
    ```
  </Step>

  <Step title="Turn on copying in the values file">
    In each environment’s sandbox values file, set `sandbox.files.enabled` to `true`. Set `sandbox.workspace.size` high enough to hold a session’s attached files, outputs, and working directory.
  </Step>

  <Step title="Upgrade the sandbox chart">
    For each environment, run this command with its Helm release name, namespace, values files, and any `--set` options:

    ```bash
    helm upgrade cma kubernetes/chart --namespace cma -f cma-values.yaml --wait
    ```
  </Step>
</Steps>

Sessions that already have a sandbox don’t get copying, so start a new session to use it. At each upgrade, build the image again from the new archive, because sandbox pods can’t start without it.

## Upload a file

Clients [upload files](https://platform.claude.com/docs/en/managed-agents/files#uploading-files) as they do on the hosted service and add the `self-hosted-files-2026-12-09` beta. Your server returns a `400` error if a request uploads, lists, reads, downloads, or uses a file without that beta.

Send the beta only to your server, because the hosted service refuses it. How you send it depends on the client:

* **cURL:** Add it to the `anthropic-beta` header.
* **The SDK:** Pass it with each call instead of setting it once on the client. Session calls add the Managed Agents beta for you.
* **The `ant` CLI:** Pass it with `--beta`. On session commands, also pass `--beta managed-agents-2026-04-01`.

## Download an agent’s files

<Note>
  File events such as `session.files_synced` are in preview and subject to change. They require the `self-hosted-files-2026-12-09` beta in the `anthropic-beta` header.
</Note>

A session can go idle before your server has stored its outputs, and deleting a session deletes them. To download them all, [point your client at your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#point-your-client-at-your-server) and follow these steps after the agent’s turn ends:

<Steps>
  <Step title="Wait for the outputs to sync">
    Your server sends a `session.files_synced` event when it finishes copying a turn’s outputs. Repeat this request until it returns that event instead of the last tool result. Set a time limit, such as 5 minutes, because the event doesn’t arrive if the turn changed no outputs.

    <CodeGroup>
      ```bash cURL
      # Repeat until the event's type is session.files_synced, for up to 5 minutes
      curl -sS --fail-with-body -G "$ANTHROPIC_BASE_URL/v1/sessions/sesn_local_011CZkZAtmR3yMPDzynEDxu7/events" \
        -H "x-api-key: $ANTHROPIC_API_KEY" \
        -H "anthropic-version: 2026-10-21" \
        -H "anthropic-beta: managed-agents-2026-04-01,self-hosted-files-2026-12-09" \
        -d "types[]=user.tool_result" \
        -d "types[]=session.files_synced" \
        -d "order=desc" \
        -d "limit=1"
      ```

      ```bash CLI
      # Repeat until the event's type is session.files_synced, for up to 5 minutes
      ant beta:sessions:events list --session-id sesn_local_011CZkZAtmR3yMPDzynEDxu7 \
        --type user.tool_result --type session.files_synced \
        --order desc --max-items 1 \
        --beta managed-agents-2026-04-01 \
        --beta self-hosted-files-2026-12-09
      ```

      ```python Python
      client = Anthropic()
      session_id = os.environ["SESSION_ID"]
      betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"]
      # The SDK has no type for session.files_synced
      event_types: list = ["user.tool_result", "session.files_synced"]

      # Check every 5 seconds for up to 5 minutes
      for _ in range(60):
          events = client.beta.sessions.events.list(
              session_id, types=event_types, order="desc", limit=1, betas=betas
          )
          if events.data and events.data[0].type == "session.files_synced":
              print("Files synced")
              break
          time.sleep(5)
      ```

      ```typescript TypeScript
      const client = new Anthropic();
      const sessionId = process.env.SESSION_ID!;
      const betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"];
      // The SDK has no type for session.files_synced
      const filesSynced =
        "session.files_synced" as Anthropic.Beta.Sessions.BetaManagedAgentsSessionEventType;

      // Check every 5 seconds for up to 5 minutes
      for (let attempt = 0; attempt < 60; attempt++) {
        const events = await client.beta.sessions.events.list(sessionId, {
          types: ["user.tool_result", filesSynced],
          order: "desc",
          limit: 1,
          betas
        });
        if (events.data[0]?.type === filesSynced) {
          console.log("Files synced");
          break;
        }
        await new Promise((resolve) => setTimeout(resolve, 5000));
      }
      ```

      ```csharp C#
      AnthropicClient client = new();
      var sessionId = Environment.GetEnvironmentVariable("SESSION_ID")!;
      string[] betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"];

      // Check every 5 seconds for up to 5 minutes
      for (var attempt = 0; attempt < 60; attempt++)
      {
          var events = await client.Beta.Sessions.Events.List(sessionId, new()
          {
              Types = ["user.tool_result", "session.files_synced"],
              Order = "desc",
              Limit = 1,
              Betas = [.. betas],
          });
          if (events.Items is [var latest] && latest.Type.Raw() == "session.files_synced")
          {
              Console.WriteLine("Files synced");
              break;
          }
          await Task.Delay(TimeSpan.FromSeconds(5));
      }
      ```

      ```go Go
      client := anthropic.NewClient()
      ctx := context.Background()
      sessionID := os.Getenv("SESSION_ID")
      betas := []anthropic.AnthropicBeta{"managed-agents-2026-04-01", "self-hosted-files-2026-12-09"}

      // Check every 5 seconds for up to 5 minutes
      for range 60 {
      	events, err := client.Beta.Sessions.Events.List(ctx, sessionID, anthropic.BetaSessionEventListParams{
      		Types: []anthropic.BetaManagedAgentsSessionEventType{"user.tool_result", "session.files_synced"},
      		Order: anthropic.BetaSessionEventListParamsOrderDesc,
      		Limit: anthropic.Int(1),
      		Betas: betas,
      	})
      	if err != nil {
      		panic(err)
      	}
      	if len(events.Data) > 0 && events.Data[0].Type == "session.files_synced" {
      		fmt.Println("Files synced")
      		break
      	}
      	time.Sleep(5 * time.Second)
      }
      ```

      ```java Java
      import com.anthropic.models.beta.AnthropicBeta;
      import com.anthropic.models.beta.sessions.events.BetaManagedAgentsSessionEventType;
      import com.anthropic.models.beta.sessions.events.EventListParams;

      void main() throws Exception {
          AnthropicClient client = AnthropicOkHttpClient.fromEnv();
          var sessionId = System.getenv("SESSION_ID");
          var betas = List.of(
              AnthropicBeta.of("managed-agents-2026-04-01"),
              AnthropicBeta.of("self-hosted-files-2026-12-09")
          );

          // Check every 5 seconds for up to 5 minutes
          for (var attempt = 0; attempt < 60; attempt++) {
              var events = client.beta().sessions().events().list(sessionId, EventListParams.builder()
                  .addType(BetaManagedAgentsSessionEventType.USER_TOOL_RESULT)
                  .addType(BetaManagedAgentsSessionEventType.of("session.files_synced"))
                  .order(EventListParams.Order.DESC)
                  .limit(1)
                  .betas(betas)
                  .build()).data();
              if (!events.isEmpty() && events.getFirst().type().asString().equals("session.files_synced")) {
                  IO.println("Files synced");
                  break;
              }
              Thread.sleep(Duration.ofSeconds(5));
          }
      }
      ```

      ```php PHP
      $client = new Client();
      $sessionId = (string) getenv('SESSION_ID');
      $betas = ['managed-agents-2026-04-01', 'self-hosted-files-2026-12-09'];

      // Check every 5 seconds for up to 5 minutes
      for ($attempt = 0; $attempt < 60; $attempt++) {
          $events = $client->beta->sessions->events->list(
              $sessionId,
              types: ['user.tool_result', 'session.files_synced'],
              order: 'desc',
              limit: 1,
              betas: $betas,
          )->getItems();
          if ($events && $events[0]->type === 'session.files_synced') {
              echo "Files synced\n";
              break;
          }
          sleep(5);
      }
      ```

      ```ruby Ruby
      client = Anthropic::Client.new
      session_id = ENV.fetch("SESSION_ID")
      betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"]

      # Check every 5 seconds for up to 5 minutes
      60.times do
        events = client.beta.sessions.events.list(
          session_id,
          types: ["user.tool_result", "session.files_synced"],
          order: :desc,
          limit: 1,
          betas:
        )
        # The SDK has no type for session.files_synced
        if events.data.first&.type.to_s == "session.files_synced"
          puts "Files synced"
          break
        end
        sleep 5
      end
      ```

      ```rust Rust
      let client = Client::from_env()?;
      let session_id = std::env::var("SESSION_ID")?;
      let betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"];

      // Check every 5 seconds for up to 5 minutes
      for _ in 0..60 {
          let params = EventListParams::new(&session_id)
              .types([
                  BetaManagedAgentsSessionEventType::UserToolResult,
                  BetaManagedAgentsSessionEventType::from_raw("session.files_synced"),
              ])
              .order(BetaManagedAgentsListOrder::Desc)
              .limit(1)
              .betas(betas);
          let events = client.beta().sessions().events().list(params).await?;
          if let Some(event) = events.data.first()
              && event.kind() == "session.files_synced"
          {
              println!("Files synced");
              break;
          }
          tokio::time::sleep(Duration::from_secs(5)).await;
      }
      ```
    </CodeGroup>
  </Step>

  <Step title="Check for errors">
    [List the session’s events](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#list-past-events) with the same two betas and the type `session.error`. These events report any outputs that your server couldn’t store.
  </Step>

  <Step title="List and download the files">
    The list also includes your own uploads, which you can’t download. File names can repeat, so save each output under its ID:

    <CodeGroup>
      ```bash cURL
      # List the session's files. If next_page isn't null, repeat with &page=<next_page>
      curl -sS --fail-with-body "$ANTHROPIC_BASE_URL/v1/files?scope_id=sesn_local_011CZkZAtmR3yMPDzynEDxu7" \
        -H "x-api-key: $ANTHROPIC_API_KEY" \
        -H "anthropic-version: 2026-10-21" \
        -H "anthropic-beta: managed-agents-2026-04-01,self-hosted-files-2026-12-09"

      # Repeat for each downloadable file, with its ID
      curl -fsS "$ANTHROPIC_BASE_URL/v1/files/file_local_011CfRCGw1uK5pYh3mVb8TqD/content" \
        -H "x-api-key: $ANTHROPIC_API_KEY" \
        -H "anthropic-version: 2026-10-21" \
        -H "anthropic-beta: managed-agents-2026-04-01,self-hosted-files-2026-12-09" \
        -o file_local_011CfRCGw1uK5pYh3mVb8TqD
      ```

      ```bash CLI
      # List the session's files
      ant beta:files list --scope-id sesn_local_011CZkZAtmR3yMPDzynEDxu7 \
        --beta managed-agents-2026-04-01 \
        --beta self-hosted-files-2026-12-09

      # Repeat for each downloadable file, with its ID
      ant beta:files download --file-id file_local_011CfRCGw1uK5pYh3mVb8TqD \
        --output file_local_011CfRCGw1uK5pYh3mVb8TqD \
        --beta managed-agents-2026-04-01 \
        --beta self-hosted-files-2026-12-09
      ```

      ```python Python
      client = Anthropic()
      session_id = os.environ["SESSION_ID"]
      betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"]

      for file in client.beta.files.list(scope_id=session_id, betas=betas):
          if file.downloadable:
              with client.beta.files.with_streaming_response.download(
                  file.id, betas=betas
              ) as content:
                  content.stream_to_file(file.id)
              print(f"Saved {file.filename} as {file.id}")
      ```

      ```typescript TypeScript
      import { writeFile } from "node:fs/promises";

      const client = new Anthropic();
      const sessionId = process.env.SESSION_ID!;
      const betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"];

      for await (const file of client.beta.files.list({ scope_id: sessionId, betas })) {
        if (file.downloadable) {
          const content = await client.beta.files.download(file.id, { betas });
          await writeFile(file.id, content.body!);
          console.log(`Saved ${file.filename} as ${file.id}`);
        }
      }
      ```

      ```csharp C#
      AnthropicClient client = new();
      var sessionId = Environment.GetEnvironmentVariable("SESSION_ID")!;
      string[] betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"];

      var files = await client.Beta.Files.List(new() { ScopeID = sessionId, Betas = [.. betas] });
      await foreach (var file in files.Paginate())
      {
          if (file.Downloadable is true)
          {
              using var content = await client.Beta.Files.Download(file.ID, new() { Betas = [.. betas] });
              await using var output = File.Create(file.ID);
              await (await content.ReadAsStream()).CopyToAsync(output);
              Console.WriteLine($"Saved {file.Filename} as {file.ID}");
          }
      }
      ```

      ```go Go
      client := anthropic.NewClient()
      ctx := context.Background()
      sessionID := os.Getenv("SESSION_ID")
      betas := []anthropic.AnthropicBeta{"managed-agents-2026-04-01", "self-hosted-files-2026-12-09"}

      files := client.Beta.Files.ListAutoPaging(ctx, anthropic.BetaFileListParams{
      	ScopeID: anthropic.String(sessionID),
      	Betas:   betas,
      })
      for file := range files.All() {
      	if !file.Downloadable {
      		continue
      	}
      	resp, err := client.Beta.Files.Download(ctx, file.ID, anthropic.BetaFileDownloadParams{Betas: betas})
      	if err != nil {
      		panic(err)
      	}
      	out, err := os.Create(file.ID)
      	if err != nil {
      		panic(err)
      	}
      	if _, err := io.Copy(out, resp.Body); err != nil {
      		panic(err)
      	}
      	resp.Body.Close()
      	out.Close()
      	fmt.Printf("Saved %s as %s\n", file.Filename, file.ID)
      }
      if err := files.Err(); err != nil {
      	panic(err)
      }
      ```

      ```java Java
      import com.anthropic.models.beta.AnthropicBeta;
      import com.anthropic.models.beta.files.FileDownloadParams;
      import com.anthropic.models.beta.files.FileListParams;

      void main() throws Exception {
          AnthropicClient client = AnthropicOkHttpClient.fromEnv();
          var sessionId = System.getenv("SESSION_ID");
          var betas = List.of(
              AnthropicBeta.of("managed-agents-2026-04-01"),
              AnthropicBeta.of("self-hosted-files-2026-12-09")
          );

          var files = client.beta().files().list(FileListParams.builder()
              .scopeId(sessionId)
              .betas(betas)
              .build());
          for (var file : files.autoPager()) {
              if (file.downloadable().orElse(false)) {
                  var params = FileDownloadParams.builder()
                      .betas(betas)
                      .build();
                  try (var content = client.beta().files().download(file.id(), params)) {
                      Files.copy(content.body(), Path.of(file.id()), StandardCopyOption.REPLACE_EXISTING);
                  }
                  IO.println("Saved " + file.filename() + " as " + file.id());
              }
          }
      }
      ```

      ```php PHP
      $client = new Client();
      $sessionId = (string) getenv('SESSION_ID');
      $betas = ['managed-agents-2026-04-01', 'self-hosted-files-2026-12-09'];

      $files = $client->beta->files->list(scopeID: $sessionId, betas: $betas);
      foreach ($files->pagingEachItem() as $file) {
          if ($file->downloadable) {
              $content = $client->beta->files->download($file->id, betas: $betas);
              file_put_contents($file->id, $content);
              echo "Saved {$file->filename} as {$file->id}\n";
          }
      }
      ```

      ```ruby Ruby
      client = Anthropic::Client.new
      session_id = ENV.fetch("SESSION_ID")
      betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"]

      client.beta.files.list(scope_id: session_id, betas:).auto_paging_each do |file|
        if file.downloadable
          content = client.beta.files.download(file.id, betas:)
          IO.copy_stream(content, file.id)
          puts "Saved #{file.filename} as #{file.id}"
        end
      end
      ```

      ```rust Rust
      let client = Client::from_env()?;
      let session_id = std::env::var("SESSION_ID")?;
      let betas = ["managed-agents-2026-04-01", "self-hosted-files-2026-12-09"];

      let params = FileListParams::new().scope_id(&session_id).betas(betas);
      let mut files = client.beta().files().list(params).auto_pager();
      while let Some(file) = files.try_next().await? {
          if file.downloadable == Some(true) {
              let params = FileDownloadParams::new(&file.id).betas(betas);
              let content = client.beta().files().download(params).await?;
              content.save_to(&file.id).await?;
              println!("Saved {} as {}", file.filename, file.id);
          }
      }
      ```
    </CodeGroup>
  </Step>
</Steps>

If the wait reached its time limit, your server might still be copying outputs. Check that you have every file before you delete the session.

## Considerations

* **If you use a bucket on Docker Compose, it needs its own credential:** [Pass the server a credential](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#pass-a-credential-to-the-compose-stack) instead of using the host’s cloud role. Code in a session could take that role and reach every file.
* **Access depends on the role:** Administrators and the server API key reach every file. People with the `developer` or `user` role reach only their own uploads and the files of sessions that they can read. If you use [your own authorization service](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#authorization-service), it needs rules for the `file:` actions, such as `file:get` and `file:attach`.
* **Files stay in their first store:** If you change stores, keep the earlier one. Your server can still read an earlier bucket that it has access to. Files in an earlier directory return a `500` error until you change back.
* **Proxies must allow large, slow uploads:** For `POST /v1/files`, allow 500 MB bodies and 50-minute requests. Turn off buffering and set an idle timeout longer than 10 minutes.

## Next steps

<CardGroup cols={2}>
  <Card title="Call the API on a self-hosted server" icon="code" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api">
    Start a session and send it a message.
  </Card>
</CardGroup>
