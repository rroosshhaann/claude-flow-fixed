# Changes Made to Fix TTY/Ink Raw Mode Issues

## Summary of Modifications

This document lists all the changes made to fix the "Raw mode is not supported" error when using claude-flow in environments like WSL, SSH sessions, and VS Code terminals.

## Files Modified

### 1. `/cli.js`
- **Line 39**: Changed `shell: true` to `shell: false`
- **Purpose**: Prevents shell interpretation of quotes in command arguments
- **Impact**: Fixes "Unterminated quoted string" errors

### 2. `/src/cli/simple-cli.ts`
- **Lines 2870-2883**: Modified swarm command execution
  - Changed from shell command with pipes to direct process spawning
  - Added `--print` flag to claude command
  - Set `CLAUDE_CODE_DISABLE_READLINE=1` environment variable
- **Purpose**: Forces non-interactive mode and prevents Ink UI from loading
- **Impact**: Swarm commands work in non-TTY environments

### 3. `/src/cli/simple-commands/sparc.js`
- **Line 333**: Force `isNonInteractive = true`
- **Line 443**: Added `CLAUDE_CODE_DISABLE_READLINE: '1'` to environment
- **Purpose**: Makes SPARC always use `--print` flag
- **Impact**: SPARC commands work without hanging

### 4. `/src/cli/commands/claude.ts`
- **Lines 82-114**: Added TTY detection and script wrapper for non-TTY
- **Lines 100, 113**: Added `CLAUDE_CODE_DISABLE_READLINE: '1'`
- **Purpose**: Handle both TTY and non-TTY environments
- **Impact**: Claude commands work in various terminal types

### 5. `/src/cli/simple-commands/swarm.js`
- **Lines 510-531**: Added TTY detection for swarm execution
- **Line 522**: Added `CLAUDE_CODE_DISABLE_READLINE: '1'`
- **Purpose**: Use script wrapper in non-TTY environments
- **Impact**: JavaScript-based swarm commands work properly

### 6. `/src/cli/commands/swarm.ts`
- **Lines 424-435**: Modified wrapper script for TTY handling
- **Purpose**: Create proper pseudo-terminal in bash scripts
- **Impact**: TypeScript swarm implementation works correctly

## Environment Variables Used

1. **`CLAUDE_CODE_DISABLE_READLINE=1`**
   - Disables readline/raw mode in Claude Code
   - Prevents Ink UI from trying to access terminal raw mode

2. **`FORCE_COLOR=1` or `FORCE_COLOR=0`**
   - Controls color output in non-TTY environments

3. **`CI=1`, `GITHUB_ACTIONS=1`** (attempted but not needed)
   - Tried to force CI mode but not required with --print flag

## Key Fixes

1. **Always use `--print` flag**: Forces Claude Code into non-interactive mode
2. **Set `CLAUDE_CODE_DISABLE_READLINE=1`**: Additional safety to prevent raw mode
3. **Use `shell: false` in spawn**: Avoids shell quote interpretation issues
4. **Direct process spawning**: Instead of shell commands with pipes

## Testing

To verify the fixes work:

```bash
# Test in non-TTY environment
echo "test" | claude-flow swarm "simple task"

# Test with complex quotes
claude-flow swarm "task with 'quotes' and \"double quotes\"" --strategy development

# Test SPARC commands
claude-flow sparc "create function"
claude-flow sparc run coder "implement feature"
```

## Known Limitations

1. Output appears after command completes (not real-time) due to `--print` flag
2. No interactive features available
3. Progress monitoring limited to checking process status

## Rollback

To revert to original behavior:

1. In `sparc.js`: Change `isNonInteractive = true` back to checking flags
2. Remove `CLAUDE_CODE_DISABLE_READLINE` from all environment variables
3. Remove `--print` flag from claude commands
4. Change `shell: false` back to `shell: true` in cli.js

## References

- GitHub Issue: https://github.com/anthropics/claude-code/issues/404
- PR with env var: https://github.com/dagger/container-use/pull/40
- Ink raw mode docs: https://github.com/vadimdemedes/ink/#israwmodesupported