#!/usr/bin/env node
/**
 * Wrapper utility to handle raw mode issues when executing Claude
 */

const { spawn } = require('child_process');
const { execSync } = require('child_process');

/**
 * Execute Claude with proper TTY handling
 * @param {string[]} args - Arguments to pass to claude
 * @param {Object} options - Spawn options
 * @returns {ChildProcess} - The spawned process
 */
function spawnClaude(args, options = {}) {
  // Check if we're in a TTY environment
  const isTTY = process.stdin.isTTY;
  
  if (!isTTY) {
    // Not in a TTY, use script command to create a pseudo-terminal
    console.log('⚠️  Non-TTY environment detected, using pseudo-terminal...');
    
    // Build the claude command
    const claudeCmd = `claude ${args.map(arg => 
      // Properly escape arguments
      arg.includes(' ') ? `"${arg.replace(/"/g, '\\"')}"` : arg
    ).join(' ')}`;
    
    // Use script command to create a pseudo-terminal
    const scriptArgs = [
      '-q',                    // Quiet mode
      '-c', claudeCmd,        // Command to run
      '/dev/null'             // Don't save typescript file
    ];
    
    return spawn('script', scriptArgs, {
      ...options,
      stdio: 'inherit',
      env: {
        ...process.env,
        ...options.env,
        // Force color output even in non-TTY
        FORCE_COLOR: '1'
      }
    });
  } else {
    // Normal TTY environment, run claude directly
    return spawn('claude', args, options);
  }
}

/**
 * Execute Claude command for Deno environments
 * This returns a command configuration object compatible with Deno.Command
 */
function getClaudeCommand(args, options = {}) {
  const isTTY = Deno.isatty(Deno.stdin.rid);
  
  if (!isTTY) {
    // Build the claude command
    const claudeCmd = `claude ${args.map(arg => 
      arg.includes(' ') ? `"${arg.replace(/"/g, '\\"')}"` : arg
    ).join(' ')}`;
    
    return {
      cmd: 'script',
      args: ['-q', '-c', claudeCmd, '/dev/null'],
      options: {
        ...options,
        env: {
          ...options.env,
          FORCE_COLOR: '1'
        }
      }
    };
  } else {
    return {
      cmd: 'claude',
      args: args,
      options: options
    };
  }
}

module.exports = {
  spawnClaude,
  getClaudeCommand
};

// Export for Deno compatibility
if (typeof Deno !== 'undefined') {
  globalThis.claudeWrapper = {
    getClaudeCommand
  };
}