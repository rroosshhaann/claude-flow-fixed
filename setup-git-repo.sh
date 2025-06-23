#!/bin/bash
# Script to set up Git repository for claude-flow-fixed

echo "🚀 Setting up Git repository for claude-flow-fixed..."
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing git repository..."
    git init
fi

# Replace README.md with our complete version
echo "📝 Updating README.md..."
cp README-COMPLETE.md README.md

# Ensure .gitignore exists
if [ ! -f .gitignore ]; then
    echo "📝 Creating .gitignore..."
    cat > .gitignore << EOF
node_modules/
dist/
*.log
.env
.DS_Store
*.tgz
.vscode/
.idea/
coverage/
.nyc_output/
EOF
fi

# Stage all changes
echo "📦 Staging changes..."
git add .

# Create commit
echo "💾 Creating commit..."
git commit -m "Fix TTY/Ink raw mode issues for WSL and VS Code terminals

- Force --print flag for non-interactive mode
- Set CLAUDE_CODE_DISABLE_READLINE=1 environment variable  
- Fix shell quote escaping with shell:false
- Update SPARC to always use non-interactive mode
- Add comprehensive documentation and usage guides

Fixes the 'Raw mode is not supported' error when using claude-flow
in WSL, SSH sessions, VS Code terminals, and other non-standard
TTY environments."

echo ""
echo "✅ Git repository is ready!"
echo ""
echo "📋 Next steps:"
echo "1. Create a new repository on GitHub named 'claude-flow-fixed'"
echo "2. Add the remote:"
echo "   git remote add origin https://github.com/YOUR-USERNAME/claude-flow-fixed.git"
echo "3. Push to GitHub:"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "4. Update README-COMPLETE.md and README.md:"
echo "   - Replace 'yourusername' with your actual GitHub username"
echo "   - Update any other custom information"
echo ""
echo "5. Tag the release:"
echo "   git tag -a v1.0.72-fixed -m 'TTY/Ink fixes for all environments'"
echo "   git push origin v1.0.72-fixed"
echo ""
echo "📦 Installation command for others:"
echo "   npm install -g YOUR-USERNAME/claude-flow-fixed"