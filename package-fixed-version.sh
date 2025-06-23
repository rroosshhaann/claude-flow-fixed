#!/bin/bash
# Script to package the fixed version of claude-flow for distribution

echo "🚀 Packaging claude-flow fixed version..."

# Clean up any previous builds
echo "📦 Cleaning previous builds..."
rm -rf dist/
rm -f claude-flow-*.tgz

# Ensure all dependencies are installed
echo "📦 Installing dependencies..."
npm install

# Create the package
echo "📦 Creating npm package..."
npm pack

# Get the package name
PACKAGE_FILE=$(ls claude-flow-*.tgz | head -1)

echo "✅ Package created: $PACKAGE_FILE"
echo ""
echo "📋 To install on another machine:"
echo "  1. Copy $PACKAGE_FILE to the target machine"
echo "  2. Run: npm install -g $PACKAGE_FILE"
echo ""
echo "📋 Or install directly from git:"
echo "  npm install -g git+https://github.com/yourusername/claude-flow-fixed.git"
echo ""
echo "📋 Key fixes included:"
echo "  ✓ Ink raw mode error fixed"
echo "  ✓ Works in WSL, SSH, VS Code terminal"
echo "  ✓ SPARC commands use --print flag"
echo "  ✓ Proper quote handling"
echo "  ✓ No shell interpretation issues"