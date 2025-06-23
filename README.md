# 🌊 Claude-Flow v1.0.72: Advanced AI Agent Orchestration Platform (TTY Fixed)

<div align="center">

[![🌟 Star on GitHub](https://img.shields.io/github/stars/rroosshhaann/claude-flow-fixed?style=for-the-badge&logo=github&color=gold)](https://github.com/rroosshhaann/claude-flow-fixed)
[![📦 NPX Ready](https://img.shields.io/npm/v/claude-flow?style=for-the-badge&logo=npm&color=blue&label=v1.0.72-fixed)](https://github.com/rroosshhaann/claude-flow-fixed)
[![⚡ Claude Code](https://img.shields.io/badge/Claude%20Code-TTY%20Fixed-green?style=for-the-badge&logo=anthropic)](https://github.com/rroosshhaann/claude-flow-fixed)
[![🦕 Multi-Runtime](https://img.shields.io/badge/Runtime-Node%20%7C%20Deno-blue?style=for-the-badge&logo=javascript)](https://github.com/rroosshhaann/claude-flow-fixed)
[![⚡ TypeScript](https://img.shields.io/badge/TypeScript-Full%20Support-blue?style=for-the-badge&logo=typescript)](https://www.typescriptlang.org/)
[![🛡️ MIT License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge&logo=opensourceinitiative)](https://opensource.org/licenses/MIT)

</div>

> 🎉 **This is a fixed fork of [claude-flow](https://github.com/ruvnet/claude-flow) that resolves "Raw mode is not supported" errors in WSL, SSH, VS Code terminals, and other environments.**

## 🎯 **Transform Your Development Workflow**

**Claude-Flow** is the ultimate orchestration platform that revolutionizes how you work with Claude Code. Coordinate **multiple AI agents** simultaneously, manage complex workflows, and build sophisticated applications with AI-powered development.

### 🔧 **Key Fixes in This Fork**

- ✅ **No More Raw Mode Errors** - Works in WSL, SSH, VS Code terminals
- ✅ **Fixed Quote Handling** - Complex commands with quotes work properly
- ✅ **Non-Interactive Mode** - Automatic `--print` flag usage
- ✅ **Environment Compatibility** - Works in any terminal environment

## ⚡ **Quick Start**

### 🚀 **Installation from This Fork**

```bash
# Install directly from this repository (recommended)
npm install -g git+https://github.com/rroosshhaann/claude-flow-fixed.git

# Or using GitHub shorthand
npm install -g rroosshhaann/claude-flow-fixed

# Verify installation
claude-flow --version

# Initialize with SPARC development environment
claude-flow init --sparc
```

### 📦 **Alternative Installation Methods**

```bash
# Clone and install locally
git clone https://github.com/rroosshhaann/claude-flow-fixed.git
cd claude-flow-fixed
npm install
npm link

# Install specific branch or tag
npm install -g rroosshhaann/claude-flow-fixed#branch-name
npm install -g rroosshhaann/claude-flow-fixed#v1.0.72-fixed

# Create offline package
npm pack  # Creates claude-flow-1.0.72.tgz
npm install -g claude-flow-1.0.72.tgz
```

### 🔄 **Updating**

```bash
# Uninstall current version
npm uninstall -g claude-flow

# Reinstall latest from this fork
npm install -g rroosshhaann/claude-flow-fixed
```

## 🚀 **Core Features**

### 🤖 **AI Agent Swarms**
Coordinate multiple specialized AI agents working in parallel:

```bash
# Development swarm with 8 agents
claude-flow swarm "Build complete e-commerce platform" \
  --strategy development \
  --mode hierarchical \
  --max-agents 8 \
  --parallel

# Analysis swarm
claude-flow swarm "Analyze codebase for improvements" \
  --strategy analysis \
  --output reports/analysis.json

# Testing swarm
claude-flow swarm "Create comprehensive test suite" \
  --strategy testing \
  --mode distributed
```

### 🎯 **SPARC Development System**
17 specialized development modes for every need:

```bash
# List all available modes
claude-flow sparc modes

# Test-driven development
claude-flow sparc tdd "User authentication with JWT"

# Research mode
claude-flow sparc run researcher "Best practices for microservices"

# Code review
claude-flow sparc run reviewer "Security audit of API endpoints"

# Architecture design
claude-flow sparc run architect "Design scalable event system"
```

### 💾 **Intelligent Memory System**
Persistent storage for cross-agent coordination:

```bash
# Store project context
claude-flow memory store "tech_stack" "React, Node.js, PostgreSQL"
claude-flow memory store "api_design" "RESTful with JWT auth"

# Agents automatically access memory
claude-flow sparc "implement user service using tech_stack and api_design from memory"

# Query and manage memory
claude-flow memory list
claude-flow memory get "tech_stack"
claude-flow memory export project-context.json
```

### 📊 **Advanced Task Orchestration**
Manage complex workflows with dependencies:

```bash
# Create workflow with dependencies
claude-flow task create "Setup database" --priority high
claude-flow task create "Build API" --depends-on "Setup database"
claude-flow task create "Create UI" --depends-on "Build API"
claude-flow task create "Write tests" --parallel

# Execute workflow
claude-flow task workflow execute

# Monitor progress
claude-flow monitor
```

## 🔥 **Powerful Examples**

### Example 1: Full Stack Application
```bash
# Initialize project
claude-flow init --sparc

# Phase 1: Research and design
claude-flow sparc run researcher "Research modern full-stack architectures"
claude-flow sparc run architect "Design scalable SaaS architecture"

# Phase 2: Implementation swarm
claude-flow swarm "Implement complete SaaS platform with:
- React/TypeScript frontend
- Node.js/Express backend  
- PostgreSQL with migrations
- Redis caching
- JWT authentication
- WebSocket real-time features
- Docker containerization" \
  --strategy development \
  --mode hierarchical \
  --max-agents 10 \
  --parallel

# Phase 3: Testing and deployment
claude-flow sparc run tester "Create E2E test suite"
claude-flow sparc run documenter "Generate API documentation"
```

### Example 2: Codebase Modernization
```bash
# Comprehensive analysis
claude-flow swarm "Analyze legacy codebase for:
- Code smells and anti-patterns
- Security vulnerabilities
- Performance bottlenecks
- Missing tests
- Outdated dependencies
- Architectural improvements" \
  --strategy analysis \
  --output reports/modernization-plan.json

# Implement improvements
claude-flow swarm "Modernize codebase based on analysis" \
  --strategy maintenance \
  --mode distributed \
  --max-agents 8
```

### Example 3: Microservices Development
```bash
# Design microservices
claude-flow sparc run architect "Design microservices for e-commerce"

# Parallel service development
claude-flow swarm "Develop microservices:
- User service with authentication
- Product catalog service
- Order management service
- Payment processing service
- Notification service
- API Gateway" \
  --strategy development \
  --parallel \
  --max-agents 12

# Integration testing
claude-flow sparc run tester "Create microservices integration tests"
```

## 📋 **Available Commands**

### Core Commands
- `init [--sparc]` - Initialize project with SPARC modes
- `start [--ui]` - Start orchestration system with optional web UI
- `status` - Show comprehensive system status
- `monitor` - Real-time monitoring dashboard

### Agent Management
- `agent spawn <type>` - Create specialized AI agent
- `agent list` - List all active agents
- `spawn <type>` - Quick agent creation (alias)

### Development Commands
- `sparc <task>` - Run SPARC orchestrator (default)
- `sparc run <mode> <task>` - Run specific SPARC mode
- `sparc tdd <feature>` - Test-driven development
- `swarm <objective> [options]` - Multi-agent swarm coordination

### Memory & Task Management
- `memory <subcommand>` - Manage persistent memory
- `task <subcommand>` - Create and manage tasks
- `workflow <file>` - Execute workflow files

### Additional Features
- `mcp <subcommand>` - MCP server management
- `claude <subcommand>` - Claude integration tools
- `session` - Terminal session management
- `repl` - Interactive REPL mode

## 🛠️ **Technical Details**

### What Was Fixed

1. **Ink Raw Mode Error**
   - Forces `--print` flag on all Claude invocations
   - Sets `CLAUDE_CODE_DISABLE_READLINE=1` environment variable
   - Handles non-TTY environments gracefully

2. **Quote Escaping Issues**
   - Changed `shell: true` to `shell: false` in process spawning
   - Direct argument passing instead of shell command strings
   - Proper handling of complex prompts with quotes

3. **SPARC Command Hanging**
   - Forces non-interactive mode in SPARC execution
   - Automatic TTY detection and handling

4. **Swarm Execution Problems**
   - Fixed command piping and process spawning
   - Better error handling and output capture

### Files Modified
- `/cli.js` - Entry point shell handling
- `/src/cli/simple-cli.ts` - Main CLI implementation
- `/src/cli/simple-commands/sparc.js` - SPARC command fixes
- `/src/cli/commands/claude.ts` - Claude command execution
- `/src/cli/simple-commands/swarm.js` - Swarm implementation
- `/src/cli/commands/swarm.ts` - TypeScript swarm handling

## 🤝 **Contributing**

1. Fork this repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Test in non-TTY environment to ensure compatibility
4. Commit changes (`git commit -m 'Add amazing feature'`)
5. Push to branch (`git push origin feature/amazing-feature`)
6. Open a Pull Request

## 📚 **Documentation**

- [Comprehensive Usage Guide](./USAGE-GUIDE.md) - Detailed workflows and examples
- [Technical Changes](./CHANGES-MADE.md) - All TTY-related modifications
- [Original README](./README-ORIGINAL.md) - Original claude-flow documentation

## 🐛 **Troubleshooting**

### Still getting TTY errors?
```bash
# Set environment variable
export CLAUDE_CODE_DISABLE_READLINE=1

# Verify you have the fixed version
claude-flow --version  # Should show from this fork
```

### No output from commands?
- Commands run in non-interactive mode with `--print`
- Output appears when command completes
- Check `ps aux | grep claude` to verify it's running

### Installation issues?
```bash
# Clean install
npm uninstall -g claude-flow
npm cache clean --force
npm install -g rroosshhaann/claude-flow-fixed
```

## 📜 **License**

MIT License - Same as original claude-flow

## 🙏 **Credits**

- Original [claude-flow](https://github.com/ruvnet/claude-flow) by [ruvnet](https://github.com/ruvnet)
- TTY fixes implemented based on:
  - [GitHub Issue #404](https://github.com/anthropics/claude-code/issues/404)
  - [Container Use PR #40](https://github.com/dagger/container-use/pull/40)
- Community feedback and testing

---

<div align="center">

**Ready to orchestrate AI agents without terminal errors?**

[⭐ Star this repo](https://github.com/rroosshhaann/claude-flow-fixed) • [🐛 Report Issue](https://github.com/rroosshhaann/claude-flow-fixed/issues) • [💡 Discussions](https://github.com/rroosshhaann/claude-flow-fixed/discussions)

</div>