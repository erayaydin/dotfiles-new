#!/bin/sh
set -eu
systemctl --user enable --now protonmail-bridge.service
