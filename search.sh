#!/bin/bash

cookie_file="cookies.txt"

while true; do
  echo "⏳ Checking for available appointments..."

  response=$(
    curl -s 'https://fp.trafikverket.se/Boka/occasion-bundles' \
    -X POST -H 'User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:138.0) Gecko/20100101 Firefox/138.0' \
    -H 'Accept: application/json, text/plain, */*' -H 'Accept-Language: en-US,en;q=0.5' \
    -H 'Accept-Encoding: gzip, deflate, br, zstd' -H 'X-Requested-With: XMLHttpRequest' \
    -H 'Content-Type: application/json; charset=utf-8' -H 'Origin: https://fp.trafikverket.se' \
    -H 'DNT: 1' -H 'Sec-GPC: 1' -H 'Connection: keep-alive' -H 'Referer: https://fp.trafikverket.se/Boka/ng/search/PrlLeRerTyrLcC/5/12/0/0' \
    -H 'Sec-Fetch-Dest: empty' -H 'Sec-Fetch-Mode: cors' -H 'Sec-Fetch-Site: same-origin' \
    -H 'Priority: u=0' \
    --data-raw '{.....}' \
    --cookie "$cookie_file" \
    --cookie-jar "$cookie_file"
  )

  echo "⏳ Parsing..."

  matches=$(echo "$response" | jq -r '
    .data.bundles[]?.occasions[]? |
    select(.date | test("^2025-06-(1[1-3]|2[2-9]|30)$")) |
    "📅 \(.date) | ⏰ \(.time) | 📍 \(.locationName)"
  ')

  if [[ -n "$matches" ]]; then
      echo "$matches"
      curl -s -X POST 'https://api.telegram.org/bot<token>/sendMessage' -d chat_id='<id>' -d text="$matches"
  fi

  sleep 30
done
