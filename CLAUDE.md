# iOS Development Best Practices & Resources

## Core iOS Development Documentation
- https://developer.apple.com/documentation/
- https://developer.apple.com/documentation/swift
- https://developer.apple.com/documentation/uikit
- https://developer.apple.com/documentation/swiftui
- https://developer.apple.com/documentation/foundation
- https://developer.apple.com/documentation/combine

## Design Guidelines
- https://developer.apple.com/design/
- https://developer.apple.com/design/human-interface-guidelines/
- https://developer.apple.com/design/resources/

## Sample Code & Examples
- https://developer.apple.com/documentation/samplecode/
- https://developer.apple.com/documentation/Vision/classifying-images-for-categorization-and-search

## Architecture & Best Practices
- https://developer.apple.com/documentation/swift/choosing-between-structures-and-classes
- https://developer.apple.com/documentation/swift/maintaining-state-in-your-apps
- https://developer.apple.com/documentation/xcode/improving-your-app-s-performance

## Testing & Quality
- https://developer.apple.com/documentation/xctest
- https://developer.apple.com/documentation/xcode/running-tests-and-interpreting-results

## App Store & Distribution
- https://developer.apple.com/app-store/review/guidelines/
- https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases

## Security & Privacy
- https://developer.apple.com/documentation/security
- https://developer.apple.com/documentation/apptrackingtransparency

## Performance & Optimization
- https://developer.apple.com/documentation/xcode/improving-your-app-s-performance
- https://developer.apple.com/documentation/os/logging

# MCP Servers & Agents Configuration

## MCP Servers
- **Serena**: Project management and indexing MCP server
  - Usage: Project activation, large codebase indexing
  - Command: `uvx --from git+https://github.com/oraios/serena serena start-mcp-server`
  
- **Claude Monitor**: Usage monitoring tool (runs separately)
  - Usage: `claude-monitor --plan pro --view realtime`
  - Monitors token usage and limits

## Available Agents
1. **UI/UX Designer** - Comprehensive UI/UX design solutions (Custom)
2. **Code Review** - Comprehensive code reviews with quality, security, and performance analysis (Custom)
3. **Security Audit** - Security vulnerability assessment and remediation guidance (Custom)
4. **Optimize** - Performance analysis and code optimization recommendations (Custom)
5. **Lyra** - Prompt optimization specialist (207 downloads)
6. **Ultrathink** - Coordinator with 4 sub-agents (161 downloads)
7. **Update Claude.md Agent** - Auto-updates documentation (135 downloads)
8. **Analyze Codebase Agent** - Full codebase analysis (106 downloads)

## Setup Commands
- Run setup: `./setup.sh`
- Start Claude: `claude`
- Monitor usage: `claude-monitor`
- Manage MCP: `/mcp` in Claude CLI

# Important Instruction Reminders
Do what has been asked; nothing more, nothing less.
NEVER create files unless they're absolutely necessary for achieving your goal.
ALWAYS prefer editing an existing file to creating a new one.
NEVER proactively create documentation files (*.md) or README files. Only create documentation files if explicitly requested by the User.