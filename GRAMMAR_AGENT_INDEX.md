# Grammar Agent - Documentation Index

Welcome to the Grammar Agent documentation! This index will help you find the information you need.

## 🚀 Getting Started

**New to Grammar Agent? Start here:**

1. **[SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md)** - Install Ruby and dependencies
2. **[QUICK_START.md](QUICK_START.md)** - Get up and running in 3 steps
3. **[EXAMPLES.md](EXAMPLES.md)** - See practical usage examples

## 📚 Documentation

### For Users

| Document | Purpose | When to Read |
|----------|---------|--------------|
| **[QUICK_START.md](QUICK_START.md)** | Quick reference guide | When you need a quick reminder |
| **[README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md)** | Complete user guide | For comprehensive information |
| **[EXAMPLES.md](EXAMPLES.md)** | Usage examples | To learn by example |
| **[SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md)** | Installation guide | When setting up for the first time |

### For Developers

| Document | Purpose | When to Read |
|----------|---------|--------------|
| **[ARCHITECTURE.md](ARCHITECTURE.md)** | Technical architecture | To understand system design |
| **[GRAMMAR_AGENT_SUMMARY.md](GRAMMAR_AGENT_SUMMARY.md)** | Project overview | For a high-level understanding |

## 📖 Documentation by Topic

### Installation & Setup
- [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md) - Complete setup guide
  - Ruby installation
  - Dependency installation
  - Platform-specific instructions
  - Troubleshooting

### Basic Usage
- [QUICK_START.md](QUICK_START.md) - Quick reference
  - 3-step quick start
  - Common commands
  - Outlook integration workflow
  - Tips and tricks

### Detailed Usage
- [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md) - Full documentation
  - All features explained
  - Command-line options
  - Configuration
  - Integration guide

### Examples & Tutorials
- [EXAMPLES.md](EXAMPLES.md) - Practical examples
  - Basic usage examples
  - Outlook integration scenarios
  - Advanced usage patterns
  - Real-world use cases
  - Programmatic usage

### Technical Details
- [ARCHITECTURE.md](ARCHITECTURE.md) - System architecture
  - Component overview
  - Data flow
  - API integration
  - Class diagrams
  - Extension points

### Project Overview
- [GRAMMAR_AGENT_SUMMARY.md](GRAMMAR_AGENT_SUMMARY.md) - Project summary
  - Feature overview
  - Project structure
  - Quick reference
  - Key benefits

## 🎯 Quick Navigation by Task

### "I want to..."

#### Install the Grammar Agent
→ [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md)

#### Get started quickly
→ [QUICK_START.md](QUICK_START.md)

