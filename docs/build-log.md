# Infrastructure Implementation Log

## Phase 1: Infrastructure Provisioning

Provisioned an Ubuntu virtual machine using Multipass.

    multipass launch 24.04 \
      --name linuxinfra \
      --cpus 2 \
      --memory 2G \
      --disk 15G

### Observed Results

| Metric | Result |
|---|---|
| OS | Ubuntu 24.04.5 LTS |
| Kernel | 6.8.0-155-generic |
| CPU cores | 2 |
| Total memory | 1.9 GiB |
| Available memory | 1.7 GiB |
| Root filesystem | 14 GB |
| Disk utilization | 15% |
| Network interface | eth0 |
| SSH port | TCP 22 |

### Diagnostic Commands

    hostname
    uname -r
    cat /etc/os-release
    free -h
    df -h
    uptime
    nproc
    ip -br addr
    ip route
    ss -tuln

## Phase 2: Identity and Access Management

Created a dedicated non-administrative user and
assigned the account to an engineering group.

    sudo adduser devops
    sudo groupadd engineering
    sudo usermod -aG engineering devops

### Validation

    id devops

Observed output:

    uid=1001(devops) gid=1001(devops) groups=1001(devops),100(users),1002(engineering)

Switched to the devops account and tested admin access.

    su - devops
    whoami
    pwd
    groups
    sudo whoami

Observed result:

    devops is not in the sudoers file.

The test confirmed that the devops account does not
have admin privileges.
