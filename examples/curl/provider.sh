#!/usr/bin/env bash
# NPI Provider API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./provider.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/npi/provider" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=1154392231
