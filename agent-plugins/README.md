# Portable Agent Plugins 1.0 package

`agent-plugins/martllm/` is the same MartLLM plugin in the portable
[Agent Plugins 1.0](https://agent-plugins.org/specification) layout, so registries
that follow that specification can install it.

`plugins/martllm/` stays as it is for the Claude Code marketplace: it keeps
`.claude-plugin/plugin.json` and `.mcp.json`, which the portable core forbids.

Two differences from the Claude package, both deliberate:

- **`mcp.json` instead of `.mcp.json`**, as the portable layout requires.
- **It declares only the keyless `martllm-prices` server.** The full `martllm`
  server signs in through `headersHelper`, which is a Claude Code mechanism and
  has no portable equivalent, so the authenticated tools are not declared here.
  Sign in with the Claude package, or create a key and pass it as a Bearer token.
