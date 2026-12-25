# MartLLM plugin for Claude

```
claude plugin install martllm --marketplace AL-Global-Org/martllm-claude-plugin
```

Then start `claude` and ask: "make a 5-second video of a glass bottle on a beach".
The first time, press **Connect** in the browser that opens.

## More

**What it is.** Make pictures, videos, video ads, voice-overs and music from Claude Code, Cowork or the Claude app
with one MartLLM account, and see what any model costs before you spend. Claude picks the model, tells you the
price, makes the file and saves it in your folder.

**Sign-in.** If MartLLM is already set up on this computer (`~/.uberllm/key`, saved by https://martllm.com/SKILL.md,
`npx martllm init` or another MartLLM plugin), the plugin uses it and there is nothing to press. Otherwise Claude
opens MartLLM in your browser the first time it needs your account; sign in with Google or a 6-digit code sent to
your email and press **Connect**. Prices work without signing in. To disconnect later, delete the **Claude Code**
key at https://martllm.com/dashboard/keys.

**Inside a Claude Code session** (2.1.275 or later) the same install is
`/plugin install martllm --marketplace AL-Global-Org/martllm-claude-plugin`. You can also sign in from Claude
Code's own menu: `/mcp`, pick **martllm**, press **Allow** in the browser.

**Cowork and the Claude app** (claude.ai and Claude Desktop): open the
[plugins page](https://claude.ai/customize/plugins), choose **Add > Add marketplace**, enter
`AL-Global-Org/martllm-claude-plugin`, add **MartLLM**, then connect **martllm** under **Connectors** on
its page and sign in. A plugin added there also reaches Claude Code on the same account.

### What you get

| Part | What it does |
| --- | --- |
| MCP server `martllm` (`https://api.martllm.com/mcp/connect`) | After sign-in: make and edit pictures, start videos and music, make video ads, wait for a job, see your library, brand kits and balance. Tools that spend say so in their description and are marked as not read-only. |
| MCP server `martllm-prices` (`https://api.martllm.com/mcp/public`) | No account: list models with their prices, read one model's options, and price an image, video, music or speech request without making anything. |
| Skill `martllm` | How to pick a model, price a request first, make it, wait for it and save the file, plus how to run a tool or an app on MartLLM when you ask for that. The same guide as https://martllm.com/SKILL.md. |
| Ten task skills | One per job: pictures, picture edits, video, music, speech, 3D, video ads, chat, text tools (captions, transcripts, reading a picture) and picking a model. Claude loads only the one a request needs. |
| `/martllm:balance` | What you can spend, what is held for running jobs and what you made this week. |

Ask in plain words, for example:

- "What does an 8-second Veo 3.1 clip cost on MartLLM?"
- "Make 4 product photos of my bottle on a beach and save them here."
- "Turn this picture into a 5-second video."

Every tool, what each part sends and more examples: [plugins/martllm/README.md](plugins/martllm/README.md).
Guide: [Claude plugin](https://martllm.com/docs/claude-plugin?ref=github:martllm-claude-plugin).

### The Claude app without the plugin

The same tools work in claude.ai and Claude Desktop as a connector alone: Settings → Connectors → Add custom
connector, paste `https://api.martllm.com/mcp/connect`, sign in and press Allow. Guide:
[Claude app](https://martllm.com/docs/claude-app?ref=github:martllm-claude-plugin).

### Costs

MartLLM is prepaid. Each request costs the price of the offer that served it, and the price is shown before
anything is made; requests that fail are not billed. Requests sent through MartLLM are served by
third-party providers. Prices: https://martllm.com/pricing.

### Updates

`claude plugin update martllm@martllm` gets the newest version; every release is in [CHANGELOG.md](CHANGELOG.md).

### Privacy, terms and support

- Privacy policy: https://martllm.com/privacy
- Terms: https://martllm.com/terms
- Support: contact@martllm.com, https://martllm.com/contact

MartLLM is operated by MartLLM, Inc. This plugin is MIT licensed.
