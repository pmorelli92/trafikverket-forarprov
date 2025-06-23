# Trafikverket Förarprov

This repository contains scripts to find a sooner booking for your swedish driving test. It requires some initial manual steps which I will detail below.

Beware that the first time you book the test you will find suitable slots but if you fail more and more, it will be harder to book a slot in the 4 months lifespan of the theory exam; so you might not brute-force your way out of it.

This script will check for appointments every 30 seconds and uses Telegram's API to send a message to oneself when a booking appointment is available.

The intended usage is for you to find quickly if there is an appointment that got cancelled by some other person and try to snatch it as soon as possible. Therefore, first take the soonest spot you can find manually, and then start running this script as you can change appointments free of charge.

## Setup Telegram bot

Once in the Telegram app on your phone, search for the user `@botfather` and start a conversation sending the message `/newbot`. Continue indicating some name and unique id for your bot and you will see the bot's token after the setup has been done. Save it into a secure place.

Start a conversation with `@userinfobot` and send the message `/start`. You will receive an `Id` back.

Open the `search.sh` file. In the line 32 you will see a curl to the Telegram API where you will replace with the bot's token and the id obtained before.

Example:

```
curl -s -X POST 'https://api.telegram.org/bot<token>/sendMessage' -d chat_id='<id>' -d text="$matches"
```

## Filter your desired slots

On the `search.sh` file you can see on line 26 there is a `jq` filter for the available slots. In the file you can see that I am alerting whenever there is an slot for:

- 2025-06-11 to 2025-06-13
- 2025-06-22 to 2025-06-29
- 2025-06-30

You can customise this for what is suitable.

## Login to Trafikverket

The script always refreshes the cookies so it will be able to run for days without issue, but the first time you run it (or when running after a pause) you need to login to Trafikverket and to the first request yourself.

1. Open the developer tools and check the `ocassion-bundle` request.
2. Copy the `cURL` of the request and paste it on the script (replace line 9 to 17).
3. The `--data-raw` is redacted in this repository as that contains your person number but make sure yours is complete.
4. The cookies **should not be pasted** on the script. Make sure to keep the:

```
--cookie "$cookie_file" \
--cookie-jar "$cookie_file"
```

## Generate cookies

1. Open the developer tools and check the `ocassion-bundle` request.
2. Copy the request headers of the request and get the **value** of the header Cookie as a single line string.
3. Execute the `gencookies.sh`.
4. This will put your cookies in the `cookies.txt` that will be used for the `search.sh`.

Example:

```
./gencookies.sh "TrvCookieConsent=functional%3Dtrue%26analytical%3Dtrue; LoginValid=2025-06-11 09:50;etc......
```

## Execute the script

```
./search.sh
```
