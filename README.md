
---
**PUBLIC DEMONSTRATION REPOSITORY**

This is a sanitised, public demonstration clone of a private homelab provisioning repository. All sensitive or identifying information has been replaced with placeholders (e.g. `<HOSTNAME>`, `<HOST_IP>`, `<SSH_USER>`, etc). No real infrastructure details are present.

---

# Overview
This repository demonstrates an Ansible-based approach for provisioning and hardening Ubuntu servers, including:
- Inventory and group variable structure
- Modular roles for base OS, KVM, K3s, networking, and more
- Example templates for SSH and network configuration

# Usage
1. **Copy Example Files:**
	- Copy `inventory/hosts.example.yml` to `inventory/hosts.yml` and edit with your own hosts.
	- Copy `inventory/group_vars/all.example.yml` to `inventory/group_vars/all.yml` and customise variables.
2. **Install Requirements:**
	- `brew install ansible yq` (or use your OS package manager)
	- `ansible-galaxy collection install -r collections/requirements.yml`
3. **Run Playbooks:**
	- `ansible-playbook -i inventory/hosts.yml playbooks/site.yml -K`
	- `ansible-playbook playbooks/verify.yml -K`

# Safety & Sanitisation
- **Never commit real inventory, group_vars, secrets, or keys.**
- Only example files with placeholders are tracked in this repository.
- See `SANITISATION.md` for a full list of what was removed and a safety checklist.

# Customisation
- Edit your local inventory and group_vars files (never commit real values)
- Replace all placeholders with your own infrastructure details
- Parameterise templates as needed for your environment

# Structure
See `ARCHITECTURE.md` for a detailed breakdown of repository layout and roles.

# Disclaimer
This repository is for demonstration purposes only. It is not intended for direct use in production environments without further review and customisation.

