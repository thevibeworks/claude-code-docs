# Export your organization's data

Organization data exports are only available to Team and Enterprise plan Primary Owners and, on Enterprise plans, to users with a **[custom role](https://support.claude.com/en/articles/13930452)** that has the Privacy permission set to "Can manage." Data exports include conversation data and the user data for your organization. Exports list artifacts as links. If your organization uses Claude Meetings (beta), exports can also include meeting summaries, transcripts, and attendee lists, and each user's Claude Meetings settings. Learn more in the **[Claude Meetings in your export](#h_c81f1f77d0)** section below.

Primary Owners and Owners can also let users export their own data. Learn more in the **[Let users export their own data](#h_68f7c2a1e0)** section below.

If you're an individual Claude user on a Free, Pro, Max, or Ultra plan looking to export your data, see **[Export your Claude data](https://support.claude.com/en/articles/9450526)**.

Follow these steps to export your organization's data in Claude on the web or Claude Desktop:

1. Click on your initials in the lower left corner of your account.

2. Go to **[Organization settings > Data and privacy](https://claude.ai/admin-settings/data-privacy-controls)**.

3. Click on the "Export Data" button.

Once the export has been processed, you will receive a download link via email.

**Important:** Messages, files, and projects deleted from your account, either manually by individual users or via enterprise retention settings, will not be included in data exports initiated after the deletion. Some Claude Meetings records work differently. Learn more in the **[Claude Meetings in your export](#h_c81f1f77d0)** section below.

On Team plans, exports include members' Claude Duet chats, working notes, and scheduled tasks. This is rolling out on Team plans, so your export might not include them yet. On Enterprise plans, they might not include Claude Duet data yet.

Please note:

- There may be a small delay while the export is generated.

- The email will be sent to the address associated with your account.

- You must be signed in to your account to download your data using this link.

- The download link will expire 24 hours after it's created, and it may work only once, so download the file right away.

- If only a small file called `manifest.json` downloads, open it to find the links to your data. While you're signed in to the same account and organization, open one link at a time and let each file finish downloading.

- If your link expires or won't open, you can request a new one by repeating the export process.

If you're an Enterprise Primary Owner looking to export audit logs, see **[How to access audit logs](https://support.claude.com/en/articles/9970975-how-to-access-audit-logs)**.

**Important:** Data exports don’t include the Word, Excel, PowerPoint, or PDF files that Claude creates. Users can download these files from the chat while they’re available. Enterprise organizations using the Compliance API may also be able to retrieve them. Exports also don’t include security center attestation data.

---

## Artifacts in your export

**Note:** We’re removing artifacts’ saved data from exports. Until this change reaches you, your export may still include it.

Your export includes a list of artifacts with a link to each one. The list can also include details such as title, description, type, dates, view counts, and how many people each artifact is shared with.

The export also includes each shared artifact's Explore status and labels, what your organization features, and hearts users gave, without names. Claude profiles aren't included. They're in each person's own export.

The export doesn’t include artifacts' text, files, saved data, comments, or earlier versions. It also doesn’t include files uploaded to artifacts. The list doesn’t include deleted artifacts or legacy artifacts (made in a chat before September 16, 2026). The text of a legacy artifact is usually in its chat.

To open a link, sign in with an active Claude account that has access to the artifact. A link won’t open if the artifact is no longer available. To keep your own copy, open the artifact, then export or download it, if that’s available. A download or export may not include the artifact’s saved data. Learn more about **[viewing and exporting artifacts](https://support.claude.com/en/articles/17153992-what-are-artifacts-and-how-do-i-use-them#h_1403132eb8)**.

A large export may split the list across several ZIP files. Unzip each file into its own folder, because the parts may overwrite each other.

**Important:** The list includes users’ private artifacts, but the links don’t give you access to them. You may not be able to open private artifacts that belong to current or former users.

**Note:** Links don’t open while artifacts are turned off or unavailable for your organization.

---

## Claude Meetings in your export

**Note:** Claude Meetings data is being added to exports gradually. Until all of it reaches your organization, your export may be missing some of the folders described here.

If your organization uses Claude Meetings, your export usually has a `claude_meetings` folder. It holds meeting records, a history of the meetings Claude was scheduled to join, and each user's Claude Meetings settings.

Every file except `organization.json` is named with a user's account ID. To see whose file it is, find the same ID under `uuid` in `users.json`. Users who have left your organization aren't listed there, but any files for them may still be included. Times are in UTC.

A large export may split a file across several ZIP files. Unzip each ZIP file into its own folder, because the parts may overwrite each other.

### Meeting records

Each kind of record has its own folder. A meeting's records are usually in the file of the user who added Claude to the meeting or first opened its meeting page. Entries for one meeting share a `meeting_id`.

- `meeting_details`: One entry per meeting, with its title, summary, platform, how Claude captured it, meeting link, Google Calendar event IDs, start and end times, and status.

- `meeting_attendees`: Each attendee's name, how Claude Meetings learned of them (for example, from the calendar invitation or the call's participant list), when they were first and last seen, and whether they're outside the host's domain.

- `meeting_transcripts`: The transcript, one entry per line, with the time, the speaker's name, and the text. Lines include what people said, chat messages, and Claude's descriptions of shared screens.

- `meeting_page_claude_answers`: What Claude answered on the meeting page while it wasn't in the call, without the questions.

- `meeting_artifacts`: The title, type, and link of each artifact attached to the meeting, such as a doc, a whiteboard, or the meeting's live notes doc. A deleted item stays in this list, with the time it was deleted. This list is separate from the artifact list described above.

For older meetings, your export may also have `meeting_action_items` and `meeting_action_item_drafts` (action items and the Slack messages Claude drafted for them) and `meeting_people_named` (people named in a meeting).

A folder may also have an `organization.json` file, for records with no known owner.

A few things to know:

- The text of a meeting's live notes isn't in this folder, and the `notes` field in `meeting_details` is usually empty. If the meeting has a live notes doc, `meeting_artifacts` usually has its link.

- In text that Claude wrote, such as summaries and Claude's lines in the transcript, a web link that starts with `https://` or a similar prefix is shortened to the site's address or removed. What people said or typed keeps its links.

- Some meetings' records usually aren't included, such as those of a deleted meeting or a meeting whose creator's account was deleted. Their scheduled meeting and session entries may still appear.

- This folder doesn't include what people typed to Claude on the meeting page while Claude wasn't in the call, or requests to access a meeting.

### Scheduled meetings and sessions

The files directly inside `claude_meetings` list each user's scheduled meetings and meeting sessions:

- **Scheduled meetings:** Each time Claude was scheduled to join a meeting. An entry has the meeting's Google Meet code, how Claude was scheduled (for example, from a calendar invitation or the user's auto-join setting), the status, and the meeting's start and end times. If Claude didn't join, the entry may say why. If the status is "sent to the meeting," look for a meeting session entry with the same Meet code and a similar time. It shows whether Claude joined. If someone else had already added Claude, the session entry is in their file.

- **Meeting sessions:** Each time Claude was sent to a meeting. An entry has the meeting's Google Meet code, the status, and the times when Claude was requested, when it joined, and when the session ended.

For a meeting that isn't on Google Meet, the entry names the platform in place of a Meet code.

### Settings

Each user's Claude Meetings settings are in three folders:

- `settings`: The user's Claude Meetings preferences, including when they acknowledged the notice about transcribing meetings and whether Claude can use their connectors in meetings.

- `recurring_meetings`: Their choices for all their meetings and for individual meetings, such as auto-join and sharing.

- `always_add_claude`: Each saved auto-join choice, on or off, for all their meetings or for one meeting or series, with the time it last changed. One more entry may show whether they chose auto-join for any single events.

---

## Let users export their own data

Owners and Primary Owners can let users in your organization export their own chats without exporting the whole organization.

To turn this on:

1. Navigate to **[Organization settings > Data and privacy](https://claude.ai/admin-settings/data-privacy-controls)**.

2. In the “Data management” section, turn on “Allow members to export their own data."

Once the setting is on, users export their data from **[Settings > Privacy](https://claude.ai/settings/data-privacy-controls)** in Claude on the web or Claude Desktop. Exports aren’t available in Claude for iOS or Claude for Android. Each export covers the user’s own chats and links to artifacts they own. It doesn’t include the contents of uploaded files. It doesn't have a separate Claude Meetings folder yet. Learn more about **[exporting your Claude data](https://support.claude.com/en/articles/9450526)**.

**Note:** Primary Owners don’t see the personal "Export data" button, even when this setting is on. They export the whole organization's data using the steps above.