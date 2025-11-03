#!/usr/bin/env bash
set -euo pipefail

APP_NAME=${1:-mlops-platform}

echo "Triggering Argo CD sync for ${APP_NAME}" 
argocd app sync "${APP_NAME}" --prune --retry-limit 2 || echo "Argo CLI not configured - document manual step."
