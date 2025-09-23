#!/bin/bash

# Wrapper script to start both imgproxy and caddy on the same container

# Start imgproxy in background
imgproxy &

# Start caddy also in background
caddy run --config /etc/caddy/Caddyfile --adapter caddyfile &

# Wait for any process to exit
wait -n

# Exit with status of process that exited first
exit $?
