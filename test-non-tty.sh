#!/bin/bash
# Test in a true non-TTY environment
echo "Testing claude-flow swarm in non-TTY environment..."
echo "" | claude-flow sparc "echo hello world" --timeout 5 2>&1