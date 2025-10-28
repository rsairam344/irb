# Grammar Agent - Quick Start Guide

## 🚀 Quick Start (3 Steps)

### 1. Install Dependencies
```bash
bundle install
```

### 2. Run the Agent
```bash
./exe/grammar_agent
```

### 3. Test with Sample Email
```bash
./exe/grammar_agent -f examples/sample_email.txt
```

## 📧 Outlook Integration Workflow

### Method 1: Clipboard Monitoring (Recommended)

1. **Start the agent:**
   ```bash
   ./exe/grammar_agent -m clipboard
   ```

2. **In Outlook:**
   - Write your email
   - Select all text (Ctrl+A / Cmd+A)
   - Copy (Ctrl+C / Cmd+C)

3. **Check terminal** for grammar suggestions

4. **Fix issues** in Outlook and repeat

### Method 2: Interactive Mode

1. **Start the agent:**
   ```bash
   ./exe/grammar_agent
   ```

2. **Paste your email text** and type `END` on a new line

3. **Review suggestions**

4. **Copy corrected text** back to Outlook

### Method 3: File-Based

1. **Save email as text file** from Outlook

2. **Check the file:**
   ```bash
   ./exe/grammar_agent -f my_email.txt
   ```

3. **Make corrections** and re-check

## 🎯 Common Use Cases

### Check a draft email:
```bash
./exe/grammar_agent -f draft.txt
```

### Monitor clipboard every 3 seconds:
```bash
./exe/grammar_agent -m clipboard -i 3
```

### Check British English:
```bash
./exe/grammar_agent -l en-GB
```

### Interactive session:
```bash
./exe/grammar_agent -m interactive
```

## 📊 Understanding the Output

### Issue Types:
- 🔴 **Error** - Grammar or spelling mistakes
- 🟡 **Warning** - Potential issues
- 🔵 **Style** - Style improvements
- ⚪ **Other** - Miscellaneous suggestions

### Output Sections:
1. **Issue number and category**
2. **Error message** - What's wrong
3. **Context** - Text with error highlighted in red
4. **Suggestions** - Recommended corrections
5. **Summary** - Issues grouped by category

## 💡 Tips

### For Best Results:
- ✅ Copy complete sentences or paragraphs
- ✅ Include proper punctuation
- ✅ Check text after major edits
- ✅ Review all suggestions before applying

### Avoid:
- ❌ Very short text (< 10 characters)
- ❌ Code snippets or technical jargon
- ❌ Checking too frequently (API rate limits)

## 🔧 Troubleshooting

### No suggestions appearing?
- Ensure text is long enough
- Check internet connection
- Verify language setting matches your text

### Clipboard not working?
- **Linux**: Install xclip (`sudo apt-get install xclip`)
- **macOS**: Should work out of the box
- **Windows**: Should work out of the box

### API errors?
- Check internet connection
- Wait a few minutes (rate limiting)
- Try again with shorter text

## 📚 More Information

- Full documentation: `README_GRAMMAR_AGENT.md`
- Setup guide: `SETUP_INSTRUCTIONS.md`
- Configuration: `config/grammar_agent_config.yml`

## 🆘 Help

Show all options:
```bash
./exe/grammar_agent --help
```

Show version:
```bash
./exe/grammar_agent --version
```

## 🎬 Demo

Run the demo to see examples:
```bash
ruby examples/demo_usage.rb
```

---

**Happy writing! 📝✨**
