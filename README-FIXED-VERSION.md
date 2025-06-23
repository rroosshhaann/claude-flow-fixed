# Claude-Flow Fixed Version - TTY/Ink Raw Mode Fixes

This is a modified version of claude-flow that fixes the "Raw mode is not supported" error that occurs when using Claude Code in certain terminal environments (WSL, SSH sessions, VS Code terminal, etc.).

## What's Different from Original claude-flow

### Key Fixes Applied:

1. **Ink Raw Mode Error Fix**
   - Forces Claude Code to run in non-interactive mode using `--print` flag
   - Sets `CLAUDE_CODE_DISABLE_READLINE=1` environment variable
   - Removes shell interpretation issues with `shell: false`

2. **SPARC Command Fix**
   - Forces SPARC commands to always use non-interactive mode
   - Prevents hanging on TTY detection

3. **Swarm Command Fix**
   - Direct process spawning instead of shell commands
   - Proper quote handling for complex prompts

4. **Entry Point Fix**
   - Modified `cli.js` to use `shell: false` to prevent quote escaping issues

## Installation

### Method 1: Direct Installation from Git Repository (Recommended)

```bash
# Install directly from this repository
npm install -g git+https://github.com/yourusername/claude-flow-fixed.git

# Or using GitHub shorthand
npm install -g yourusername/claude-flow-fixed

# Verify installation
claude-flow --version
```

### Method 2: Clone and Install Locally

```bash
# Clone this repository
git clone https://github.com/yourusername/claude-flow-fixed.git
cd claude-flow-fixed

# Install dependencies
npm install

# Link globally
npm link

# Verify installation
claude-flow --version
```

### Method 3: Install Specific Version/Branch

```bash
# Install from specific branch
npm install -g git+https://github.com/yourusername/claude-flow-fixed.git#branch-name

# Install from specific commit
npm install -g git+https://github.com/yourusername/claude-flow-fixed.git#commit-hash

# Install from tag
npm install -g git+https://github.com/yourusername/claude-flow-fixed.git#v1.0.71-fixed
```

### Method 4: Package for Offline Distribution

```bash
# Create a tarball for offline sharing
npm pack

# This creates claude-flow-1.0.71.tgz
# Share this file and install on other machines with:
npm install -g claude-flow-1.0.71.tgz
```

### Updating to Latest Version

```bash
# Uninstall current version
npm uninstall -g claude-flow

# Reinstall from repository
npm install -g git+https://github.com/yourusername/claude-flow-fixed.git
```

### For Development

```bash
# Fork the repository first, then:
git clone https://github.com/yourusername/claude-flow-fixed.git
cd claude-flow-fixed
npm install
npm link

# Make your changes, then test locally
claude-flow --version

# Push changes to your fork
git add .
git commit -m "Your changes"
git push origin main
```

## Usage Guide

### Basic Commands

```bash
# Initialize a project with SPARC modes
claude-flow init --sparc

# Start the orchestration system with UI
claude-flow start --ui

# Check system status
claude-flow status
```

### Swarm Commands (Multi-Agent Coordination)

```bash
# Basic swarm execution
claude-flow swarm "analyze this codebase for improvements" --strategy analysis

# Development swarm with parallel execution
claude-flow swarm "implement user authentication" --strategy development --parallel

# Testing swarm
claude-flow swarm "create comprehensive test suite" --strategy testing --max-agents 10

# Maintenance swarm
claude-flow swarm "update dependencies and fix security issues" --strategy maintenance
```

### SPARC Commands (Single Purpose Agents)

```bash
# Run default orchestrator mode
claude-flow sparc "build a REST API"

# Run specific SPARC mode
claude-flow sparc run coder "implement user login"
claude-flow sparc run researcher "analyze best practices for authentication"
claude-flow sparc run tdd "create user registration with tests"

# List all available SPARC modes
claude-flow sparc modes
```

### Memory Management

```bash
# Store information for agent coordination
claude-flow memory store "project_spec" "E-commerce platform with microservices"

# Retrieve stored information
claude-flow memory get "project_spec"

# List all memory entries
claude-flow memory list

# Export/Import memory
claude-flow memory export project-memory.json
claude-flow memory import project-memory.json
```

## Comprehensive Usage Examples

### 1. Full Project Development Workflow

