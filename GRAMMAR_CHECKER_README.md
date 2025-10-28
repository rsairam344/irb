# Email Grammar Checker

An interactive Ruby-based email composer with real-time grammar checking that provides suggestions as you type.

## Features

✨ **Real-time Grammar Checking** - Get instant feedback as you compose your email
🎯 **Smart Suggestions** - Receive helpful corrections for common mistakes
🎨 **Color-coded Feedback** - Easy-to-read visual indicators for issues
📝 **Comprehensive Rules** - Covers spelling, grammar, punctuation, and style

## Installation

This grammar checker is built as part of the IRB Ruby project. To use it:

1. Ensure you have Ruby 2.5 or higher installed:
   ```bash
   ruby --version
   ```

2. Install dependencies:
   ```bash
   bundle install
   ```

## Usage

### Interactive Email Composer

Run the email composer:
```bash
./exe/email_composer
```

Or:
```bash
ruby exe/email_composer
```

### Using the Grammar Checker in Your Code

```ruby
require_relative 'lib/grammar_checker'

# Check a text string
text = "I recieve your email yesterday."
issues = GrammarChecker.check(text)

issues.each do |issue|
  puts "Issue: #{issue[:message]}"
  puts "Found: #{issue[:match]}"
  puts "Suggestion: #{issue[:suggestion]}" if issue[:suggestion]
end
```

## Grammar Rules Covered

### Spelling Mistakes
- ❌ recieve → ✅ receive
- ❌ occured → ✅ occurred
- ❌ seperate → ✅ separate
- ❌ definately → ✅ definitely
- ❌ accomodate → ✅ accommodate

### Common Grammar Mistakes
- ❌ could of → ✅ could have
- ❌ would of → ✅ would have
- ❌ should of → ✅ should have
- ❌ better then → ✅ better than
- ❌ will effect → ✅ will affect

### Homophones (Context-aware)
- its vs it's
- your vs you're
- their vs they're vs there
- loose vs lose

### Punctuation & Formatting
- Double spaces
- Missing space after punctuation
- Space before punctuation
- Multiple punctuation marks
- Capitalization after periods
- Lowercase at start of sentence

### Other Issues
- Word repetition detection
- Sentence structure validation

## How It Works

The grammar checker uses a rule-based engine that:

1. **Pattern Matching** - Uses regular expressions to identify potential issues
2. **Context Analysis** - Examines surrounding text for context-aware suggestions
3. **Real-time Feedback** - Provides immediate feedback as you type
4. **Suggestion Generation** - Offers corrections when available

## Example Session

```
╔═══════════════════════════════════════════════════════════╗
║         Email Composer with Grammar Checking             ║
╚═══════════════════════════════════════════════════════════╝

Subject:
> Meeting Followup

Email Body:
(Type your email. Press Ctrl+D or type 'END' on a new line when finished)

1. Hi team,
2. I recieve your feedback yesterday.

  ⚠ Issues on line 2:
    • Common spelling mistake
      Found: 'recieve'
      Suggestion: receive

3. We could of done better.

  ⚠ Issues on line 3:
    • Incorrect phrase
      Found: 'could of'
      Suggestion: could have

4. END
```

## Testing

Run the test suite to verify the grammar checker:

```bash
ruby test_grammar_checker.rb
```

This will test various grammar rules and display the results.

## Architecture

```
lib/
├── grammar_checker.rb           # Main module
├── email_composer.rb            # Interactive composer
└── grammar_checker/
    ├── rule.rb                  # Rule class definition
    └── rules_engine.rb          # Rules engine with all grammar rules

exe/
└── email_composer               # Executable script

test_grammar_checker.rb          # Test script
```

## Extending the Grammar Checker

To add new grammar rules, edit `lib/grammar_checker/rules_engine.rb`:

```ruby
add_rule(
  name: 'your_rule_name',
  pattern: /your_regex_pattern/,
  message: 'Description of the issue',
  suggestion: 'Suggested correction'  # Optional
)
```

### Dynamic Suggestions

For context-dependent suggestions, use a lambda:

```ruby
add_rule(
  name: 'word_repetition',
  pattern: /\b(\w+)\s+\1\b/i,
  message: 'Repeated word detected',
  suggestion: ->(match) { match.is_a?(Array) ? match[0] : match }
)
```

## Limitations

- Rule-based approach (not AI-powered)
- English language only
- May produce false positives in some contexts
- Does not understand complex sentence structures

## Future Enhancements

- [ ] Add more grammar rules
- [ ] Support for multiple languages
- [ ] Integration with external grammar APIs
- [ ] Custom rule configuration
- [ ] Export email to file
- [ ] Email template support
- [ ] Undo/redo functionality

## Contributing

To contribute new grammar rules or improvements:

1. Add your rule to `rules_engine.rb`
2. Test it with various examples
3. Update this README with the new rule
4. Submit a pull request

## License

This grammar checker is part of the IRB project and follows the same license terms (Ruby License / BSD-2-Clause).

## Support

For issues or questions, please refer to the main IRB project documentation.

---

**Happy Writing! ✍️**
