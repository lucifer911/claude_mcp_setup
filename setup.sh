#!/bin/bash

echo "🚀 Setting up Claude CLI Development Environment..."

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "📦 Installing uv (Python package manager)..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    source $HOME/.local/bin/env
fi

# Install Claude Code Usage Monitor
echo "📊 Installing Claude Code Usage Monitor..."
uv tool install claude-monitor

# Install Serena MCP (will be available via uvx)
echo "🔧 Serena MCP will be installed automatically when first used"

# Install popular agents from claudecodecommands.directory
echo "🤖 Setting up Claude Code Command Agents..."

# Create agents directory
mkdir -p ~/.claude/agents

# Install custom agents
echo "📱 Installing custom agents..."
for agent in ui-ux-designer.claude code-review.claude security-audit.claude optimize.claude; do
    if [ -f "$agent" ]; then
        echo "  - Installing $(basename "$agent" .claude) agent..."
        cp "$agent" ~/.claude/agents/
    fi
done

# Note: Other agents from claudecodecommands.directory can be downloaded separately

# Add MCP servers to Claude CLI
echo "⚙️  Configuring MCP servers..."

# Add Serena MCP
claude mcp add serena --scope project -- uvx --from git+https://github.com/oraios/serena serena start-mcp-server

# Note: Claude Monitor runs as a separate monitoring tool, not an MCP server
echo "💡 Claude Monitor can be run separately with: claude-monitor"

# Force Claude CLI to recognize new agents by clearing cache
echo "🔄 Refreshing Claude CLI agent cache..."
rm -rf ~/.claude/cache 2>/dev/null || true

# Verify agents were installed
echo "✅ Verifying agent installation..."
agent_count=$(ls ~/.claude/agents/*.claude 2>/dev/null | wc -l)
echo "📱 Installed $agent_count custom agents"

echo "✅ Setup complete!"
echo ""
echo "📋 Next steps:"
echo "1. Run 'claude' to start Claude CLI (agents should now be visible)"
echo "2. Run 'claude-monitor' in a separate terminal for usage monitoring"
echo "3. Use /mcp command to manage MCP servers"
echo ""
echo "🤖 Your custom agents:"
echo "- UI/UX Designer: Comprehensive design solutions"
echo "- Code Review: Quality, security, and performance analysis"
echo "- Security Audit: Vulnerability assessment and remediation"
echo "- Optimize: Performance analysis and optimization"
echo ""
echo "💡 If agents don't appear, restart Claude CLI completely!"