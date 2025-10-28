# Grammar Agent for Outlook Emails

A Ruby-based grammar checking agent that helps you write better emails by providing real-time grammar, spelling, and style suggestions.

## Features

- ✅ Real-time grammar checking
- ✅ Spelling corrections
- ✅ Style and punctuation suggestions
- ✅ Readability improvements
- ✅ Multiple operation modes
- ✅ Colored, user-friendly output
- ✅ Integration with LanguageTool API

## Installation

1. Install dependencies:
```bash
bundle install
```

## Usage

The Grammar Agent supports three modes of operation:

### 1. Interactive Mode (Default)

Type or paste your email text directly:

```bash
./exe/grammar_agent
```

or

```bash
./exe/grammar_agent --mode interactive
```

Then enter your text and type `END` on a new line when done.

### 2. Clipboard Monitoring Mode

Automatically checks text copied to clipboard:

```bash
./exe/grammar_agent --mode clipboard
```

This mode continuously monitors your clipboard. When you copy email text in Outlook (or any application), it will automatically check the grammar and display suggestions.

**Perfect for Outlook workflow:**
1. Start the agent in clipboard mode
2. Write your email in Outlook
3. Select and copy the text (Ctrl+C / Cmd+C)
4. View grammar suggestions in the terminal
5. Make corrections in Outlook
6. Repeat as needed

### 3. File Mode

Check grammar in a text file:

```bash
./exe/grammar_agent --file path/to/email.txt
```

## Options

```
-m, --mode MODE          Mode: interactive, clipboard, or file (default: interactive)
-f, --file FILE          Check grammar in a file
-l, --language LANG      Language code (default: en-US)
-i, --interval SECONDS   Clipboard monitoring interval in seconds (default: 2)
-h, --help              Show help message
-v, --version           Show version
```

## Examples

### Check a draft email file:
```bash
./exe/grammar_agent -f my_email_draft.txt
```

### Monitor clipboard with custom interval:
```bash
./exe/grammar_agent -m clipboard -i 3
```

### Check text in different language:
```bash
./exe/grammar_agent -l en-GB
```

## How It Works

1. **Text Input**: Receives text via interactive input, clipboard, or file
2. **Grammar Analysis**: Sends text to LanguageTool API for analysis
3. **Suggestion Display**: Shows issues with:
   - Issue type and category
   - Error context with highlighting
   - Suggested corrections
   - Summary by category

## Output Format

The agent provides detailed, color-coded output:

- 🔴 **Red**: Errors and problematic text
- 🟡 **Yellow**: Warnings and messages
- 🟢 **Green**: Suggestions and success messages
- 🔵 **Blue**: Style suggestions
- 🔷 **Cyan**: Headers and information

## Example Output

```
================================================================================
Grammar Check Results
================================================================================

1. [Grammar] Addition/Omission
   Possible missing article found.
   Context: I have question about the project.
   Suggestions: "a question", "questions"

2. [Typographical] Whitespace
   Don't put a space before the full stop.
   Context: This is important .
   Suggestions: "important."

================================================================================
Total issues found: 2

Summary by Category:
  • Grammar: 1 issue(s)
  • Typographical: 1 issue(s)
```

## Integration with Outlook

### Recommended Workflow:

1. **Start the agent** in clipboard mode:
   ```bash
   ./exe/grammar_agent -m clipboard
   ```

2. **Write your email** in Outlook as usual

3. **Check grammar** by selecting all text (Ctrl+A) and copying (Ctrl+C)

4. **Review suggestions** in the terminal

5. **Make corrections** in Outlook based on suggestions

6. **Repeat** until satisfied with the email

### Tips:

- Keep the terminal visible while writing emails
- Copy text frequently to get real-time feedback
- Use interactive mode for drafting emails before pasting into Outlook
- Save common email templates as files and check them with file mode

## API Information

This agent uses the public LanguageTool API (https://api.languagetoolplus.com/v2). 

**Note**: The public API has rate limits. For heavy usage, consider:
- Setting up a local LanguageTool server
- Using the premium LanguageTool API
- Modifying the code to use alternative grammar checking services

## Troubleshooting

### Clipboard not working on Linux:
Install xclip or xsel:
```bash
sudo apt-get install xclip
# or
sudo apt-get install xsel
```

### API errors:
- Check your internet connection
- Verify the API is accessible
- Consider rate limiting if checking frequently

### No suggestions appearing:
- Ensure text is long enough (>10 characters)
- Check that text contains actual sentences
- Verify the language setting matches your text

## Development

Run tests:
```bash
rake test
```

## License

Same as the parent IRB project (Ruby License, BSD-2-Clause)

## Contributing

Bug reports and pull requests are welcome!
