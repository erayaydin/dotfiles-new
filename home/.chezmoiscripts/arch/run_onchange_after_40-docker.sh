#!/bin/sh
set -eu
systemctl --user enable --now docker.socket docker.service
