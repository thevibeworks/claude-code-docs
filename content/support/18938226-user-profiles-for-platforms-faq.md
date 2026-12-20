# User profiles for platforms FAQ

This article answers common questions about user profiles for platforms that build products on Claude.

## What are user profiles?

A user profile is a way to assign an opaque identifier to each of your end customers. You send that ID with every request you make for them.

User profiles let Anthropic tell each end customer's traffic apart. That way, if there's misuse, a restriction or ban can apply to one user profile instead of your whole organization.

To get started, see the **[user profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles)** or run `/claude-api user-profiles` in the latest version of Claude Code.

## Do we need to implement user profiles?

User profiles are designed for platforms that offer Claude in a product or service to people outside their company. They're **[required in some cases](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work#when-to-use-it)**, including when Anthropic has told you to use them. If only your own company uses Claude, you don't need them.

## Do we need user profiles to offer Enterprise Frontier Safeguards (EFS)?

Yes. With EFS ZDR, you control who manages the storage and assign each customer a user profile. You mark which customers are eligible, then route their requests to an EFS workspace. Read the developer docs to learn **[how to set up EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms)**.

## Do user profiles apply to gateways and resellers?

Yes. Create a profile for each company that buys API access from you, and **[set its access_type to passthrough](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#decide-who-gets-a-profile)**.

## What information do we need to share about our customers?

You don't need to share identifying information about your end customers to create or use user profiles. Anthropic gives each profile an opaque ID that doesn't contain any customer details.

Don’t include protected health information (PHI) in a user profile, because the user profiles API isn’t a HIPAA-eligible service.

## Do we create one user profile per company or per person?

Create one profile for each end customer. If your customer is a company, create one profile for the company. If your customer is a person, create one for that person. To tell people within a company apart, you can also send an opaque identifier in `metadata.user_id`.

## Should we create profiles for our own employees?

No. Profiles are for your end customers. Your own usage doesn't need a user profile.

## Can we use our own customer IDs instead of profile IDs?

Not currently. Requests need the ID that Anthropic returns when you create the profile. Store it and send it on each request. You can add your own ID to the profile as a reference.

## Are there limits on profile creation?

Your organization can hold any number of profiles. Creating profiles is rate limited, so contact your account team before you **[create profiles for a large number of existing customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#register-existing-end-customers)**.

## Do user profiles work on cloud platforms?

Yes, you can use them on AWS, Google Cloud, and Microsoft Foundry, but setup and support differ by platform and model. In some cases, you need to link your cloud account to your Claude organization. Before you create your first profile, see **[Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms)**.