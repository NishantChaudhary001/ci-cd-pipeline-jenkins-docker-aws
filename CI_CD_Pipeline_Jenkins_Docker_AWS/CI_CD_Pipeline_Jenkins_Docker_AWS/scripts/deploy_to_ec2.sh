#!/usr/bin/env bash
# Usage: ./deploy_to_ec2.sh <ssh_key_file> <ec2_user> <ec2_host> <image_tag>
set -euo pipefail
SSH_KEY_FILE="$1"
EC2_USER="$2"
EC2_HOST="$3"
IMAGE_TAG="$4"

REMOTE_CMD=$(cat <<'REMOTE'
set -e
docker pull ${IMAGE_TAG} || true
# If image isn't in registry, we can build on remote (optional)
# docker build -t ${IMAGE_TAG} /path/to/source
# Stop existing container if running
if docker ps -q --filter "name=ci-demo-app" | grep -q .; then
  docker rm -f ci-demo-app || true
fi
# Run new container
docker run -d --restart unless-stopped -p 3000:3000 --name ci-demo-app ${IMAGE_TAG}
REMOTE
)

# Copy docker image via 'docker save' + 'docker load' could be used for air-gapped; here we assume image is accessible or remote builds are allowed.

ssh -o StrictHostKeyChecking=no -i "${SSH_KEY_FILE}" "${EC2_USER}@${EC2_HOST}" "bash -s" <<EOF
IMAGE_TAG="${IMAGE_TAG}"
${REMOTE_CMD}
EOF
