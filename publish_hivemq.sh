#!/usr/bin/env bash
# SUPRANODE00 - HiveMQ Cloud TLS Telemetry Publisher

BROKER_HOST="47ae3a8e90d04481bed74867d0000066.s1.eu.hivemq.cloud"
BROKER_PORT=8883
MQTT_TOPIC="supranode00/rf/msdin/upward"
USERNAME="SL1TH3R"
PASSWORD="Hailthyself1"

MANIFEST_PATH="$HOME/capsulecraft/runtime/msdin_converted.json"

if [ ! -f "$MANIFEST_PATH" ]; then
    echo "[!] Manifest not found at $MANIFEST_PATH. Run conversion first."
    exit 1
fi

PAYLOAD=$(cat "$MANIFEST_PATH")

echo "=== INITIATING HIVEMQ CLOUD TLS DISPATCH ==="
echo "[*] Target Host  : $BROKER_HOST:$BROKER_PORT"
echo "[*] Target Topic : $MQTT_TOPIC"

if command -v mosquitto_pub &> /dev/null; then
    mosquitto_pub \
        -h "$BROKER_HOST" \
        -p "$BROKER_PORT" \
        -u "$USERNAME" \
        -P "$PASSWORD" \
        --cafile /etc/ssl/certs/ca-certificates.crt \
        -t "$MQTT_TOPIC" \
        -m "$PAYLOAD"
    echo "[+] Telemetry successfully dispatched to HiveMQ Cloud mesh."
else
    echo "[!] mosquitto_pub utility not found."
fi
