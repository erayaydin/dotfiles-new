#!/bin/sh
set -eu
systemctl --user enable --now ssh-agent.socket
