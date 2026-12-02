#!/bin/bash

virtctl ssh cloud@vm/spire-vm -n default -i ./artifacts/id_ed25519 \
  --local-ssh-opts="-o UserKnownHostsFile=./artifacts/known_hosts_spiffe"
