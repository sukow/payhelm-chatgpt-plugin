# PayHelm ChatGPT plugin — submission checklist

## Two related surfaces

| Surface | What you submit |
|---------|-----------------|
| ChatGPT / Codex **Plugins** UI | This public GitHub repo (**Import from GitHub**) or a zip (**Upload plugin**) |
| OpenAI **Apps** portal (MCP app review) | Live MCP URL `https://mcp.payhelm.com/mcp` + `chatgpt-app-submission.json` |

You do **not** need a skill ZIP for an MCP-only Apps submission. The `skills/`
folder here is for the Codex-style plugin package imported from GitHub.

## Plugins UI (Import from GitHub)

1. [ ] Repo is public: `https://github.com/sukow/payhelm-chatgpt-plugin`
2. [ ] `.codex-plugin/plugin.json` and `.mcp.json` are present at repo root
3. [ ] ChatGPT → Plugins → **+ Create** → **Import from GitHub**
4. [ ] Test OAuth connect with a demo PayHelm account (email/password, no MFA)

## Apps portal (directory review)

1. [ ] Confirm `https://mcp.payhelm.com/mcp` is healthy and OAuth works
2. [ ] OpenAI org verified + `api.apps.write`
3. [ ] Draft → MCP URL → **Scan Tools**
4. [ ] Upload `chatgpt-app-submission.json`
5. [ ] Add logo, privacy URL, support email, demo credentials
6. [ ] Submit for review → after approval → **Publish**

## Form field drafts

- **Display name:** PayHelm
- **Subtitle:** AI analyst for ecommerce
- **Category:** Shopping / SHOPPING
- **MCP Server URL:** `https://mcp.payhelm.com/mcp`
- **Company URL:** https://payhelm.com
- **Privacy policy:** https://payhelm.com/privacy
- **Support:** success@payhelm.com
- **Auth:** OAuth 2.0
