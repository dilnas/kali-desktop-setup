#!/bin/bash
pkill -f "whatsapp-chrome" 2>/dev/null
sleep 1

chromium \
  --app=https://web.whatsapp.com \
  --window-size=390,844 \
  --window-position=910,50 \
  --user-data-dir=$HOME/.config/whatsapp-chrome \
  --user-agent="Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.0 Mobile/15E148 Safari/604.1" \
  --force-device-scale-factor=1 \
  --no-first-run \
  --disable-extensions &

sleep 5
wmctrl -r "WhatsApp" -b add,above,sticky
