# Claude Design admin guide for Team and Enterprise plans

Claude Design lets your team create on-brand designs, prototypes, and interactive microsites through conversation with Claude. Presentations now have their own tool, Claude Slides.

Claude Design is available on Free, Pro, Max, Ultra, Team, and Enterprise plans. It's on by default on Team and Enterprise plans.

**Note:** Settings for artifacts, templates (including **Design**), design systems, and sharing live in one place now. Learn more in the **[Artifacts admin guide for Team and Enterprise plans](https://support.claude.com/en/articles/16994751)**. This guide covers how to roll out Claude Design with a design system in place.

Claude Design works best when a **design system** is set up for your organization first. This ensures every project your team creates stays true to your brand, typography, color palette, and component patterns. This guide walks you through enabling Claude Design, setting up the right foundation, and rolling it out to your team.

**[Create an artifact with Claude](https://claude.ai/artifacts)**

---

## Turn on Claude Design for your organization

### Claude Design in conversations and the Artifacts tab

To turn on the **Design** template, see the instructions in **[Artifacts admin guide for Team and Enterprise plans](https://support.claude.com/en/articles/16994751)**.

### Projects from the standalone version

The standalone version of Claude Design closed on December 14, 2026. People use the **Artifacts** page in Claude to move or download projects that haven't moved. For that to work, keep these settings on:

- **Claude Design [standalone]** in **[Organization settings > Claude Design](https://claude.ai/admin-settings/claude-design)**

- **Artifacts** in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**

- **Design systems** in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**, to move design systems. It's off by default on Enterprise plans.

On Enterprise plans with custom roles, each user's role needs these capabilities too.

With the HIPAA-ready configuration, moved projects and design systems aren't covered under your BAA, so keep protected health information (PHI) out of them.

**Important:** If your organization has a retention period that covers artifacts, a project or design system that moves, or has already moved, to Claude can be permanently deleted if nobody opens it for that period. Learn more in[**Move from standalone Claude Design to Claude**](https://support.claude.com/en/articles/17440474) and **[Configure custom data retention controls for Enterprise plans](https://support.claude.com/en/articles/10440198)**.

Before you turn on broad access, read through the rollout approach below. Turning on Claude Design without a design system in place means your team gets functional but generic output.

---

## The design system: why it comes first

The single most important thing you can do before rolling out Claude Design is have an experienced designer set up your organization’s design system. Once in place, every project your team creates automatically reflects your brand.

This means your rollout has a natural sequence: design system setup first, then broader access.

### Who should set up the design system

For best results, we recommend pulling in designers across both brand and product design. Together they can ensure the design system covers both brand identity and product UI patterns.

### What they’ll do

1. Ask an Owner to turn on **Design systems** in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**, if it's off.

2. Gather brand assets, such as codebases, slide decks, or other design references.

3. Create the design system from a chat or from Claude Code. See **[Set up your design system in Claude Design](https://support.claude.com/en/articles/14604397-set-up-your-design-system-in-claude-design)**.

4. Validate that Claude generates designs consistent with your brand.

Anyone with access to design systems can create one. Only an Owner or Primary Owner can share a design system with everyone in your organization or set the default.

---

## Recommended rollout phases

On Enterprise plans, you can phase access to Claude Design using **[custom roles](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans)**, with the **Design** capability (under **Artifacts**).

### Phase 1: Design system setup

- **Who:** 2–4 trusted designers and design leads across brand and product design.

- **Goal:** Create and validate your organization’s design system, including product templates everyone can use as a starting point.

- **Checkpoint:** Review generated output for brand consistency before proceeding.

### Phase 2: Design team onboarding

- **Who:** Full design team.

- **Goal:** Build familiarity with Claude Design; stress-test the design system across real projects.

- **Checkpoint:** Gather feedback on design quality and refine the design system if needed.

### Phase 3: Product and UX onboarding

- **Who:** Product managers, UX researchers, and adjacent functions.

- **Goal:** Enable faster prototyping and design collaboration beyond the design team.

- **Checkpoint:** Observe usage throughout the organization and gather feedback on usability.

### Phase 4: Broader organization

- **Who:** Entire organization or specific departments.

- **Goal:** Make design creation available widely while maintaining brand consistency.

- **Checkpoint:** Observe usage throughout the organization and gather feedback on usability.

### Rollout tips

- Announce each phase clearly so people know when their turn is coming.

- Consider running a short training session or office hours during early phases.

- Establish a feedback channel for design system improvements.

- Share examples of creative uses of Claude Design internally to help foster creativity.

---

## What your team can do with Claude Design

Once set up, your team can use Claude Design to:

- **Create prototypes and mockups:** Describe a UI and get a working interactive prototype.

- **Build presentations with Claude Slides:** Make on-brand decks from notes, reports, or an existing conversation, and export them to PowerPoint or PDF. Claude Slides has its own setting in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**.

- **Design microsites and landing pages:** Create polished single-page sites.

- **Iterate with inline comments:** Annotate designs directly on the canvas and ask Claude to implement changes.

- **Hand off to engineering:** Export design intent for use with Claude Code or your existing development workflow.

---

## Frequently asked questions

### Do all team members need to upload brand assets?

No. Once an Owner or Primary Owner sets your design system as the default, it's preselected when people start a new design. Team members just start creating.

### Can we have multiple design systems for different brands or sub-teams?

Yes. Organizations can have multiple design systems.

### What happens if someone starts using Claude Design before the design system is set up?

They’ll get functional designs, but the designs won’t reflect your brand. We strongly recommend completing design system setup first for the best team experience.

### How many users can we onboard at once?

There are no strict limits, but we recommend the phased approach outlined above to ensure quality and successful adoption across your organization.

### Can we export or archive generated designs?

Claude Design supports export to HTML bundles, PPTX, PDF, and Google Slides, hand-off to Claude Code, and sending designs to the partner tools listed in **[Get started with Claude Design](https://support.claude.com/en/articles/14604416)**.