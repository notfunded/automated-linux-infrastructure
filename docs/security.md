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

## Group-Based Filesystem Access

The /srv/engineering directory restricts access to root
and members of the engineering group.

| Property | Configuration |
|---|---|
| Owner | root |
| Group | engineering |
| Permissions | 2770 |
| Setgid | Enabled |

### Access Control Validation

| Test | Result |
|---|---|
| devops creates a file | Allowed |
| devops reads a file | Allowed |
| nobody lists directory | Denied |
| nobody reads file | Denied |
| New file inherits engineering group | Passed |

The directory prevents unauthorized traversal even when
individual files have broader read permissions.

Evidence: [Filesystem access tests](../evidence/filesystem-permissions.txt)
