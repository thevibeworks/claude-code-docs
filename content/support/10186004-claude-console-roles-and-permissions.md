# Claude Console roles and permissions

The Claude Console uses a role-based access system with five organization roles: User, Claude Code User, Developer, Billing, and Admin. Each role has specific permissions and capabilities designed to help teams manage their API access securely.

## Role types and permissions

### User

- Can only use the playground

- Can view MCP tunnels

- Cannot view API keys, usage logs, or billing details

### Claude Code User

- Can use the playground and **[Claude Code](https://code.claude.com/docs/en/overview)**

- Can access Claude Code workspace in your org

- Can view MCP tunnels

### Developer

- Can use the playground and Claude Code

- Can manage API keys and webhook endpoints

- Can view usage and cost data

- Can manage vaults and credentials

- Can view sessions traces

- Can download files

- Can view MCP tunnels

### Billing

- Can use the playground

- Can manage billing details

- Can view usage and cost data

- Can view MCP tunnels

- Cannot access Claude Code workspace in your org

### Admin

- Can perform all actions available to User, Developer, and Billing roles

- Can manage users and their role assignments

- Can send events to active (non-archived) sessions

- Can create MCP tunnels

## Workspace-Level Permissions

- Organization Admins automatically receive Workspace Admin permissions in all Workspaces.

- Organization Billing role holders can view cost, usage, and limit values across all Workspaces.

- Organization-level roles serve as a baseline, while Workspace roles can grant additional permissions.

  - For example, a User at the organization level can be granted Admin permissions within specific Workspaces

- Workspace Limited Developer is a Workspace role. It can create and manage API keys and use the API. In the Console, it can't open or start Managed Agents sessions, open memory stores, manage deployments, or download or delete files. These limits apply only to the Console, not to the API.

## Important Notes

- Removing an Admin or Billing role does not automatically update the billing email in our payment processor.

- To modify the primary billing email address or add additional billing contact emails, please **[contact our Support Team](https://support.claude.com/en/articles/9015913-how-to-get-support)**.