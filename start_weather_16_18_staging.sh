#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PATH="${HOME}/.local/share/fnm/aliases/default/bin:${HOME}/.local/bin:${PATH}"
export WEATHER_OUTPUT_ROOT=/data/weather_vis
export WEATHER_PRODUCTS_ROOT=/data/weather_vis/products
export WEATHER_COLD_ROOT=

test -f "${PROJECT_ROOT}/vis_web/dist/index.html"
test -f "${WEATHER_OUTPUT_ROOT}/push/vapid_keys.json"
test -w "${WEATHER_OUTPUT_ROOT}"

cd "${PROJECT_ROOT}"
pm2 startOrReload ecosystem.weather-16-18.staging.config.js --update-env
pm2 save
pm2 status weather-draw-schedule weather-trough weather-situation-maps weather-push-server
