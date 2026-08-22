#!/usr/bin/env python3
import json
import sqlite3
import time
import os

DB_PATH = "telemetry_3030.db"
OUTPUT_JSON = "telemetry_report.json"

def generate_report():
    if not os.path.exists(DB_PATH):
        print(f"[-] Database {DB_PATH} not found.")
        return

    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    cursor = conn.cursor()
    
    cursor.execute("SELECT id, timestamp, root_type, payload FROM capsule_nodes ORDER BY timestamp DESC")
    rows = [dict(row) for row in cursor.fetchall()]
    conn.close()

    report = {
        "node_origin": "SUPRANODE00",
        "generated_at": int(time.time()),
        "total_nodes": len(rows),
        "telemetry_records": rows
    }

    with open(OUTPUT_JSON, "w") as f:
        json.dump(report, f, indent=4)
    
    print(f"[+] Telemetry report successfully exported to {OUTPUT_JSON} ({len(rows)} records captured).")

if __name__ == "__main__":
    generate_report()
