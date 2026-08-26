# Portable Codex Configuration

This directory is a portable, Git-ready Codex configuration repository. It can
also be used directly as `CODEX_HOME`; runtime data created by Codex remains
ignored by Git.

## Contents

- `AGENTS.md`: global working instructions.
- `skills/`: the eleven reusable user skills.
- `custom_models.json`: the model catalog used by the 9Router provider.
- `config.toml`: canonical portable model, provider, feature, sandbox, public
  OpenAI developer-docs MCP, plugin, TUI, and notification settings.
- `scripts/9remote-notify.sh`: optional 9Remote notification helper.
- `install.sh`: links the canonical assets into the selected `CODEX_HOME`.

## Intentionally Excluded

The repository does not track API keys, `.env`, `auth.json`, credentials,
`local.config.toml`, other local MCP profiles or OAuth state, project trust
entries, session history, logs, SQLite state, caches, plugin caches,
system-managed skills, attachments, temporary files, or installation-specific
identifiers.

The current `rules/default.rules` is also excluded: it is a VTDM-specific local
command allowlist with machine-bound paths, rather than a portable global rule.

## Install

After creating or cloning this repository, run:

```bash
cd ~/.codex
./install.sh
```

The script uses `CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"`. To install from a
clone stored elsewhere or into a different Codex home:

```bash
CODEX_HOME="$HOME/.codex" /path/to/codex-config/install.sh
```

It is idempotent. If a target asset or `config.toml` already differs, the
default is to warn and preserve it. Use `./install.sh --force` only when you
want the portable version to replace it; each replacement is moved to a
timestamped `.bak.*` path first. `auth.json`, `.env`, and ignored local profiles
are never touched.

## Required Environment

The included 9Router provider reads its credential from the environment. Set it
through your shell startup or secret manager before using that provider:

```bash
export ROUTER9_API_KEY='your-secret-value'
```

Do not add the value to this repository. The optional notification script keeps
the existing 9Remote behavior; it uses `NINE_REMOTE_SESSION_ID` when that
integration is available. Remove the `notify` line from your ignored local
`local.config.toml` if that behavior is not wanted on a machine.

## Local Configuration

`config.toml` is the canonical tracked file. Its `model_catalog_json` and
notification script paths are relative to `CODEX_HOME`; this was verified with
Codex `0.147.0` from a different working directory.

The previous machine-specific configuration is preserved in the ignored
`local.config.toml` profile. It contains local MCP servers and project trust
entries and can be selected explicitly with `codex --profile local` when those
settings are needed. Do not copy those entries into tracked `config.toml`.
