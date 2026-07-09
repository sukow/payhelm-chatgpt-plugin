# PayHelm ChatGPT plugin

Submission package for listing PayHelm in ChatGPT's plugin / Apps directory.

**This is not the same as the Claude plugin.** ChatGPT does **not** require a
public GitHub repo with `.claude-plugin/plugin.json`. OpenAI reviews a live
MCP endpoint through the [plugin submission portal](https://developers.openai.com/apps-sdk/deploy/submission).

## How ChatGPT differs from Claude

| | Claude | ChatGPT |
|---|---|---|
| What you submit | Public GitHub plugin repo (or zip) | Live MCP URL + portal form |
| Public source required? | Yes | No |
| Runtime | Points at `mcp.payhelm.com` | Same — `https://mcp.payhelm.com/mcp` |
| Auth | OAuth | OAuth (demo account required for review) |
| Extra artifacts | `plugin.json`, skills | `chatgpt-app-submission.json`, screenshots, test prompts |

The MCP server itself is still `payhelm-mcp` at `https://mcp.payhelm.com`.
This folder only holds submission metadata and docs.

## MCP endpoint

Use the streamable HTTP endpoint (preferred for ChatGPT Apps):

```text
https://mcp.payhelm.com/mcp
```

SSE (`/sse`) also works for some clients, but OpenAI's Apps docs emphasize
`/mcp`.

## What's in this repo

- `chatgpt-app-submission.json` — import file for the OpenAI submission form
  (app info, tool annotation justifications, test cases)
- `README.md` — this file

## Prerequisites before submitting

1. **OpenAI org verification** — verify the business (Sukow / PayHelm) in the
   [Platform Dashboard](https://platform.openai.com/).
2. **Permissions** — Owner or `api.apps.write` on the OpenAI org.
3. **Domain challenge** — `payhelm-mcp` already serves
   `/.well-known/openai-apps-challenge` when `OPENAI_APPS_CHALLENGE_TOKEN` is set.
4. **Demo account** — fully populated PayHelm login (email + password, **no MFA**)
   for reviewers.
5. **Privacy policy** — `https://payhelm.com/privacy`
6. **Support contact** — `success@payhelm.com`

## Local / pre-review testing (Developer Mode)

1. In ChatGPT, enable **Developer mode**.
2. Open [chatgpt.com/plugins](https://chatgpt.com/plugins) → create a
   developer-mode app.
3. Set MCP server URL to `https://mcp.payhelm.com/mcp`.
4. Complete OAuth with a real PayHelm account (prefer email/password).
5. Run the prompts in `chatgpt-app-submission.json` → `test_cases`.

Docs: [Connect from ChatGPT](https://developers.openai.com/apps-sdk/deploy/connect-chatgpt).

## Submit for review

1. Open the OpenAI **plugin submission portal**.
2. Create a plugin draft that contains an app.
3. Enter MCP URL `https://mcp.payhelm.com/mcp` and OAuth details if prompted.
4. Click **Scan Tools** (imports tools/titles/annotations from the live server).
5. Optionally upload / import `chatgpt-app-submission.json` to fill app info,
   justifications, and test cases.
6. Add logo, screenshots, privacy policy URL, company URL, demo credentials.
7. Submit for review.

After approval, **Publish** from the portal before it appears in the directory.

## Regenerating tool justifications

If tools change in `payhelm-mcp`, regenerate the `tools` section of
`chatgpt-app-submission.json` from live annotations (titles +
`readOnlyHint` / `destructiveHint` / `openWorldHint` on each `@mcp.tool`).

## Support

- Help: https://payhelm.com/help
- Email: success@payhelm.com
- Privacy: https://payhelm.com/privacy
