#!/bin/bash
echo "Testing swarm with TTY detection..."
claude-flow swarm "test task" --strategy maintenance --timeout 5 2>&1 | grep -E "(Non-TTY|Running TypeScript|Launching swarm|ERROR|Error)" | head -10