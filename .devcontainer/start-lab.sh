#!/usr/bin/env bash
# Starts the Splunk Lab inside a GitHub Codespace.
#
# This is the lab's normal "docker run" command with one extra volume:
# codespaces_proxy, a small Splunk app that makes Splunk Web work behind the
# Codespaces port forwarder (see codespaces_proxy/default/web.conf).
#
#   bash .devcontainer/start-lab.sh          start the lab
#   bash .devcontainer/start-lab.sh --info   only print the instructions
set -euo pipefail

IMAGE="ghcr.io/codepath/opencyber-splunk-lab:latest"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -n "${CODESPACE_NAME:-}" ]; then
    URL="https://${CODESPACE_NAME}-8000.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-app.github.dev}"
else
    URL="http://localhost:8000"
fi

RUN=(docker run --rm -it -p 8000:8000
     -v splunk-lab-data:/opt/splunk/var
     -v splunk-lab-users:/opt/splunk/etc/users
     -v splunk-lab-search:/opt/splunk/etc/apps/search/local
     -v "$HERE/codespaces_proxy:/opt/splunk/etc/apps/codespaces_proxy:ro"
     --platform linux/amd64 "$IMAGE")

echo
echo "Splunk Lab in GitHub Codespaces"
echo
echo "  1. Start the lab in this terminal:"
echo "       bash .devcontainer/start-lab.sh"
echo "     It runs this command:"
echo "       ${RUN[*]}"
echo "  2. Type y and press Enter when the lab asks if you are ready."
echo "  3. Wait for the \"Splunk is ready!\" message. The first start takes about 2 minutes. Later starts take 60 to 90 seconds."
echo "  4. Open Splunk Web at this address, not at localhost:"
echo "       $URL"
echo "     You can also open it from the Ports tab: find \"Splunk Web (8000)\" and click the globe icon."
echo "  5. Log in with username admin and password codepath."
echo
echo "Keep this terminal open while you work. Closing it stops Splunk."
echo

if [ "${1:-}" = "--info" ]; then
    exit 0
fi

exec "${RUN[@]}"
