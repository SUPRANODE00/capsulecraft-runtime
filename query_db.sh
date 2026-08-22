#!/usr/bin/env bash
# SUPRANODE00 - Telemetry DB Query Utility (Direct Argument Mode)
DB_PATH="$HOME/capsulecraft/runtime/telemetry_3030.db"

if [ ! -f "$DB_PATH" ]; then
    echo "[!] Database not found at $DB_PATH. Run the stable daemon first."
    exit 1
fi

ACTION="${1:-last}"

case "$ACTION" in
    last)
        echo "=== LAST 10 TELEMETRY ENTRIES ==="
        sqlite3 -header -column "$DB_PATH" "SELECT id, datetime(timestamp, 'unixepoch') AS time, root_type, payload FROM capsule_nodes ORDER BY id DESC LIMIT 10;"
        ;;
    filter)
        RTYPE="${2:-ROOT_A}"
        echo "=== FILTERED ENTRIES: $RTYPE ==="
        sqlite3 -header -column "$DB_PATH" "SELECT id, datetime(timestamp, 'unixepoch') AS time, root_type, payload FROM capsule_nodes WHERE root_type='$RTYPE' ORDER BY id DESC LIMIT 15;"
        ;;
    count)
        echo "=== TOTAL PAYLOAD COUNTS ==="
        sqlite3 -header -column "$DB_PATH" "SELECT root_type, count(*) as total FROM capsule_nodes GROUP BY root_type;"
        ;;
    *)
        echo "Usage: ./query_db.sh [last|filter|count] [ROOT_A|ROOT_B|HEARTBEAT]"
        ;;
esac
