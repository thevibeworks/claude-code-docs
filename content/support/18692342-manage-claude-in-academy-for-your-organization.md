# Manage Claude in Academy for your organization

Claude in Academy is an organization setting that controls whether your users can use Claude while they learn in **[Claude Academy](https://academy.claude.com)**. This article explains what the setting controls, how Owners and Primary Owners can turn it on or off, and how usage and data are handled.

Claude in Academy is available on Team and Enterprise plans. Starting December 10, 2026 it turns on by default for organizations that haven't chosen a setting, even if it shows as off today. If an Owner or Primary Owner has already turned it on or off, that choice stays. It isn't available to organizations with a HIPAA-ready configuration or that run Claude through their own cloud provider. Organizations that use customer-managed encryption keys (CMEK) and K-12 organizations with FERPA protections stay off until an Owner or Primary Owner turns it on.

## What the setting controls

When Claude in Academy is on, users with an eligible seat in your organization can use these features while they're signed in to Claude Academy:

- **Ask Claude:** Ask a question about what you're learning. Claude answers based on Academy lessons, with links to courses, tutorials, and use cases.

- **Chat with Claude:** Get suggestions for what to learn next.

- **Visualize:** Turn a passage in a lesson into a diagram.

- **Quiz me:** Test yourself on a passage in a lesson.

- **Knowledge checks:** Chat with Claude and get feedback on your understanding.

When the setting is off, your users can't use these features. They can still sign in, take courses, and earn completion badges.

The setting doesn't apply when someone signs in to Claude Academy with a personal Claude account.

## Turn Claude in Academy on or off

Owners and Primary Owners can change this setting at any time. To turn it on or off:

1. Navigate to **[Organization settings > Products > Claude Academy](https://claude.ai/admin-settings/claude-academy)**.

2. Find **Claude in Academy**.

3. Click the toggle.

4. To keep it off, click "Keep disabled" before December 10, 2026. To turn it on sooner, click "Enable now.”

The Compliance API records changes to this setting. Learn more about **[accessing the Compliance API](https://support.claude.com/en/articles/13015708-access-the-compliance-api)**.

**Note:** If your organization has a HIPAA-ready configuration, the toggle is locked and shows "Your organization's policy doesn't allow changing this setting." Your users can still sign in to Claude Academy and view courses. Learn more about **[HIPAA-ready Enterprise plans](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans)**.

## Use Claude in Claude Academy

### If you're on a Team or Enterprise plan

After an owner turns on the setting, sign in to Claude Academy with your account in that organization.

To ask a question:

1. Click "Ask Claude," or press ⌘K on Mac or Ctrl+K on Windows.

2. Type your question.

3. Press “Enter.”

To get help with a passage:

1. Select text in a lesson.

2. Click "Visualize," "Quiz me," or "Ask Claude" in the toolbar that appears.

Claude may consider the page you're on and your course progress when it responds.

If you see "Claude in Academy is off for your organization," ask an owner of your organization to turn it on. If you use Claude with more than one organization, check that you're signed in to the right one.

### If you're on an individual plan

On Free, Pro, and Max plans, you can use Claude in Claude Academy without an admin turning it on. Sign in with your Claude account. Your questions count toward your plan’s usage.

## Usage and cost

There's no separate charge for Claude in Academy, and it doesn't add or use up seats. A question asked in Claude Academy counts toward that user's normal Claude usage, the same as a chat message. On usage-based Enterprise plans, questions are billed as usage, the same as chat.

On Team and seat-based Enterprise plans, your existing monthly spend limits apply if your organization has usage credits turned on. Learn more about **[managing usage credits for Team and seat-based Enterprise plans](https://support.claude.com/en/articles/12005970-manage-usage-credits-for-team-and-seat-based-enterprise-plans)**.

## Data and privacy

### What happens to questions and answers

Questions and answers aren't saved to chat history in Claude Academy or Claude, aren't added to memory, and aren't used to train models. They're kept for a limited time for safety.

### What admins can see

Organization reports in Claude Academy, including the CSV download, don't show what your users asked Claude. They show:

- The courses each user enrolled in and their status

- The user's email address or Claude account ID

- The dates they enrolled, finished, and earned a badge