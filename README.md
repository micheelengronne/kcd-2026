# Spiffe/Spire

Login to the Cluster.

Install spire, spiffe-ssh and its step-ca, kubevirt and a VM with a spire-agent and workloadattestators.
You may need to rerun it twice or thrice to handle CRDs.

```
bash install.sh
```

After 5 minutes, connect by accepting the keys (the VM is slow):

```
bash vm-ssh-without-spiffe.sh
```

Create a spiffe entry for ssh hostkeys inside the VM:

```
bash spire-create-entry.sh
```

Run `/usr/local/sbin/enable-ssh-hostcert.sh` in the VM to generate the keys via Spiffe.

Logout.

Clean `./artifacts/known_hosts_spiffe`.

Add the SSH CA to the known hosts and ssh to the VM (with hostkeys automatically recognised).

```
bash vm-ssh.sh
```

Inside the VM, you can see the hostkeys set in `/etc/ssh/sshd_config.d/50-spiffe-step-ssh.conf`.
