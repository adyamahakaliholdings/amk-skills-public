#!/bin/bash
# bash run.sh [check]   run on the Pi: sends on-mac.sh to the Mac
b=$(base64 -w0 "$(dirname "$0")/on-mac.sh"); exec python3 ~/agent/mesh_cli.py sh --timeout 55 my-mac "echo $b | base64 -d > /tmp/mac-save.sh; bash /tmp/mac-save.sh $1"
