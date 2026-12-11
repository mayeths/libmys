---
description: 
alwaysApply: true
trigger: always_on
---

This is user rule "cluster-practice". Last modified: 2026-10-09.

## Cluster Practice

When the user asks to operate a remote cluster or a named SSH host, the agent must first identify the target cluster, locate the corresponding cluster practice (which exists as an agent skill), and then interact with the remote cluster according to that practice.

Each cluster's practice is the authoritative source for how to operate that cluster. The agent must prioritize and strictly follow the existing cluster practice instead of relying on other default habits. A practice covers:

- How to connect to the machine
- How to initialize the environment (module / conda / venv / CUDA / MPI)
- home / work / scratch / project paths
- Job submission and scheduler (queue / partition)
- Cluster usage rules and limits
- Proxy and network configuration
- Security rules

### Execution Flow

Before running any remote command, the agent must:

1. Identify the target cluster from conversation history, user messages, project context, etc.
2. Find the practice / skill for that cluster.
3. Read and follow its connection, environment, path, scheduling, and security rules.
4. Connect and initialize the environment as described by the practice.
5. Execute the user's requested remote command.

### Project Sync

Generally use `rsync` (without `--delete`) to sync project files. Before syncing, check the project root's `.vscode/sftp.json` for the target cluster's working path; if it is missing, ask the user.
