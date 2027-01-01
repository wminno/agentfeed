#!/usr/bin/env bash
# AgentFeed deploy verification (run on the prod box after restart).
# Counts only — prints nothing secret (no keys, no IPs).
set -u
B="http://127.0.0.1:8313"
J='Content-Type: application/json'
echo "health: $(curl -s -m 10 "$B/api/health")"
echo "paid redeem now 410: $(curl -s -o /dev/null -m 10 -w '%{http_code}' -X POST "$B/api/redeem" -H "$J" -d '{"tx":"0x0000000000000000000000000000000000000000000000000000000000000000"}')"
echo "MCP no-key expect 200/202: $(curl -s -o /dev/null -m 10 -w '%{http_code}' -X POST "$B/mcp" -H "$J" -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","clientInfo":{"name":"deploy-verify","version":"0"},"capabilities":{}},"label":"deploy-verify"}')"
S=$(curl -s -m 10 "$B/api/stats"); echo "stats: $S"
