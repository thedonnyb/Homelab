# Homelab
All modifications to my homelab 

- [ ] build ci/ cd pipeline. dont worry about making a rocky runner just have it install podman
- [ ] open micorsoft 365 business
- [ ] download azure
- [ ] onboard 3 charcters from spongebob
- [ ] download windows 11 & use for Vm
- [ ] 

ci cd pipeline should 
    download podman
    copy containers to user daemon
    start container using csv script
    push to homelab and restart

    matterrmost issue
- container starting before postgres
- container had incorrect info for postgres account

sonarr issue
- service not stopped on previous accout, using port i needed
- also happened to flaresolverr


removing :z from all container volumes
trieed diagnosing why server would end up in a podman lock, contributiung to long running actions and timeouts and failed containers
- decieded to manually set selinux on the server for /srv/Pirate/data in hopes it reduces time spent trying to start container

FlareSolverr start timeout raised to 10 minutes. You haven't said where you changed it, so I can't give you the undo yet. ⚠️ If it was on the host, the next push will overwrite it, because the repo says 300.
Created ~/vaultwarden-backup-2026-12-20.tar. Undo: rm the file.
Stopped the vaultwarden container under don. Undo: podman start vaultwarden.
Created ~/vaultwarden-clean-2026-12-20.tar. Undo: rm the file.
Copied the tar to /home/deploy/. Undo: sudo rm /home/deploy/vaultwarden-clean-*.tar.
Deleted ~deploy/mm-cert-bot/caddy/conf/Caddyfile. This can't be undone.
Deleted caddy.container and its config and data folders, and ran daemon-reload. This can't be undone.
Removed :U from seerr.container on the host. ⚠️ The next push will put it back unless you fix the repo too.
Added the SELinux rule for /srv/Pirate/data(/.*)? and confirmed all 9,203 files are labeled container_file_t:s0. Undo: sudo semanage fcontext -d '/srv/Pirate/data(/.*)?', then sudo restorecon -RFv /srv/Pirate/data.
Rebooted the server. No undo needed.
Ran podman system renumber as deploy, and Podman works again. No undo.
Stopped all of deploy's services. Undo: systemctl --user start with the same list.
Moved the broken Quadlet to ~/vaultwarden.container.broken. Undo: move it back. It's safe to delete now.
Deleted the empty vaultwarden volume, recreated it, fixed the tar's owner with chown deploy:deploy, and imported your real data. Undo: podman volume rm vaultwarden. The tars stay as backups.


created terraform branch

had issues with testing playing in github actions, want to expand devops so I will be creating an aws instance using terraform, to then test the playbook , destrop and send to cd pipeline

running into error with https://galaxy.ansible.com/ , website has been down since Dec 26th. Options presented to me were either 
- replace 'ansible-core' pkg with 'ansible'
- use full github pkg url

since im not well versed in github pkg urls
im removing ansible/ansible-lint for right now,
replacing with direct pip installation and a simple syntax check.
i understand im losing some of the utilization right now, but as long as the essentails, I will continue 


created and tested monitor.yml, error occured due to user and directories not existing
solution, copy items frkm bare_metal.yaml over
considering creating a skeleton server pipeline since ansible utilizeis idempotency 
i know already existing items will not be duplicated, howver curious if it will restart containers

since previous server had created connection to github, had to delete all values inside KNOWN_HOSTS and SSH_KEY
ended up confusing myself try