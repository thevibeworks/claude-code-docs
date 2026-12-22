---
title: Sandbox files and time limit in self-hosted Claude Managed Agents
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/sandbox-files
description: Move files in and out of a session, see how long they last, and prepare for the 1-hour limit on a sandbox.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

An agent keeps its files in its sandbox’s working directory. On Kubernetes and Docker Compose, that directory is `/workspace`.

## Moving data in and out

No API serves the working directory, so how you move files depends on what runs your sandboxes.

| Sandboxes | Files in | Files out |
| ----- | ----- | ----- |
| Kubernetes or Docker Compose | Attach [Git repositories](https://platform.claude.com/docs/en/managed-agents/self-hosted/git-repositories) to the session. | Have the agent upload the files or run `git push`. |
| A worker that you start | Put files in the working directory before you send the message. | Read them from that directory afterward. |
| A container that you start for each session | [Stage the session’s files](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-per-session#stage-files-for-a-session) in a directory and mount it as the working directory. | Collect them after the container exits. |

On Kubernetes and Docker Compose, you can also [use the Files API](https://platform.claude.com/docs/en/managed-agents/self-hosted/files#what-works) to attach files to a session and download its outputs.

## How long files last

On Kubernetes and Docker Compose, each session has its own `/workspace` volume. A sandbox stops when its session is idle, and the next sandbox finds the same files.

<Tabs>
  <Tab title="Docker Compose">
    The stack removes a volume, with every file in it, in these cases:

    | Session | Volume removed |
    | ----- | ----- |
    | Archived | Within about 1 hour |
    | Deleted | Within about 2 hours |
    | Idle with no tool call waiting | 7 days after its last turn |
    | Ended by a failure, even if you archive it | 7 days after its last turn |

    A session that’s [waiting for your client or a worker](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#send-a-message-and-read-the-reply) to answer a tool call keeps its volume for as long as it waits.

    A session that continues without its volume gets new clones of its repositories and none of its other files.

    Two variables in `.env` control idle time:

    * **`CMA_SANDBOX_WORKSPACE_KEEP`:** Sets how long an idle session keeps its volume. Use days or hours, such as `30d` or `12h`.
    * **`CMA_SANDBOX_MAX_IDLE`:** Sets how long a sandbox keeps running after a turn. The default is 1 minute.
  </Tab>

  <Tab title="Kubernetes">
    A volume stays until its session ends or passes an idle limit that you set. To remove one or set that limit, follow [Free a session’s volume](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#free-a-sessions-volume).
  </Tab>
</Tabs>

Deleting a session loses any [changes to memory stores](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-memory#how-the-worker-handles-memory) that its sandbox hasn’t saved. [Archiving the session first](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#archive-before-deleting) gives the sandbox time to save them.

## Disk space on Docker Compose

Session volumes share the database’s disk and have no size limit, so they can fill it and stop the database. Watch that disk and [free space when it runs low](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#low-disk-space). The `docker system df -v` command shows each volume’s size.

<Warning>
  Never run `docker volume prune --all` on the Docker host. It deletes the files of live sessions that are between turns.
</Warning>

## The 1-hour limit

On Kubernetes and Docker Compose, a sandbox stops after about 1 hour, even in the middle of a turn. No setting changes this limit. The turn continues in a new sandbox, and your client gets no event for the switch.

The new sandbox usually starts within about 2 minutes on Docker Compose and 6 minutes on Kubernetes. Only some of the agent’s work carries over:

| Work | In the new sandbox |
| ----- | ----- |
| Files in `/workspace` | Kept, including any that the interrupted tool call left |
| Files in `/tmp` | Lost |
| Unsaved changes to memory stores | Lost |
| Background commands | Not restarted |
| The interrupted tool call | Runs again from the start, or returns an error if your client approved it |

In a long turn, have the agent upload or push its work as it goes. Avoid commands that cause harm if they run twice.
