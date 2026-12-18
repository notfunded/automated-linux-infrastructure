# Infrastructure Security

## Implemented Controls

### Least Privilege

The default ubuntu account retains administrative access.
A separate devops account was created for non-administrative
engineering operations.

The devops account belongs to the engineering group but
does not have sudo privileges.

### Validation

| Test | Expected Result | Actual Result |
|---|---|---|
| ubuntu executes sudo whoami | root | root |
| devops executes whoami | devops | devops |
| devops executes sudo whoami | Access denied | Access denied |

## Planned Controls

- Group-based filesystem permissions
- SSH key authentication
- SSH configuration hardening
- Host-based firewall
- Backup and recovery procedures