```bash
# Step 1: Initialize project with SPARC
claude-flow init --sparc

# Step 2: Research phase
claude-flow sparc run researcher "Research best practices for e-commerce platforms"
claude-flow memory store "research_results" "Key findings: microservices, JWT auth, Redis caching"

# Step 3: Architecture design
claude-flow sparc run architect "Design e-commerce platform based on research_results in memory"

# Step 4: Development swarm
claude-flow swarm "Implement e-commerce platform with user service, product service, and order service" \
  --strategy development \
  --mode hierarchical \
  --max-agents 8 \
  --parallel

# Step 5: Testing
claude-flow sparc run tester "Create integration tests for all services"

# Step 6: Code review
claude-flow sparc run reviewer "Review code for security and performance"
```

### 2. Code Quality Improvement Workflow

```bash
# Analyze codebase
claude-flow swarm "analyze codebase for:
- Code duplication
- Performance bottlenecks  
- Security vulnerabilities
- Missing tests
- Documentation gaps" \
  --strategy analysis \
  --output reports/code-analysis.json

# Implement improvements
claude-flow swarm "implement improvements from reports/code-analysis.json" \
  --strategy development \
  --parallel

# Verify improvements
claude-flow sparc run tester "verify all improvements maintain backward compatibility"
```

### 3. Test-Driven Development Workflow

```bash
# TDD for a new feature
claude-flow sparc tdd "user profile management with avatar upload"

# This will:
# 1. Write failing tests first
# 2. Implement minimal code to pass tests
# 3. Refactor for clean code
# 4. Repeat until feature is complete
```

### 4. Documentation Generation

```bash
# Generate comprehensive documentation
claude-flow sparc run documenter "Create API documentation with examples"
claude-flow sparc run documenter "Write developer guide for new contributors"
```

## Advanced Features

### Swarm Strategies

- **auto** - Automatically determines best approach
- **research** - Information gathering and analysis
- **development** - Software development and coding
- **analysis** - Data analysis and insights
- **testing** - Quality assurance workflows
- **optimization** - Performance improvements
- **maintenance** - System maintenance tasks

### Coordination Modes

- **centralized** - Single coordinator manages all agents
- **distributed** - Multiple coordinators share work
- **hierarchical** - Tree structure with team leads
- **mesh** - Peer-to-peer coordination
- **hybrid** - Mixed patterns for complex projects

### Output Formats

```bash
# JSON output
claude-flow swarm "analyze code" --output json --output-dir ./reports

# HTML report
claude-flow swarm "analyze code" --output html --output-dir ./reports

# SQLite database
claude-flow swarm "analyze code" --output sqlite --output-dir ./reports
```

## Troubleshooting

### If you still get TTY errors:

1. **Check environment variables**:
   ```bash
   export CLAUDE_CODE_DISABLE_READLINE=1
   ```

2. **Try different terminal**:
   - Windows Terminal (recommended)
   - Native Linux terminal
   - SSH with proper TTY: `ssh -t user@host`

3. **Force non-interactive mode**:
   ```bash
   # For SPARC commands
   claude-flow sparc "task" --non-interactive
   ```

### Common Issues

1. **"Command not found"**
   - Run `npm link` in the claude-flow directory
   - Or add to PATH: `export PATH="$PATH:/path/to/claude-flow"`

2. **"TypeScript version" message hangs**
   - Delete `dist/` directory and re-run
   - Ensures TypeScript source is used

3. **No output from swarm/sparc**
   - Commands run in background with `--print` flag
   - Output appears when complete
   - Check `reports/` directory for results

## Key Differences Summary

| Feature | Original | Fixed Version |
|---------|----------|---------------|
| Terminal Support | Requires TTY raw mode | Works in any terminal |
| Ink UI | Interactive UI that can fail | Forced non-interactive mode |
| Quote Handling | Shell interpretation issues | Direct process spawning |
| SPARC Mode | May hang on TTY detection | Always uses --print flag |
| Error Message | "Raw mode not supported" | Runs successfully |

## Contributing

When modifying this version:

1. Always test in non-TTY environment
2. Maintain `--print` flag usage
3. Use `shell: false` for spawn commands
4. Test with complex prompts containing quotes

## Credits

- Original claude-flow by ruvnet
- TTY fixes implemented to support WSL, SSH, and VS Code terminals
- Based on solutions from:
  - https://github.com/anthropics/claude-code/issues/404
  - https://github.com/dagger/container-use/pull/40