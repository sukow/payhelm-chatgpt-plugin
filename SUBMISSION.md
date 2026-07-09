# PayHelm ChatGPT plugin — submission checklist

## Do we need a public GitHub repo?

**No.** Unlike Claude, OpenAI does not require a public source repo. You submit
the live MCP URL in the OpenAI plugin portal.

A private GitHub repo for this folder is optional (team docs + submission JSON).

## One next steps (in order)

1. [ ] Confirm `https://mcp.payhelm.com/mcp` is healthy and OAuth works
2. [ ] Test in ChatGPT **Developer Mode** (Settings → Plugins → add MCP URL)
3. [ ] Verify OpenAI org (Sukow/PayHelm) + `api.apps.write` permission
4. [ ] Prepare demo account: email/password, no MFA, fully populated data
5. [ ] Create plugin draft in OpenAI portal → paste MCP URL → **Scan Tools**
6. [ ] Import `chatgpt-app-submission.json` (or fill form manually)
7. [ ] Add logo, screenshots, privacy URL, support email, test credentials
8. [ ] Submit for review → after approval → **Publish**

## Form field drafts

- **Display name:** PayHelm
- **Subtitle:** AI analyst for ecommerce
- **Category:** SHOPPING (or BUSINESS / PRODUCTIVITY if portal prefers)
- **MCP Server URL:** `https://mcp.payhelm.com/mcp`
- **Company URL:** https://payhelm.com
- **Privacy policy:** https://payhelm.com/privacy
- **Support:** success@payhelm.com
- **Auth:** OAuth 2.0 (DCR / existing PayHelm MCP OAuth)
