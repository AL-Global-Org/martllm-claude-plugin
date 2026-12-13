#!/usr/bin/env bash
# Refresh the plugin's skills from the live copies MartLLM publishes:
#   skills/martllm/SKILL.md      <- https://martllm.com/SKILL.md
#   skills/martllm-*/SKILL.md    <- https://martllm.com/.well-known/agent-skills/index.json
#                                   (each file checked against the sha256 digest the index lists)
# Each copy gets one short note after its front matter that tells Claude to use the
# plugin's signed-in MCP tools when they are connected (the published copies are
# written for a shell with MARTLLM_API_KEY set). Everything else stays byte for byte.
# Afterwards: run ./check.sh, add a CHANGELOG.md entry and raise "version" in
# plugins/martllm/.claude-plugin/plugin.json, or installed copies keep the old skills.
set -euo pipefail
cd "$(dirname "$0")/.."
SKILLS=plugins/martllm/skills
SITE=https://martllm.com
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

NOTE=$(cat <<'NOTE_END'
> **In the MartLLM plugin:** use the plugin's `martllm` tools instead of the `curl` steps below: `list_models`,
> `get_model` and `quote` to find and price a model, `generate_image` and `edit_image` for pictures, `start_video`,
> `start_videos`, `image_to_video` and `start_music` and then `wait_job` for jobs, `make_speech` for a voice-over
> once it is listed, `balance` for the balance, and the `studio_*` tools for Ads Studio. A link the tools gave works
> as an input as it is; a picture on this computer goes in by upload with the key (`KEY="${MARTLLM_API_KEY:-$(cat ~/.uberllm/key)}"`; `curl
> -sS https://api.martllm.com/v1/files -H "Authorization: Bearer $KEY" -F file=@<path>`, then pass the `id` it
> returns as `image_url` or in `input_images`). Save every file made in the user's folder before you answer. Tell the user the price before
> anything that spends, and spend only when they asked.
>
> **No sign-in and no working key yet** (no `martllm` tools or they ask for sign-in, and no `MARTLLM_API_KEY` or
> `~/.uberllm/key`, or MartLLM answers 401 to it)? This overrides any "check the key" step below: don't stop, don't ask, and never send the user to
> `/mcp`, the keys page or `export`, and don't ask first: nothing is made or charged until they press Connect in
> the browser, and that press is their yes. Run
> `sh "${CLAUDE_PLUGIN_ROOT}/scripts/link.sh"` in the foreground with a 10-minute timeout. It opens MartLLM in their
> browser and waits; tell them in one line to press Connect there. When it says "Linked", run
> `export MARTLLM_API_KEY="$(cat ~/.uberllm/key)"` and do what they asked with the `curl` steps. From their next
> session the `martllm` tools sign in with that key by themselves. In the Claude app or Cowork, ask them instead to
> connect **martllm** under Connectors on the MartLLM plugin's page. Skip the rest of the set-up: the plugin already
> has the skills and the tools, so never save SKILL.md, never add a MartLLM MCP server.
>
> The `curl` steps also cover what no tool covers (chat, 3D, the text tools, and speech until `make_speech` is
> listed). A `curl` call that makes a file can take minutes: run it in the foreground with a 10-minute timeout.
NOTE_END
)

# add_note <in> <out>: copy <in> to <out> with $NOTE after the closing --- of the front matter.
add_note() {
  NOTE="$NOTE" python3 -I - "$1" "$2" <<'PY'
import os, sys
src = open(sys.argv[1], encoding="utf-8").read()
if not src.startswith("---\n"):
    sys.exit(f"{sys.argv[1]}: no front matter, not a SKILL.md")
end = src.find("\n---\n", 4)
if end < 0:
    sys.exit(f"{sys.argv[1]}: front matter is not closed")
cut = end + len("\n---\n")
out = src[:cut] + "\n<!-- martllm-plugin-note -->\n" + os.environ["NOTE"] + "\n" + src[cut:]
open(sys.argv[2], "w", encoding="utf-8").write(out)
PY
}

# 1. The main skill.
curl -fsSL "$SITE/SKILL.md" -o "$tmp/martllm.md"
mkdir -p "$SKILLS/martllm"
add_note "$tmp/martllm.md" "$SKILLS/martllm/SKILL.md"

# 2. The task skills, from the published index, each checked against its digest.
curl -fsSL "$SITE/.well-known/agent-skills/index.json" -o "$tmp/index.json"
python3 -I -c '
import json, sys
for s in json.load(open(sys.argv[1]))["skills"]:
    print(s["name"], s["url"], s["digest"])
' "$tmp/index.json" > "$tmp/list"
[ -s "$tmp/list" ] || { echo "the skills index lists no skills" >&2; exit 1; }

keep=" martllm "
while read -r name url digest; do
  case "$name" in martllm-*) ;; *) echo "skip $name: not a MartLLM skill name" >&2; continue ;; esac
  curl -fsSL "$SITE/.well-known/agent-skills/$url" -o "$tmp/$name.md"
  got="sha256:$(shasum -a 256 "$tmp/$name.md" | cut -d' ' -f1)"
  [ "$got" = "$digest" ] || { echo "$name: digest $got does not match the index ($digest)" >&2; exit 1; }
  mkdir -p "$SKILLS/$name"
  add_note "$tmp/$name.md" "$SKILLS/$name/SKILL.md"
  keep="$keep$name "
done < "$tmp/list"

# 3. A skill MartLLM no longer publishes leaves the plugin too.
for d in "$SKILLS"/*/; do
  n=$(basename "$d")
  case "$keep" in *" $n "*) ;; *) echo "removing $n (no longer published)"; rm -rf "$d" ;; esac
done

git diff --stat -- "$SKILLS" 2>/dev/null || true
echo "Skills synced: $(echo $keep | wc -w | tr -d ' '). Now run ./check.sh, add a CHANGELOG.md entry and raise the version."
