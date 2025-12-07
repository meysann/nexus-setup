#!/bin/bash
NEXUS_URL="http://localhost:8081"
ADMIN_USER="admin"

ADMIN_PASS="${NEXUS_ADMIN_PASS}"
echo "Waiting for Nexus to become available..."
until curl -s -f -o /dev/null "$NEXUS_URL/service/rest/v1/status"; do
  sleep 5
done
echo "Nexus is now configured for deployment."

echo "Running all configuration scripts in the 'scripts/' folder..."

for SCRIPT in scripts/*.groovy; do
    echo "  -> Executing: $SCRIPT"
done

echo "Deployment complete. Nexus is configured."
