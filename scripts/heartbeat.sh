#!/bin/bash
# writes a line to the log every 30 seconds so you can see it's alive
while true; do
  echo "heartbeat: still alive"
  sleep 30
done
