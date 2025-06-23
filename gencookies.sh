#!/bin/bash

COOKIE_STRING="$1"
DOMAIN=".trafikverket.se"
PATH="/"
SECURE="FALSE"
EXPIRY=0

# Remove the leading "Cookie: " if present
COOKIE_STRING="${COOKIE_STRING#Cookie: }"

# Prepare output file
OUTPUT="cookies.txt"
> "$OUTPUT"

# Split cookies by semicolon
IFS=';' read -ra COOKIE_PAIRS <<< "$COOKIE_STRING"

for cookie in "${COOKIE_PAIRS[@]}"; do
    # Trim leading/trailing whitespace (bash native)
    cookie="${cookie#"${cookie%%[![:space:]]*}"}"
    cookie="${cookie%"${cookie##*[![:space:]]}"}"

    # Split key=value
    IFS='=' read -r key value <<< "$cookie"

    # If value contains '=', re-extract full value
    if [[ "$cookie" == *"="* ]]; then
        value="${cookie#*=}"
    else
        value=""
    fi

    if [[ -z "$key" ]]; then
        continue
    fi

    echo -e "${DOMAIN}\tTRUE\t${PATH}\t${SECURE}\t${EXPIRY}\t${key}\t${value}" >> "$OUTPUT"
done

echo "Cookies written to $OUTPUT"
