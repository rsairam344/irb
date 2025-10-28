# Grammar Agent Setup Instructions

## Prerequisites

This Grammar Agent requires Ruby to be installed on your system.

### Installing Ruby

#### On Ubuntu/Debian:
```bash
sudo apt-get update
sudo apt-get install ruby-full
```

#### On macOS:
```bash
brew install ruby
```

#### On Windows:
Download and install from [RubyInstaller](https://rubyinstaller.org/)

### Verify Ruby Installation:
```bash
ruby --version
# Should show Ruby 2.5 or higher
```

## Installation Steps

1. **Install Bundler** (if not already installed):
```bash
gem install bundler
```

2. **Install Dependencies**:
```bash
cd /vercel/sandbox
bundle install
```

This will install:
- `httparty` - For API communication
- `clipboard` - For clipboard monitoring
- `colorize` - For colored terminal output

### Linux-specific: Clipboard Support

On Linux, you need xclip or xsel for clipboard functionality:

```bash
# Ubuntu/Debian
sudo apt-get install xclip

# Or alternatively
sudo apt-get install xsel
```

## Running the Grammar Agent

### Quick Start

1. **Interactive Mode** (recommended for first-time users):
```bash
./exe/grammar_agent
```

2. **Test with Sample Email**:
```bash
./exe/grammar_agent -f examples/sample_email.txt
```

3. **Clipboard Monitoring** (for Outlook integration):
```bash
./exe/grammar_agent -m clipboard
```

## Running Tests

```bash
cd /vercel/sandbox
rake test
# or
ruby test/grammar_agent_test.rb
```

## Troubleshooting

### "bundle: command not found"
Install bundler:
```bash
gem install bundler
```

### "cannot load such file -- httparty"
Install dependencies:
```bash
bundle install
```

### Clipboard not working on Linux
Install xclip:
```bash
sudo apt-get install xclip
```

### API rate limiting
The free LanguageTool API has rate limits. If you encounter issues:
- Wait a few minutes between checks
- Consider setting up a local LanguageTool server
- Use the premium API for unlimited access

## Next Steps

Once setup is complete, refer to `README_GRAMMAR_AGENT.md` for detailed usage instructions and Outlook integration workflow.
