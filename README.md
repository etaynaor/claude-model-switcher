# Claude Model Switcher

Per-prompt model selection for [Claude Code](https://claude.ai/claude-code).

Switch models on the fly without using `/model` first:

```
/opus analyze this complex architecture
/haiku quickly summarize this file
/sonnet implement this feature
```

Or use natural language:

```
"research this using Haiku"
"do this with Opus"
```

## Installation

### Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/etaynaor/claude-model-switcher/main/install.sh | bash
```

### Manual Install

Copy files to your Claude config:

```bash
# Commands (user-invocable with /command)
cp commands/*.md ~/.claude/commands/

# Skills (Claude-invocable via natural language)
cp -r skills/* ~/.claude/skills/
```

Restart Claude Code after installing.

## Usage

### Slash Commands

| Command | Model | Best For |
|---------|-------|----------|
| `/opus` | Opus 4.5 | Complex reasoning, architecture |
| `/sonnet` | Sonnet 4.5 | Balanced performance |
| `/haiku` | Haiku 4.5 | Fast, simple tasks |

### Natural Language

The skills trigger when you say things like:
- "do this **with Haiku**"
- "analyze this **using Opus**"
- "**with Sonnet**, implement..."

## Model IDs

| Model | ID |
|-------|-----|
| Opus 4.5 | `claude-opus-4-5-20251101` |
| Sonnet 4.5 | `claude-sonnet-4-5-20250929` |
| Haiku 4.5 | `claude-haiku-4-5-20251001` |

## How It Works

- **Commands** (`~/.claude/commands/`) - User-invocable slash commands with `model:` in frontmatter
- **Skills** (`~/.claude/skills/`) - Claude-invocable based on description matching

Commands and skills are named differently (`/opus` vs `with-opus`) to avoid conflicts.

## License

MIT
