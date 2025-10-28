# Quick Start Guide - Email Grammar Checker

## 🚀 Getting Started

### Prerequisites
- Ruby 2.5 or higher

### Installation
```bash
# Install dependencies
bundle install
```

## 📖 Usage Options

### Option 1: Interactive Email Composer (Recommended)
Compose emails with real-time grammar checking:

```bash
./exe/email_composer
```

**How it works:**
1. Enter your email subject
2. Type your email body line by line
3. Get instant grammar feedback as you type
4. Type `END` or press Ctrl+D when finished
5. Review the final summary with all issues highlighted

### Option 2: Demo Mode
See the grammar checker in action with pre-defined examples:

```bash
ruby demo_grammar_checker.rb
```

This will show you how the checker detects various grammar issues.

### Option 3: Use in Your Ruby Code
Integrate the grammar checker into your own Ruby applications:

```ruby
require_relative 'lib/grammar_checker'

text = "I recieve your email yesterday."
issues = GrammarChecker.check(text)

issues.each do |issue|
  puts "#{issue[:message]}: '#{issue[:match]}'"
  puts "Suggestion: #{issue[:suggestion]}" if issue[:suggestion]
end
```

## 🎯 What It Checks

- ✅ Spelling mistakes (receive, occurred, definitely, etc.)
- ✅ Grammar errors (could of → could have)
- ✅ Homophones (your/you're, its/it's, their/they're)
- ✅ Punctuation issues
- ✅ Capitalization
- ✅ Word repetition
- ✅ Common phrase mistakes

## 📝 Example

**Input:**
```
Subject: Meeting Followup
Body: I recieve your feedback. We could of done better.
```

**Output:**
```
⚠ Grammar issues found:
1. Common spelling mistake
   Found: 'recieve'
   Suggestion: receive

2. Incorrect phrase
   Found: 'could of'
   Suggestion: could have
```

## 🔧 Testing

Run the test suite:
```bash
ruby test_grammar_checker.rb
```

## 📚 More Information

See [GRAMMAR_CHECKER_README.md](GRAMMAR_CHECKER_README.md) for detailed documentation.

## 💡 Tips

- The checker works best with complete sentences
- Some suggestions are context-aware
- Review all suggestions - they may not always apply to your specific context
- You can extend the rules by editing `lib/grammar_checker/rules_engine.rb`

---

**Happy writing! ✍️**
