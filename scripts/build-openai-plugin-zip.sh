#!/usr/bin/env bash
# Builds dist/flask-openai-plugin.zip, the package to upload in OpenAI's plugin
# portal (ChatGPT and Codex). The skill, the MCP server definition, the icon and the
# version come from plugins/flask-video, so both plugins ship the same thing. Only
# the listing text (openai/plugin.json) and the sign-in settings below are OpenAI's own.
# Needs bash, python3 and zip.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin="$root/plugins/flask-video"
out="$root/dist/flask-openai-plugin.zip"

stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

mkdir -p "$stage/.codex-plugin" "$stage/assets" "$stage/skills" "$root/dist"
cp -R "$plugin/skills/video-feedback" "$stage/skills/"
cp "$plugin/LICENSE" "$stage/"
cp "$plugin/.claude-plugin/icon.png" "$stage/assets/icon.png"

# Stamp the Claude plugin's version, add the sign-in settings OpenAI wants in the ZIP,
# and stop on what its portal would refuse:
# https://developers.openai.com/plugins/deploy/submission
python3 - "$root/openai/plugin.json" "$plugin/.claude-plugin/plugin.json" \
  "$plugin/.mcp.json" "$stage" <<'PY'
import json
import sys

listing, claude, mcp, stage = sys.argv[1:]
manifest = json.load(open(listing, encoding="utf-8"))
manifest["version"] = json.load(open(claude, encoding="utf-8"))["version"]
ui = manifest["interface"]

limits = {"displayName": 30, "shortDescription": 30, "longDescription": 4000}
for field, limit in limits.items():
    if not 0 < len(ui[field]) <= limit:
        sys.exit(f"interface.{field} must be 1 to {limit} characters, is {len(ui[field])}")
if len(ui["defaultPrompt"]) > 3 or any(len(p) > 128 for p in ui["defaultPrompt"]):
    sys.exit("interface.defaultPrompt takes up to 3 prompts of 128 characters")

url = json.load(open(mcp, encoding="utf-8"))["mcpServers"]["flask"]["url"]
if url != "https://api.flask.do/api/mcp/mcp":
    sys.exit(f"unexpected MCP endpoint: {url}")

# From https://api.flask.do/.well-known/oauth-authorization-server
auth = {
    "type": "oauth",
    "authorizationUrl": "https://api.flask.do/api/mcp/authorize",
    "tokenUrl": "https://api.flask.do/api/mcp/token",
    "registrationUrl": "https://api.flask.do/api/mcp/register",
    "client": {"mode": "dcr"},
}
server = {"url": url, "extensions": {"com.openai": {"auth": auth}}}

for path, data in {
    ".codex-plugin/plugin.json": manifest,
    ".mcp.json": {"mcpServers": {"flask": server}},
}.items():
    with open(f"{stage}/{path}", "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
        f.write("\n")
PY

rm -f "$out"
(cd "$stage" && zip -qrX "$out" . -x '*.DS_Store')
echo "Built $out"
unzip -Z1 "$out"
