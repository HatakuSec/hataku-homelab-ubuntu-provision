HOST?=homelab

# Example Makefile for Ansible provisioning
# Set HOST to your own host (see inventory/hosts.example.yml)
HOST?=<HOSTNAME>

bootstrap:
\tansible-playbook -i inventory/hosts.yml playbooks/site.yml
bootstrap:
	# Ensure you have the correct playbook path
	ansible-playbook -i inventory/hosts.yml playbooks/site.yml

ping:
\tansible -i inventory/hosts.yml $(HOST) -m ping -u $(USER)
ping:
	# Ensure you have the correct user and host set
	ansible -i inventory/hosts.yml $(HOST) -m ping -u $(USER)

check-ssh:
\tssh -o PreferredAuthentications=publickey $(shell yq -r '.all.hosts.homelab.ansible_user' inventory/hosts.yml)@$(shell yq -r '.all.hosts.homelab.ansible_host' inventory/hosts.yml) true
check-ssh:
	# Replace <SSH_USER> and <HOST_IP> with your own values or use yq as shown in the example inventory
	ssh -o PreferredAuthentications=publickey <SSH_USER>@<HOST_IP> true
