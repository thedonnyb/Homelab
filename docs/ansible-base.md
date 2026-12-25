# 01: Ansible Bare Metal Setup

## Goal
My entire homelab was deleted. Backups I made were that drive. My goal is to get everything back up and running 

## What I lost
- mattermost
- arr stack
- password manager
- immich

## What I learned




## What I built
- found ipv4 addresses for my RHEL OS and AlmaLinux OS
- found ipv6 address for my MacOS
- placed each address in inventory.ini 
- create ansible ssh key + sent to rhel 
-  change hostname on rhel
- create users + group on rhel
- migrate automation to private ansible account
- create user 'deploy' systemd folders
- tagged podman wih model 6.2.1
- tagged git with latest [ want to keep up to date ]
- ensure user 'deploy' background daemons will continue to run longterm
- debugged prometheus issue / prometheus.yml didnt load to sever

don@mpro:~/Github/Homelab/ansible$ ssh don@10.0.0.42 'curl -s localhost:9090/api/v1/targets | grep -o "\"health\":\"[a-z]*\""'
[ble: exit 1]
don@mpro:~/Github/Homelab/ansible$ 
don@mpro:~/Github/Homelab/ansible$ 
## What broke and how I fixed it
My main drive containing most of my home directory + boot, recently failed giving a 
'SIG 11' error. despite my efforts and pleading, it unfortunatly never came back

tried splitting ansible pipeline into two jobs, ran into issue with theirer having to redo evertything from previus job or just merge, i chose to merge

- running into issue with pipx, not sure why i im getting error cannot find pipx

## Confirming it works



## Undo requestes







## Docs I used
https://docs.ansible.com/projects/ansible/latest/inventory_guide/intro_inventory.html ==> how to create inventory.ini

https://docs.ansible.com/projects/ansible/latest/playbook_guide/playbooks_intro.html#playbook-syntax ==> find vaules to use in my playbook


## Playbook syntax used

### bare-metal.yaml
- name
- hosts
- 

## Github actions
https://github.com/marketplace/actions/setup-ansible
    - uses ubuntu syntax which woulnt not work for my pipeline cause I intent to stick within the rhel family, will change to run [dnf install ansible-core -y]

ansible/ansible-lint@main
    - switched out action, error code 128[ fatal: not a git repository (or any parent up to mount point /) ], diagosis: going to try arhuman/ansible-static-lint@v0.8.0 - expecting same error
    - same error, belive theres issue finding bare_metal
    -issue is occuring because action doesnt play nice with RHEL family, moving from action to written command. thinking maybe writing actions meant for RHEL family might be helpful towards others dealing with similar issue