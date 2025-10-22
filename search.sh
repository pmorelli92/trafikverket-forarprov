#!/bin/bash

cookie_file="cookies.txt"

while true; do
  echo "⏳ Checking for available appointments..."

  response=$(
    curl 'https://fp.trafikverket.se/Boka/occasion-bundles' \
  -H 'Accept: application/json, text/plain, */*' \
  -H 'Accept-Language: en-GB,en-US;q=0.9,en;q=0.8' \
  -H 'Connection: keep-alive' \
  -H 'Content-Type: application/json; charset=UTF-8' \
  -b 'FpsPartnerDeviceIdentifier=70AFCDDBBD544430C37379B1E090C7E409B270C939D0677DB98D7E7046D0FA91E6D306B8E26E81A93ECB8819A985F60A1745FDB88CD45A252E0FDE7C3DFC282D7231539D3BA98FD6AB8C718ECF741C5C493E0C06F079D4C031BF4135AF6E69E8AB570A65DDC5A2B4329676DA65338850F9E0BEFF0C2C98120632BC9EE4F04B1D470D1AEFF63405EACA282C12DEEA92EFE86B6F86070F5A442C52ECB0BE6EE516; TrvCookieConsent=functional%3Dtrue%26analytical%3Dtrue; _pk_id.4.825a=ed993aa9a1e0a5ca.1755770875.; NSC_mc-gpsbsqspw-fyu-xfc-iuuq-wt=ffffffff0914196145525d5f4f58455e445a4a423660; ASP.NET_SessionId=3lbkxyffr5axkyhpvifp52m4; _pk_ref.4.825a=%5B%22%22%2C%22%22%2C1761119019%2C%22https%3A%2F%2Fwww.trafikverket.se%2F%22%5D; LoginValid=2025-10-22 11:15; FpsExternalIdentity=FBB48BB5AB34DDED031FB435037D770C3A5BE9C63FE613EAFC33FE655C4408673D97DA6454288B19D43502B5A5D79C050DA71A5E9D7D66A4482024D2CD2B9397171D0589981073D96D252D1CDDA5AFE88A0EE2832A59DBBB469EB4121DAFBA27710109657A9239850BA7DFF2816F38309D0B84CF71509B6D77E5A6507AECF71D699D1D00CEB1C5A6AA5086818212EBE61E216A72215A7C4ADCCB6BF2F559A9D48664C188F0E76A82CD38F35D262BD4293554604273028196D80FDDA13F9304866B8C7CBA30CB639AF27D8E1E1A09BAA9925435C63E701FBE45B7F03419167995FE9B2FBC6E98FC9A4704700F02963F3C2B6C44260B415747273392FFC6F099E06FBBBD906780ABE2CAA606189806EC9D958B3C92E8FA3F7D6B8B0BA9FF25D19F7D242A2E4C1AFB47FCC4761C65A68DF549C3A739E795A8E8221CCDDBFA1F3561992942A1947614375937795EAA0900BB4A07016A54F57BBE5AF31F45C1A5D5B44417515C884582E0302C0F8989F810ED34CB46B1A5CB04054A69F7D96F07DDD0E55DAD2CFCF621A7DF2F586DE4D6E4A3C6DFAA94032F194D06893CA7269A375FF7B174C833E3D5E9FA7CE99DFCF378B3' \
  -H 'Origin: https://fp.trafikverket.se' \
  -H 'Referer: https://fp.trafikverket.se/Boka/ng/search/unEeuNPpLDEArp/5/0/0/0' \
  -H 'Sec-Fetch-Dest: empty' \
  -H 'Sec-Fetch-Mode: cors' \
  -H 'Sec-Fetch-Site: same-origin' \
  -H 'User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36' \
  -H 'X-Requested-With: XMLHttpRequest' \
  -H 'sec-ch-ua: "Google Chrome";v="141", "Not?A_Brand";v="8", "Chromium";v="141"' \
  -H 'sec-ch-ua-mobile: ?0' \
  -H 'sec-ch-ua-platform: "Windows"' \
  --data-raw '{"bookingSession":{"socialSecurityNumber":"19901224-9562","licenceId":5,"bookingModeId":0,"ignoreDebt":false,"ignoreBookingHindrance":false,"examinationTypeId":12,"excludeExaminationCategories":[],"rescheduleTypeId":0,"paymentIsActive":false,"paymentReference":"","paymentUrl":"","searchedMonths":0},"occasionBundleQuery":{"startDate":"2024-06-24T10:58:07.405Z","searchedMonths":0,"locationId":1000337,"nearbyLocationIds":[],"languageId":0,"vehicleTypeId":4,"tachographTypeId":1,"occasionChoiceId":1,"examinationTypeId":12}}'\
    --cookie "$cookie_file" \
    --cookie-jar "$cookie_file"
  )

  echo "⏳ Parsing..."

  matches=$(echo "$response" | jq -r '
    .data.bundles[]?.occasions[]? |
    select(.date | test("^2025-10-(2[4-9]|3[0-1])$|^2025-11-(0[1-9]|10)$")) |
    "📅 \(.date) | ⏰ \(.time) | 📍 \(.locationName)"
  ')

  if [[ -n "$matches" ]]; then
      echo "$matches"
      curl -s -X POST 'https://api.telegram.org/bot<7955073118:AAGAshYTiUCSfAR5_1i_cG4OOhSlGHyjaoc>/sendMessage' -d chat_id='<6802413004>' -d text="$matches"
  fi

  sleep 30
done