#### Use it with Outlook
→ [QUICK_START.md](QUICK_START.md#-outlook-integration-workflow)  
→ [EXAMPLES.md](EXAMPLES.md#outlook-integration)

#### See usage examples
→ [EXAMPLES.md](EXAMPLES.md)

#### Understand all features
→ [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md)

#### Learn the architecture
→ [ARCHITECTURE.md](ARCHITECTURE.md)

#### Troubleshoot issues
→ [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md#troubleshooting)  
→ [QUICK_START.md](QUICK_START.md#-troubleshooting)

#### Configure the agent
→ [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md)  
→ `config/grammar_agent_config.yml`

#### Use it programmatically
→ [EXAMPLES.md](EXAMPLES.md#programmatic-usage)

#### Contribute to the project
→ [ARCHITECTURE.md](ARCHITECTURE.md#extensibility)

## 📁 Source Code

### Core Files

```
lib/
├── grammar_agent.rb                    # Main module entry point
└── grammar_agent/
    ├── version.rb                      # Version information
    ├── grammar_checker.rb              # API integration & checking logic
    ├── suggestion_formatter.rb         # Output formatting & display
    └── agent.rb                        # Core agent & mode handling
```

### Executable

```
exe/
└── grammar_agent                       # Command-line interface
```

### Tests

```
test/
└── grammar_agent_test.rb              # Unit tests
```

### Examples

```
examples/
├── sample_email.txt                   # Sample email with errors
└── demo_usage.rb                      # Demo script
```

### Configuration

```
config/
└── grammar_agent_config.yml           # Configuration file
```

## 🎓 Learning Path

### Beginner Path

1. Read [QUICK_START.md](QUICK_START.md) (5 minutes)
2. Follow setup in [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md) (10 minutes)
3. Try the sample: `./exe/grammar_agent -f examples/sample_email.txt`
4. Experiment with interactive mode: `./exe/grammar_agent`
5. Review basic examples in [EXAMPLES.md](EXAMPLES.md#basic-usage)

### Intermediate Path

1. Complete Beginner Path
2. Read [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md) (15 minutes)
3. Set up Outlook integration from [QUICK_START.md](QUICK_START.md#-outlook-integration-workflow)
4. Try clipboard mode: `./exe/grammar_agent -m clipboard`
5. Review Outlook scenarios in [EXAMPLES.md](EXAMPLES.md#outlook-integration)
6. Customize `config/grammar_agent_config.yml`

### Advanced Path

1. Complete Intermediate Path
2. Read [ARCHITECTURE.md](ARCHITECTURE.md) (20 minutes)
3. Review programmatic usage in [EXAMPLES.md](EXAMPLES.md#programmatic-usage)
4. Study source code in `lib/grammar_agent/`
5. Run and modify `examples/demo_usage.rb`
6. Write custom integrations
7. Contribute improvements

## 🔍 Search by Keyword

### Commands
- Interactive mode → [QUICK_START.md](QUICK_START.md), [EXAMPLES.md](EXAMPLES.md#example-1-interactive-mode)
- Clipboard mode → [QUICK_START.md](QUICK_START.md), [EXAMPLES.md](EXAMPLES.md#example-3-clipboard-mode)
- File mode → [QUICK_START.md](QUICK_START.md), [EXAMPLES.md](EXAMPLES.md#example-2-file-mode)

### Features
- Grammar checking → [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md#features)
- Spelling → [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md#features)
- Style suggestions → [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md#features)
- Multi-language → [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md), [EXAMPLES.md](EXAMPLES.md#example-4-different-languages)

### Integration
- Outlook → [QUICK_START.md](QUICK_START.md#-outlook-integration-workflow), [EXAMPLES.md](EXAMPLES.md#outlook-integration)
- API → [ARCHITECTURE.md](ARCHITECTURE.md#api-integration)
- Programmatic → [EXAMPLES.md](EXAMPLES.md#programmatic-usage)

### Configuration
- Settings → `config/grammar_agent_config.yml`
- Languages → [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md)
- Customization → [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md)

### Troubleshooting
- Installation issues → [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md#troubleshooting)
- Runtime issues → [QUICK_START.md](QUICK_START.md#-troubleshooting)
- API issues → [EXAMPLES.md](EXAMPLES.md#troubleshooting-examples)

## 📊 Documentation Stats

| Document | Size | Reading Time | Audience |
|----------|------|--------------|----------|
| QUICK_START.md | ~3 KB | 5 min | All users |
| README_GRAMMAR_AGENT.md | ~8 KB | 15 min | All users |
| EXAMPLES.md | ~12 KB | 20 min | All users |
| SETUP_INSTRUCTIONS.md | ~3 KB | 10 min | New users |
| ARCHITECTURE.md | ~15 KB | 30 min | Developers |
| GRAMMAR_AGENT_SUMMARY.md | ~10 KB | 15 min | All users |

## 🎯 Common Scenarios

### Scenario 1: First Time User
1. [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md) - Install
2. [QUICK_START.md](QUICK_START.md) - Learn basics
3. Try: `./exe/grammar_agent -f examples/sample_email.txt`

### Scenario 2: Outlook User
1. [QUICK_START.md](QUICK_START.md#-outlook-integration-workflow) - Integration guide
2. [EXAMPLES.md](EXAMPLES.md#outlook-integration) - Detailed examples
3. Try: `./exe/grammar_agent -m clipboard`

### Scenario 3: Developer
1. [ARCHITECTURE.md](ARCHITECTURE.md) - Understand design
2. [EXAMPLES.md](EXAMPLES.md#programmatic-usage) - Code examples
3. Review: `lib/grammar_agent/` source code

### Scenario 4: Troubleshooting
1. [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md#troubleshooting) - Setup issues
2. [QUICK_START.md](QUICK_START.md#-troubleshooting) - Usage issues
3. [EXAMPLES.md](EXAMPLES.md#troubleshooting-examples) - Specific problems

## 🔗 External Resources

- **LanguageTool API**: https://languagetool.org/http-api/
- **Ruby Documentation**: https://ruby-doc.org/
- **HTTParty Gem**: https://github.com/jnunemaker/httparty
- **Clipboard Gem**: https://github.com/janlelis/clipboard
- **Colorize Gem**: https://github.com/fazibear/colorize

## 📞 Getting Help

1. **Check documentation** - Use this index to find relevant docs
2. **Review examples** - [EXAMPLES.md](EXAMPLES.md) has many scenarios
3. **Check troubleshooting** - Multiple docs have troubleshooting sections
4. **Review source code** - Code is well-commented in `lib/grammar_agent/`

## 🎉 Quick Commands Reference

```bash
# Show help
./exe/grammar_agent --help

# Show version
./exe/grammar_agent --version

# Interactive mode
./exe/grammar_agent

# Clipboard monitoring
./exe/grammar_agent -m clipboard

# Check a file
./exe/grammar_agent -f email.txt

# Different language
./exe/grammar_agent -l en-GB

# Custom interval
./exe/grammar_agent -m clipboard -i 5

# Run demo
ruby examples/demo_usage.rb

# Run tests
ruby test/grammar_agent_test.rb
```

## 📝 Document Descriptions

### QUICK_START.md
**Best for:** Quick reference and common tasks  
**Contains:** 3-step start, Outlook workflow, common commands, tips

### README_GRAMMAR_AGENT.md
**Best for:** Comprehensive understanding  
**Contains:** All features, full usage guide, integration details

### EXAMPLES.md
**Best for:** Learning by example  
**Contains:** Basic to advanced examples, real-world scenarios, code samples

### SETUP_INSTRUCTIONS.md
**Best for:** Installation and setup  
**Contains:** Prerequisites, installation steps, platform-specific instructions

### ARCHITECTURE.md
**Best for:** Technical understanding  
**Contains:** System design, components, data flow, API details

### GRAMMAR_AGENT_SUMMARY.md
**Best for:** Project overview  
**Contains:** Feature summary, structure, quick reference, stats

---

## 🚀 Ready to Start?

**Complete beginner?**  
→ Start with [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md)

**Want to jump in quickly?**  
→ Go to [QUICK_START.md](QUICK_START.md)

**Need examples?**  
→ Check [EXAMPLES.md](EXAMPLES.md)

**Want full details?**  
→ Read [README_GRAMMAR_AGENT.md](README_GRAMMAR_AGENT.md)

---

**Happy writing! 📝✨**
