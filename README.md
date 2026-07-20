# PayHelm plugin for ChatGPT

PayHelm's AI business analyst for ecommerce merchants. This plugin connects
ChatGPT to the hosted PayHelm MCP server (`https://mcp.payhelm.com/mcp`),
giving ChatGPT access to your orders, revenue, advertising, email marketing,
shipping, inventory, and web-traffic data across the platforms you've connected
to PayHelm.

## Repository layout

```
payhelm-chatgpt-plugin/
├── .agents/plugins/
│   └── marketplace.json         # required for ChatGPT "Import from GitHub"
├── .codex-plugin/
│   └── plugin.json              # Codex / ChatGPT plugin manifest (required)
├── .mcp.json                    # remote MCP connector (streamable HTTP)
├── skills/
│   └── getting-started/
│       └── SKILL.md             # setup / onboarding skill
├── chatgpt-app-submission.json  # Apps portal import (justifications + tests)
├── SUBMISSION.md                # checklist for directory / Apps review
├── scripts/
│   └── package-plugin.sh        # optional zip for Upload plugin
└── README.md
```

This repo is a **thin wrapper** for ChatGPT / Codex plugin surfaces. The MCP
server and business logic run at `https://mcp.payhelm.com`.

**Why `.agents/plugins/marketplace.json`?** ChatGPT's **Import from GitHub**
does not look for `.codex-plugin/plugin.json` alone. It resolves a marketplace
catalog at `.agents/plugins/marketplace.json`, with Claude-compatible fallbacks
(`.claude-plugin/marketplace.json`, `.claude-plugin/plugin.json`) — OpenAI
documents the Claude paths as "legacy-compatible." Without the marketplace
file, import fails with that Claude-looking error even though this is a Codex
plugin.

## Publish / install options

### A. Import from GitHub (recommended)

1. Open ChatGPT **Plugins** → **+ Create** → **Import from GitHub**.
2. Use `https://github.com/sukow/payhelm-chatgpt-plugin` (public).
3. Complete listing fields if prompted, then install/enable the plugin.
4. Connect the `payhelm` MCP connector via OAuth when asked.

### B. Upload plugin zip

```bash
chmod +x scripts/package-plugin.sh
./scripts/package-plugin.sh
```

Upload `dist/payhelm-chatgpt-plugin.zip` via **+ Create** → **Upload plugin**.
The zip must unpack with `.codex-plugin/`, `.mcp.json`, and `skills/` at the
top level (the script does that).

### C. ChatGPT Apps directory (MCP Apps portal)

If you are submitting through [platform.openai.com / Apps](https://platform.openai.com/):

1. Create a draft with MCP URL `https://mcp.payhelm.com/mcp`.
2. **Scan Tools**, then upload `chatgpt-app-submission.json` to fill
   justifications and test cases.
3. See `SUBMISSION.md` for the full checklist.

That flow is separate from GitHub Import, but this repo holds both packages.

## What's included

- **MCP connector** (`payhelm`) — remote OAuth MCP at
  `https://mcp.payhelm.com/mcp`.
- **`getting-started` skill** — connection walkthrough and capability overview.
- **Submission JSON** — annotation justifications + positive/negative tests for
  the Apps review form.

## Requirements

- A PayHelm account (`https://payhelm.com`) with at least one store or
  integration connected.
- Auth is **OAuth 2.0** — no API keys to paste.

## Supported platforms

Shopify, Amazon, BigCommerce, WooCommerce, Wix, eBay, Etsy, Walmart, PayPal,
Google Ads, Facebook/Meta Ads, Amazon Ads, TikTok Ads, Google Analytics 4,
Google Tag Manager, Google Merchant Center, Klaviyo, Mailchimp, Shippo,
Shipsurance, ChannelAdvisor, Feedonomics, and more.

## Support

- Help center: https://payhelm.com/help
- Email: success@payhelm.com

## Privacy

PayHelm accesses only the data in accounts you explicitly connect, and only
after you complete the OAuth consent flow. See
https://payhelm.com/privacy for details.
