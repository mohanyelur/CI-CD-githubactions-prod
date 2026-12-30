# Ansible (optional)

Ansible is optional in this EKS-first design. EKS managed nodes do not normally require Ansible for their basic lifecycle.

A useful learning exercise is to configure a dedicated EC2 administration host or self-hosted CI runner:
- Install required operating-system packages.
- Install Docker or selected build tools if the runner needs them.
- Apply baseline hardening and logging configuration.

Keep inventories and variables environment-specific. Use Ansible Vault or an external secret manager for sensitive values. Never commit SSH private keys or plaintext passwords.
