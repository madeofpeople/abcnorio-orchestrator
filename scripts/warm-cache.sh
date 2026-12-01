#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-}"

if [[ -z "${HOST}" ]]; then
    echo "Missing host for cache warm." >&2
    exit 1
fi

URLS=(
    "${HOST}/events/listing?date-filter=ongoing-and-upcoming&order=desc"
    "${HOST}/events/listing?date-filter=ongoing-and-upcoming&order=asc"
    "${HOST}/events/listing?date-filter=past&order=desc"
    "${HOST}/events/listing?date-filter=upcoming&order=desc"
    "${HOST}/events/listing?date-filter=&event-types=&collective-associations=punk-hardcore-collective&order=desc"
    "${HOST}/events/listing?date-filter=&event-types=&collective-associations=visual-arts-collective&order=desc"
    "${HOST}/events/listing?date-filter=&event-types=&collective-associations=zine-library-collective&order=desc"
    "${HOST}/events/listing?date-filter=&event-types=&collective-associations=darkroom-collective&order=desc"
    "${HOST}/events/listing?date-filter=&event-types=&collective-associations=silkscreen-printshop&order=desc"
    "${HOST}/events/listing?date-filter=&event-types=&collective-associations=computer-center&order=desc"
    "${HOST}/search/api?q=show"
    "${HOST}/search/api?q=exhibit"
    "${HOST}/search/api?q=punk"
)

echo "Warming release cache: $HOST"

for url in "${URLS[@]}"; do
    status=$(curl -sf -o /dev/null -w "%{http_code}" \
        -H "HX-Request: true" \
        -H "HX-Target: event-listing" \
        "$url" 2>/dev/null || echo "ERR")
    echo "  $status  $url"
done

echo "Cache warm done."
