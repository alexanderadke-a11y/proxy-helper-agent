# Connection Master (Proxy Helper Agent)

An agent playbook that turns any shell-enabled AI agent
(GitHub Copilot, Claude Code, Codex, Cursor, DeepSeek Harness) into a wizard that sets up a
personal proxy/VPN on the user's **own server**:

`overseas VPS → Xray Reality on the server → v2rayN client → SSH fallback tunnel → split routing → proxy for the agent tooling`

> Русский: [README на русском](./README.md)

## Contents

| File | For |
|---|---|
| [`AGENTS.md`](./AGENTS.md) | GitHub Copilot, Codex, Cursor and other AGENTS.md-aware agents |
| [`CLAUDE.md`](./CLAUDE.md) | Claude Code (just references AGENTS.md) |
| [`dsh-preset/`](./dsh-preset) | DeepSeek Harness: installable «Connection Master» preset bundle |
| [`templates/`](./templates) | Script templates: Xray server setup, self-restarting SSH tunnel, hidden autostart (VBS) |

## How to use

### GitHub Copilot / Codex / Cursor

1. Add this repository as context in your agent (or copy `AGENTS.md` into your project root).
2. Ask: “set up access to foreign sites through my own server”.

### Claude Code

Copy `AGENTS.md` into your project as `CLAUDE.md` (or add a line `@AGENTS.md` to your existing CLAUDE.md).

### DeepSeek Harness

1. **Plugins → Install bundle** → point to the `dsh-preset/` folder (or ask your agent: “install the bundle from <path>”).
2. Start a new session and select the **«Мастер подключений»** preset.
3. Ask: “set up access through my own server”.

## What the person needs

- **Their own overseas VPS** (usually from ~€3/month; paying from sanctioned regions is usually crypto-only) — the agent will suggest selection criteria.
- Or an already purchased VPN/V2Ray subscription with a subscription link.
- 20–40 minutes for the setup.

## Important

- The agent works **only with the user's own server or subscription** and never hunts for “free” third-party configs (unsafe).
- Compliance with the laws of the user's country is the user's responsibility; the agent configures a personal server for work and personal needs.
- No one else's keys or passwords are baked into this repository — everything is generated fresh for each new user.

## License

[MIT](./LICENSE)
