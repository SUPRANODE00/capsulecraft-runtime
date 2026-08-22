.PHONY: all export parse sync clean

all: export parse sync

export:
	@python3 export_telemetry_stream.py

parse:
	@python3 parse_telemetry.py

sync:
	@git add telemetry_report.json
	@git commit -m "sync: automated telemetry update $(shell date +'%Y-%m-%d %H:%M:%S')" || echo "[*] No changes to commit."
	@git push origin main || git push origin master || echo "[!] Push skipped or branch not set."
	@echo "[+] Git sync routine completed."

clean:
	@rm -f telemetry_report.json telemetry_3030.db
	@echo "[+] Runtime environment cleaned."
