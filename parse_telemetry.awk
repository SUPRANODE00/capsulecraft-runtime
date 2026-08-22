BEGIN {
    print "=== SUPRANODE00 TELEMETRY PARSER ==="
}
/identifier/ {
    gsub(/"|,/, "", $2)
    print "[*] Node Identifier : " $2
}
/tier/ {
    gsub(/"|,/, "", $2)
    print "[*] Operational Tier: " $2
}
/status/ {
    gsub(/"|,/, "", $2)
    print "[+] Status Metric   : " $2
}
END {
    print "===================================="
}
