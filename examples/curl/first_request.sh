#!/usr/bin/env bash
# Open roofing tenders in Ukraine. The key is read from RADAR_API_KEY.
curl -H "Authorization: Bearer $RADAR_API_KEY" \
  "https://metadani.com/v1/data/tenders?cpv=4526&country=UA&limit=100"
