#!/bin/bash
# Test script to verify TTY fix works

echo "Testing claude-flow in non-TTY environment..."

# Simulate non-TTY by redirecting stdin
echo "test task" | claude-flow sparc "simple test" --timeout 10 2>&1 | head -20