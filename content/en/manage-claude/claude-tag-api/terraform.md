---
title: Manage Claude Tag with Terraform
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform
description: Declare and import Slack channel and workspace settings, and stop managing or remove a channel.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

Terraform is a tool that manages systems from configuration files. The `anthropic_beta_claude_tag_*` resources in Anthropic’s Terraform provider call the [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api) for you. Changes to Claude’s behavior in Slack then go through the same review as your infrastructure.

## When to use Terraform for Claude Tag

Use Terraform for Claude Tag when you:

* Keep your other configuration in Terraform
* Want to review a plan before Claude’s settings change in Slack

If you run your own pipeline, [sync settings from version control](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings#sync) with the API instead.

## How Terraform for Claude Tag works

A resource declares the complete settings of one Slack channel or workspace. Terraform [clears a setting that you leave out](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform-rules#what-terraform-clears), except a channel’s [reply mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#reply-mode). An [inherited value](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#inheritance) then applies, such as the workspace’s value in a channel.

## Before you begin

You need the [Claude Tag API prerequisites](https://platform.claude.com/docs/en/manage-claude/claude-tag-api#prerequisites) and the following:

* **An Enterprise Admin API key:** The provider reads the key from the `ANTHROPIC_API_KEY` environment variable. The key needs the `read:claude_tag` scope, plus `write:claude_tag` to apply changes.
* **A configured provider:** Install the [Terraform provider](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/terraform). In the provider block, set `organization_id` to your Claude Enterprise organization’s ID. [Provider configuration](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform-rules#provider-configuration) says where to find the ID.

## Manage a channel

Add a channel resource to [set a channel up in Claude Tag](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/channel-rules#set-up-and-ownership) and manage its settings. First, [look up the channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings#change-a-channel) with the API:

* **The lookup doesn’t return it:** Add the resource.
* **The lookup returns it:** The channel is already set up. [Import the channel](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform#import), or write each setting that you want to keep.

<Warning>
  If the channel is already set up, the first apply clears stored settings that `settings` leaves out, and you can’t restore them. Clearing them can turn Claude on or off.
</Warning>

Put Slack’s own IDs in `slack` and run `terraform apply`. This block turns Claude on in the channel and stores instructions:

```hcl
resource "anthropic_beta_claude_tag_slack_channel" "incidents" {
  slack = {
    workspace_id = "T01ABCD2EFG"
    channel_id   = "C0123456789"
  }

  settings = {
    enabled = true

    instructions = <<-EOT
      Answer in the thread of the alert or report you're asked about.
      Lead with what's broken and who's affected, then the next step.
    EOT
  }
}
```

Don’t change `slack` to another channel later. With deletion protection off, that [channel replacement](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform-rules#replace-the-channel) removes the first channel and deletes its sessions and memory. You can’t undo it.

## Manage a workspace

Add a workspace resource to manage the settings of a Slack workspace that’s already set up, such as one that an organization owner connected. Write each setting that you want to keep, or [import the workspace](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform#import) instead.

Before you turn Claude on in a newly connected workspace, check the [Claude Tag spend limit](https://claude.com/docs/claude-tag/admins/set-spend-limit). Claude Tag has no monthly limit of its own until someone saves one in claude.ai.

<Warning>
  The workspace’s first apply clears stored settings that `settings` leaves out, and you can’t restore them. Clearing them can turn Claude on or off.
</Warning>

This example turns Claude on in every channel that doesn’t set its own value. The data source finds the workspace’s [`slws_` ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/rules-and-limits#ids) from Slack’s own ID:

```hcl
data "anthropic_beta_claude_tag_slack_workspace" "main" {
  find_one_by = {
    slack_workspace_id = "T01ABCD2EFG"
  }
}

resource "anthropic_beta_claude_tag_slack_workspace" "main" {
  id = data.anthropic_beta_claude_tag_slack_workspace.main.id

  settings = {
    enabled = true
  }
}
```

Destroying the workspace resource keeps the workspace and its settings.

## Import a channel or workspace

To manage a channel that’s already set up and keep its stored settings, import it:

1. [Find the channel’s `slch_` ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/settings#change-a-channel), which isn’t Slack’s own ID.

2. Instead of writing a resource block, add an `import` block with the `slch_` ID:

   ```hcl
   import {
     to = anthropic_beta_claude_tag_slack_channel.incidents
     id = "slch_011CZkZmRt4vNq8sHbYw2KdX"
   }
   ```

3. Run `terraform plan -generate-config-out=channel.tf`. Terraform writes a resource block with the stored settings to `channel.tf`.

4. Review the generated settings.

5. Run `terraform apply`. You can then delete the `import` block.

Import a workspace the same way, with an `anthropic_beta_claude_tag_slack_workspace` address and the `slws_` ID that [List Slack Workspaces](https://platform.claude.com/docs/en/api/beta/organization/claude_tag/slack_workspaces/list) returns.

## Stop managing a channel

Use `removed` blocks to stop managing a channel and keep it in Claude Tag.

<Steps>
  <Step title="Keep the channel">
    Replace the channel’s resource block with a `removed` block that sets `destroy = false`:

    ```hcl
    removed {
      from = anthropic_beta_claude_tag_slack_channel.incidents

      lifecycle {
        destroy = false
      }
    }
    ```
  </Step>

  <Step title="Keep any Bundle attachments">
    An `anthropic_beta_claude_tag_bundle_target` resource attaches a [Claude Tag Bundle](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles), and destroying one detaches it. If the channel has such resources, replace each with a `removed` block that sets `destroy = false`.
  </Step>

  <Step title="Apply the change">
    Run `terraform apply`.
  </Step>
</Steps>

## Remove a channel

Destroy the channel resource to [remove a channel from Claude Tag](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/remove-a-channel).

A removed channel inherits whether Claude is on, so Claude can come back. If you only want Claude off, keep the resource and set `enabled = false`.

<Warning>
  Removing a channel can’t be undone. It deletes the channel’s settings, sessions, memory, and [other Claude Tag data](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/remove-a-channel#after-removal), even if Terraform didn’t set the channel up.
</Warning>

The resource has [deletion protection](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform-rules#deletion-protection), so a removal takes two applies:

<Steps>
  <Step title="Turn off protection and Claude">
    Set `deletion_protection = false` on the resource, outside `settings`. The API usually refuses a removal while Claude is on, even by inheritance, so also set `enabled = false` in `settings`.

    With a [restricted compliance configuration](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform-rules#restricted-compliance), removal works while Claude is on, so don’t change `enabled`.

    Run `terraform apply`.
  </Step>

  <Step title="Destroy the resource">
    Check the channel in claude.ai first, because removal also deletes configuration that Terraform doesn’t show, such as the channel’s list of plugins.

    Next, [export any transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-remote-sessions) that you must keep. They name the channel by its [agent ID](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/activity-feed-events#ids). Then, delete the resource block and run `terraform apply` again.
  </Step>
</Steps>

If an apply fails, check [when the API refuses a removal](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform-rules#removal-conditions) or look up the error in [Claude Tag API troubleshooting](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/troubleshooting).

## Considerations

Terraform reverts manual edits. The next apply undoes most [changes made outside Terraform](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform-rules#outside-changes). To stop most manual edits before they happen, use [Claude Tag read-only mode](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode).

## Reference

<CardGroup cols={2}>
  <Card title="Claude Tag Terraform rules" icon="code" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform-rules">
    Look up resources, data sources, and what an apply clears or removes
  </Card>

  <Card title="Claude Tag setting values and inheritance" icon="sliders" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values">
    Look up each setting’s values, limits, and inheritance rule
  </Card>
</CardGroup>
