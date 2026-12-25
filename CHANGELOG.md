# Changelog

Every release of the MartLLM plugin. The newest is first; its number is `version` in
`plugins/martllm/.claude-plugin/plugin.json`.

## 1.2.4 (2026-12-25)

- MartLLM no longer sells Claude models or OpenAI's GPT chat models, so nothing here names them as a choice.
- The skill sets every Claude Code model variable, so no request asks for a model that is not sold.

## 1.2.3 (2026-12-17)

- Keys that start with `mart_` work as well as keys that start with `ull_`.
- The skills link a key for you in the browser when there is none, and the add-credit links open the right screen.
- The skill says that checking on a job has its own, wider request limit.

## 1.2.2 (2026-12-14)

- The repository moved to https://github.com/AL-Global-Org/martllm-claude-plugin (old links redirect). Install lines
  and links point there.

## 1.2.1 (2026-12-13)

- Voice-overs use the `make_speech` tool, and a picture on your computer goes in with `upload_link` (no key
  needed), now that both are live. The skills say so instead of "once it is listed".

## 1.2.0 (2026-12-13)

- **One line to install, nothing to set up.** `claude plugin install martllm --marketplace
  AL-Global-Org/martllm-claude-plugin`, then ask. No `/mcp` step: if MartLLM is already set up on this computer
  (`~/.uberllm/key`, from SKILL.md, `npx martllm init` or another MartLLM plugin), the `martllm` tools use that key
  by themselves (`scripts/key-header.sh`, Claude Code's `headersHelper`); a key MartLLM refuses is skipped. With no
  key, Claude opens MartLLM in the browser the first time it needs your account and you press **Connect**
  (`scripts/link.sh`); from the next session the tools sign in with that key. `/mcp` still works.
- **One skill per task.** Besides the `martllm` skill, the plugin now carries MartLLM's ten task skills:
  pictures (`martllm-generate-image`, `martllm-edit-image`), video, music, speech, 3D, video ads
  (`martllm-ads-studio`), chat, the text tools (captions, reading a picture, transcripts) and
  `martllm-pick-model` (find a model and its price). Claude loads only the one a request needs.
- **Signed-in tools first.** Each skill now opens with a short note: when you have signed in, Claude uses the
  plugin's MartLLM tools instead of asking for an API key, and never adds a second MartLLM server. A picture
  on your computer is uploaded once and passed to the tools, and every file made is saved in your folder.
- **`/martllm:balance`** shows what you can spend, what is held for running jobs and what you made this week.
- The `martllm` skill is the current https://martllm.com/SKILL.md: Ads Studio, Facebook ads, the account
  limits and the card top-up fee by rank.
- Works the same in Cowork and the Claude app: add this repository as a marketplace on the plugins page.
- `plugin.json` lists the hosts the plugin reaches (`network`), and its links point at the plugin guide.
- `check.sh` runs Claude Code's validator, the Anthropic directory's file rules, the word rules and a live
  check of both MCP servers. `scripts/sync-skill.sh` refreshes every skill from martllm.com and checks each
  file against its published sha256.
- The logo (`plugins/martllm/assets/logo.png`) is in the repository; 1.0.0 named it without shipping it.

## 1.1.0 (2026-12-03)

- The `martllm` skill knows `start_videos` (up to 20 videos in one call), `image_to_video`, and `wait_job`
  with several `job_ids`, and that a running job says how long it usually takes.

## 1.0.0 (2026-11-30)

- First release: the `martllm` MCP server (sign in in the browser, no key to copy), the keyless
  `martllm-prices` server, and the `martllm` skill.
