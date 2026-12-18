#!/usr/bin/env bash
# AutoTrader.ca Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/autotraderca/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.autotrader.ca/offers/subaru-wrx-2017-subaru-wrx-awd-2-0l-turbocharged-boxer-engine-pure-driving-thrill-gasoline-grey-cat_ma67gr202628va3799mt14974-675f890e-065b-4135-9899-e2e0991a6fa1
