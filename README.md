# Claude Code Statusline

A bash script that provides real-time status information for Claude Code CLI integration.

## Overview

The `statusline-command.sh` script processes Claude Code context and displays a dynamic status line with essential information about your current session.

## Features

- **Model Display**: Shows which Claude model is being used
- **Directory Info**: Displays the current working directory
- **Context Window Usage**: Visual progress bar indicating context window utilization
- **Git Integration**: Shows the current git branch (when in a git repository)
- **Session Duration**: Tracks the elapsed time in minutes and seconds

## Example Output

```
[Haiku 4.5] | 📁 statusline-claude | 🌿 main | [█░░░░░░░░░] 12% | ⏱️ 1m 7s
```

Where:
- `[Haiku 4.5]` - The active Claude model
- `📁 statusline-claude` - Current folder name
- `🌿 main` - Git branch name
- `[█░░░░░░░░░] 12%` - Visual progress bar showing 12% context window usage (█ = used, ░ = available)
- `⏱️ 1m 7s` - Session duration (1 minute 7 seconds)

## Usage

The script reads JSON input from stdin containing Claude Code context information:

```bash
cat context.json | ./statusline-command.sh
```

## Input Format

The script expects JSON with the following structure:
```json
{
  "model": {
    "display_name": "Haiku 4.5"
  },
  "workspace": {
    "current_dir": "/path/to/project"
  },
  "context_window": {
    "used_percentage": "12.5"
  },
  "cost": {
    "total_duration_ms": 67000
  }
}
```

## Color Coding

The progress bar uses color coding based on context window usage:
- **Green** (█): Usage < 60%
- **Yellow** (█): Usage 60-84%
- **Red** (█): Usage ≥ 85%

## Installation

1. Clone the repository
2. Make the script executable:
```bash
chmod +x statusline-command.sh
```
3. Integrate with your Claude Code configuration

## Requirements

- Bash 4.0+
- `jq` for JSON parsing

## License

MIT
