#!/usr/bin/env bash
# SUPRANODE00 - RF & MQTT Over-the-Air Telemetry Publisher

MANIFEST_PATH="$HOME/capsulecraft/runtime/msdin_converted.json"
MQTT_TOPIC="supranode00/rf/msdin/upward"

if [ ! -f "$MANIFEST_PATH" ]; then
    echo "[!] Manifest not found at $MANIFEST_PATH. Run conversion first."
    exit 1
fi

# Extract electronegative payload and web URL
PAYLOAD=$(cat "$MANIFEST_PATH")

echo "=== INITIATING OVER-THE-AIR RF BROADCAST ==="
echo "[*] Target Topic : $MQTT_TOPIC"
echo "[*] Payload Data : $PAYLOAD"

# Publish via Mosquitto client to local broker
if command -v mosquitto_pub &> /dev/null; then
    mosquitto_pub -h localhost -p 1883 -t "$MQTT_TOPIC" -m "$PAYLOAD"
    echo "[+] RF Telemetry broadcast successfully dispatched over Mosquitto mesh."
else
    echo "[!] mosquitto_pub utility not found. Verify active Mosquitto service installation."
fi
