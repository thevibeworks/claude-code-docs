---
title: Claude Tag read-only mode
url: https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode
description: Stop most manual changes in claude.ai and Slack so your pipeline is the main source of settings.
featureMetadata:
  status: beta
  betaHeader: experimental-claude-tag-2026-10-21
---

> **Beta:** The Claude Tag API is available to Claude Enterprise organizations only.

Read-only mode is an organization setting that limits manual changes to Claude Tag in claude.ai and Slack. It helps keep Claude behaving as set by your pipeline: the scripts or [Terraform configuration](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/terraform) that call the [Claude Tag API](https://platform.claude.com/docs/en/manage-claude/claude-tag-api).

## When to use read-only mode

Use read-only mode when you:

* Want changes to Claude’s settings to go through your pipeline
* Find that people’s changes undo what your pipeline set

## How read-only mode works

Suppose your pipeline turns Claude off in a channel, and a person then turns Claude on in claude.ai. While read-only mode is off, the person’s change stands until your pipeline sets the value again. While the mode is on, claude.ai refuses the change.

Read-only mode makes claude.ai and Slack refuse these kinds of change by a person, even an organization owner:

* Turning Claude on or off
* Changing other [setting values](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values#settings), such as instructions and the model
* Attaching and detaching [Claude Tag Bundles](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/bundles), which give Claude access to things such as repositories
* Setting up or removing a channel in claude.ai’s administrative settings
* Disconnecting a Slack workspace in claude.ai

[Claude Tag read-only mode rules](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode-rules) lists the exceptions. For example, people can still edit what a Bundle holds.

Every API endpoint responds the same way whether read-only mode is on or off.

## Turn on read-only mode

Ask an organization owner to turn on **API / Terraform read-only mode** in claude.ai. It’s on the [**Advanced** tab of Claude Tag’s **Slack** page](https://claude.ai/admin-settings/claude-tag/channels/slack?scopeTab=advanced). Despite its label, the mode limits people, not the API or Terraform.

No endpoint reads or changes the mode, so an owner checks it or turns it off there too.

## Considerations

Read-only mode has two limits to plan for:

* **People can still widen Claude’s access:** Read-only mode allows some [Bundle changes](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode-rules#bundle-changes). To catch some of them, have your pipeline compare each Bundle’s repositories, plugins, credentials, and domains with what it set.
* **Some refused changes have no endpoint:** For [changes that the API can’t make either](https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode-rules#needs-mode-off), such as disconnecting a workspace, an owner must turn read-only mode off. It refuses nothing until an owner turns it back on.

## Reference

<CardGroup cols={2}>
  <Card title="Claude Tag read-only mode rules" icon="lock" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/read-only-mode-rules">
    Look up which manual changes the mode refuses and allows
  </Card>

  <Card title="Claude Tag setting values and inheritance" icon="sliders" href="https://platform.claude.com/docs/en/manage-claude/claude-tag-api/setting-values">
    Look up each setting’s values, limits, and inheritance rule
  </Card>
</CardGroup>
