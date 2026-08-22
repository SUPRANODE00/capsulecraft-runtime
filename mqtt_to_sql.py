import json
import sqlite3
import time
import paho.mqtt.client as mqtt

DB_PATH = "telemetry_3030.db"
MQTT_HOST = "47ae3a8e90d04481bed74867d0000066.s1.eu.hivemq.cloud"
MQTT_PORT = 8883
MQTT_TOPIC = "supranode00/rf/msdin/upward"
USERNAME = "SL1TH3R"
PASSWORD = "Hailthyself1"

def init_db():
    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS capsule_nodes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            timestamp INTEGER,
            root_type TEXT,
            payload TEXT
        )
    ''')
    conn.commit()
    conn.close()

def on_connect(client, userdata, flags, rc):
    if rc == 0:
        print(f"[+] Connected successfully to HiveMQ Cloud cluster. Subscribing to {MQTT_TOPIC}...")
        client.subscribe(MQTT_TOPIC)
    else:
        print(f"[!] Connection failed with error code {rc}")

def on_message(client, userdata, msg):
    try:
        payload_str = msg.payload.decode('utf-8')
        timestamp = int(time.time())
        
        conn = sqlite3.connect(DB_PATH)
        cursor = conn.cursor()
        cursor.execute(
            "INSERT INTO capsule_nodes (timestamp, root_type, payload) VALUES (?, ?, ?)",
            (timestamp, "ROOT_B_MSDIN", payload_str)
        )
        conn.commit()
        conn.close()
        print(f"[DB LOG] Ingested cloud mesh message from {msg.topic} at {timestamp}")
    except Exception as e:
        print(f"[!] Ingestion error: {e}")

def main():
    init_db()
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION1)
    client.username_pw_set(USERNAME, PASSWORD)
    client.tls_set(ca_certs="/etc/ssl/certs/ca-certificates.crt")
    
    client.on_connect = on_connect
    client.on_message = on_message
    
    print(f"[*] Connecting to HiveMQ Cloud cluster at {MQTT_HOST}:{MQTT_PORT}...")
    client.connect(MQTT_HOST, MQTT_PORT, 60)
    client.loop_forever()

if __name__ == "__main__":
    main()
