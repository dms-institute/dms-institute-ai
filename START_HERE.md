# Start here: DMS Institute AI

This repo is a plugin and profile overlay for upstream DeepSeek Harness (`dsh`). It adds the DMSI persona, strict FEL tools, FEEL, a Franklin MCP bridge and a DMS Planner plugin. It is not a fork and not a standalone app: you install upstream `dsh` yourself and load this as a web-profile patch.

## Setup

1. Install DeepSeek Harness (this overlay targets `@deepseek-ai/dsh` 0.1.1-rc.2), run `dsh web` once and sign in.
2. Optional: set `FRANKLIN_ROOT` (defaults to `../franklin`) for live `fel_*` / `feel_*` tools, and `DMS_API_URL` for Planner.
3. Link and launch:

```bash
./scripts/link-dsh-peers.sh
./scripts/install-web-patch.sh
./scripts/run-web.sh            # or: npm run web
npm run dump-config             # print the effective config
```

Start a new chat. The default preset is `dms-fel` (theory only); switch to `standard` for bash, files, Planner and Franklin MCP.

## Read in

- [README.md](README.md): full install steps.
- [AGENTS.md](AGENTS.md): read before changing plugins, presets or the patch.
- `packages/`: `dms-institute-fel`, `dms-institute-feel`, `dms-institute-planner`, `dms-institute-instructions`. `agent-presets/` and `prompts/` hold presets and prompts; `scripts/` holds the installer and bridges.

## Good first tasks

1. Test the install on a fresh machine and fix any step in the README that fails.
2. Track a newer `dsh` release candidate: note what breaks and update the patch.
3. Add tests for the FEL and FEEL bridges (`scripts/fel-bridge.py`, `scripts/feel-bridge.py`).
4. Improve error messages when `FRANKLIN_ROOT` or the Planner API is unreachable.

## How to contribute

1. Create a branch from `main` (for example `fix/short-description`).
2. Keep each change small and focused on one thing.
3. Run the checks listed above before you push.
4. Open a pull request against `main` on [DMSI Git](https://git.dmsinstitute.org/DMSI) and describe what changed and how you checked it.
5. Never commit anything from `~/.dsh` (sessions, settings, credentials). Keep plugin paths relative; the installer fills in the clone path.

## Who to ask

David (DMSI). Open an issue on DMSI Git for questions, or mention it in your pull request.
