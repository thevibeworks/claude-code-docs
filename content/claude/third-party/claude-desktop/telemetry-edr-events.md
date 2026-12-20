---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# EDR install events

> Read the events that Claude Desktop sends to your OpenTelemetry collector about the install of an EDR sensor in Claude's virtual machine

If you [run an EDR sensor in Claude's virtual machine](https://support.claude.com/en/articles/17828685-run-your-endpoint-detection-and-response-edr-sensor-in-claude-cowork), Claude Desktop reports the result of the install to [your collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) at each start of the virtual machine, on the `claude-desktop` stream.

## Events for each start

Claude Desktop sends at most one record for a start, either of these:

| Event | Severity | Sent when |
| - | - | - |
| `lam_vm_edr_extension_install_completed` | `info` | The VM reports that the package's `install.sh` exited with code 0, and Claude Desktop accepts the report. |
| `lam_vm_edr_extension_install_failed` | `error` | The run ended any other way. A cause that lasts is reported again at every start. |

Your collector receives both at every [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) except `off`, including the default, `error`. A collector pipeline that keeps only `error` records drops the completed event, so filter on the event name instead.

Before Claude Desktop 5.1231.0, the completed event needs `info` or `debug`.

## Limits of EDR install events

Read these events as a report from the VM, not as proof that a sensor is protecting a device:

* A completed event means only that the script exited 0 at that start. It says nothing about what the script did or whether the sensor still runs.
* The VM reports most of the [event attributes](#event-attributes) about itself, and root in the VM can report anything.
* A missing record proves nothing. Claude Desktop sends each batch once and drops it if your collector doesn't accept it, and a record can be lost when the app quits.
* Claude Desktop sends no record if the VM fails to start, if `workspaceVmEdrPackagePath` (`coworkEDRIntegration` before Claude Desktop 19.28495.0) isn't set, or if its name is misspelled in the managed configuration.

## Event attributes

Each record carries the identity described in [User attribution](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution), plus these attributes where they apply:

| Attribute | Events | Description |
| - | - | - |
| `edr_outcome_kind` | Failed | How the run ended. See [Failure kinds and reasons](#failure-kinds-and-reasons). |
| `edr_outcome_reason` | Failed | Why, within that kind. It is absent when Anthropic switched the integration off for every vendor. |
| `edr_vendor_id` | Both | The vendor the VM says signed the package. For `switched_off` with reason `vendor_blocked`, the vendor you named in `workspaceVmEdrVendorId` (`coworkEDRIntegrationVendor` before Claude Desktop 19.28495.0). |
| `edr_vendor_verified` | Both | Whether the VM says a signature check backs `edr_vendor_id`. |
| `edr_package_sha256` | Both | The SHA-256 of the VM's copy of the package, as the VM reports it. |
| `edr_root_kind` | Both | Which of the VM's key lists matched the signature: `production` or `test`. |
| `edr_signature_expires_epoch_s` | Completed | When the VM says the signature expires, in Unix seconds. |
| `exit_code` | Failed | The script's exit code, for `script_exit_nonzero` and `script_not_started`. |
| `edr_last_observed` | Failed | For a run that was cut off, the last state Claude Desktop saw. |
| `edr_malformed_check` | Failed | For `malformed_status`, which check the VM's answer failed. |
| `duration_ms` | Both | How long the run took, in milliseconds. A failed event has it only for `script_failed` and `unknown`. |
| `guest_reported` | Both | `false` for `switched_off` and `refused_host`, which Claude Desktop or its Windows VM service decides. `true` for every other result, including `unknown` when the VM never answered. |
| `test_hooks_latched` | Both | Should be `false`. If it is `true` on a completed event from a released build, treat that install as unconfirmed and check how the app was started. |

## Failure kinds and reasons

`edr_outcome_kind` has these values:

| Kind | Meaning | Common reasons |
| - | - | - |
| `switched_off` | Anthropic switched the integration off. A fully third-party deployment has no such switch. | `vendor_blocked` |
| `refused_host` | Claude Desktop or its Windows VM service declined, and the script didn't run. Check your device management settings and the package's location. `flag_state_unknown` means that the app couldn't recently check Anthropic's switch, and doesn't occur in a fully third-party deployment. | `not_machine_managed`, `config_invalid`, `vendor_not_named`, `path_unresolvable`, `path_unreadable`, `path_bad_size`, `flag_state_unknown` |
| `refused_guest` | The VM declined, and the script didn't run. Check the package and its signature with your vendor. | `signature_file_missing`, `signature_invalid`, `signature_expired`, `vendor_unknown`, `script_missing` |
| `script_failed` | The script ran and failed, or the VM couldn't start it or lost track of it. | `script_exit_nonzero`, `script_timeout`, `script_signaled`, `script_not_started`, `script_outcome_unknown` |
| `unknown` | Claude Desktop couldn't learn the result: the VM didn't answer in time, stopped or restarted, or gave an answer that the app doesn't accept. The script may or may not have run. | `deadline_exceeded`, `vm_stopped`, `malformed_status` |

These two events are the only ones for this feature, and their reason values can grow as Claude Desktop changes. Treat a value you don't recognize as a failed install.
