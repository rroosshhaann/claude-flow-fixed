#!/bin/bash
# Wrapper script to run Claude Code without raw mode issues

# Find the actual claude-code command (skip this wrapper)
CLAUDE_CODE_CMD=$(which -a claude-code | grep -v "$(readlink -f "$0")" | head -1)

if [ -z "$CLAUDE_CODE_CMD" ]; then
    # If claude-code not found in PATH, try common locations
    if [ -x "/usr/local/bin/claude-code" ]; then
        CLAUDE_CODE_CMD="/usr/local/bin/claude-code"
    elif [ -x "$HOME/.nvm/versions/node/v22.16.0/lib/node_modules/@anthropic-ai/claude-code/cli.js" ]; then
        CLAUDE_CODE_CMD="node $HOME/.nvm/versions/node/v22.16.0/lib/node_modules/@anthropic-ai/claude-code/cli.js"
    else
        echo "Error: claude-code not found" >&2
        exit 1
    fi
fi

# Check if stdin is a terminal
if [ -t 0 ]; then
    # stdin is a terminal, run normally
    exec $CLAUDE_CODE_CMD "$@"
else
    # stdin is not a terminal, use a pseudo-terminal
    script -q -c "$CLAUDE_CODE_CMD $*" /dev/null
fi