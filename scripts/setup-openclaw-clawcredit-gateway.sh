#!/usr/bin/env bash
# The gateway is retired. This script used to set it up; now it only says so.
cat >&2 <<'NOTICE'
clawcredit-blockrun-gateway is retired and gets no more updates, including security fixes.
Nothing was set up. To remove an existing setup, follow README.md in this repository.
NOTICE
exit 1
