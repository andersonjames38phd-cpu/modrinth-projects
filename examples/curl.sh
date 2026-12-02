#!/usr/bin/env bash
# Modrinth Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~modrinth-projects"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Most downloaded Fabric modpacks (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "projectTypes": [
      "modpack"
    ],
    "loaders": [
      "fabric"
    ],
    "maxResults": 100
  }'

# 2. Exact projects (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "projectSlugs": [
      "sodium",
      "iris",
      "fabric-api"
    ]
  }'

# 3. Newest shaders (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "projectTypes": [
      "shader"
    ],
    "sort": "newest",
    "maxResults": 50
  }'
