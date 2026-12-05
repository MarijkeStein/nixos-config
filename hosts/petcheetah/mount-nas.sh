#!/usr/bin/env bash

set -euxo pipefail

sudo mount -t nfs -o nolock 192.168.0.250:/Backup /pub


# EOF
