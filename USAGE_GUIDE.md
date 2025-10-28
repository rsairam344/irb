# Email Grammar Checker - Usage Guide

## 🎯 Three Ways to Use the Grammar Checker

---

## 1️⃣ Interactive Email Composer (Best for Writing Emails)

### Start the Composer
```bash
./exe/email_composer
```

### What You'll See
```
╔═══════════════════════════════════════════════════════════╗
║         Email Composer with Grammar Checking             ║
╚═══════════════════════════════════════════════════════════╝

Subject:
> _
```

### How to Use
1. **Type your subject** and press Enter
2. **Type your email body** line by line
3. **Get instant feedback** on each line
4. **Type `END`** or press **Ctrl+D** when finished
5. **Review the summary** with all issues highlighted

### Example Session
```
Subject:
> Project Update

✓ No grammar issues found in Subject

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

4. Thanks!
5. END
```

---

## 2️⃣ Demo Mode (See Examples)

### Run the Demo
```bash
ruby demo_grammar_checker.rb
```

### What It Does
- Shows 10+ example sentences with grammar issues
- Demonstrates how each rule works
- Color-coded output for easy reading
- Perfect for learning what the checker can detect

### Sample Output
```
╔═══════════════════════════════════════════════════════════╗
║         Grammar Checker Demo                             ║
╚═══════════════════════════════════════════════════════════╝

Testing: Spelling mistake
Text: "I recieve your email yesterday."

✗ Found 1 issue(s):
  1. Common spelling mistake
     Found: 'recieve'
     Suggestion: receive

─────────────────────────────────────────────────────────────
```

---

## 3️⃣ API Mode (Use in Your Code)

### Basic Usage
```ruby
require_relative 'lib/grammar_checker'

# Check any text
text = "I recieve your email yesterday."
issues = GrammarChecker.check(text)

# Process the issues
issues.each do |issue|
  puts "Issue: #{issue[:message]}"
  puts "Found: '#{issue[:match]}'"
  puts "Suggestion: #{issue[:suggestion]}" if issue[:suggestion]
end
```

### Run Example Script
```bash
ruby example_usage.rb
```

### Advanced Usage
```ruby
require_relative 'lib/grammar_checker'

# Check email subject
subject = "Meeting followup"
subject_issues = GrammarChecker.check(subject)

# Check email body
body = <<~EMAIL
  Hi team,
  I recieve your feedback.
  We could of done better.
EMAIL

body_issues = GrammarChecker.check(body)

# Count total issues
total_issues = subject_issues.length + body_issues.length
puts "Total issues found: #{total_issues}"

# Get specific suggestions
body_issues.each do |issue|
  if issue[:suggestion]
    puts "Replace '#{issue[:match]}' with '#{issue[:suggestion]}'"
  end
end
```

---

## 📋 What Gets Checked

### ✅ Spelling Mistakes
- recieve → receive
- occured → occurred
- seperate → separate
- definately → definitely
- accomodate → accommodate

### ✅ Grammar Errors
- could of → could have
- would of → would have
- should of → should have
- better then → better than
- will effect → will affect

### ✅ Homophones (Context-aware)
- your vs you're
- its vs it's
- their vs they're
- loose vs lose

### ✅ Punctuation Issues
- Missing space after punctuation
- Space before punctuation
- Multiple punctuation marks
- Double spaces

### ✅ Capitalization
- Lowercase at start of sentence
- Lowercase after period

### ✅ Other Issues
- Word repetition (the the)
- Common phrase mistakes

---

## 🎨 Understanding the Output

### Color Coding
- 🔴 **Red Text** = Error or issue found
- 🟢 **Green Text** = Suggestion or success
- 🟡 **Yellow Text** = Warning or info
- 🔵 **Blue Text** = Section headers
- 🔷 **Cyan Text** = Decorative borders

### Issue Structure
Each issue contains:
```ruby
{
  rule: "rule_name",           # Internal rule identifier
  match: "the matched text",   # The problematic text found
  position: [start, end],      # Position in the text
  message: "Description",      # What's wrong
  suggestion: "correction"     # How to fix it (optional)
}
```

---

## 💡 Tips for Best Results

### ✅ DO:
- Write complete sentences
- Use proper punctuation
- Review all suggestions carefully
- Test with the demo first to understand capabilities

### ❌ DON'T:
- Rely solely on the checker (it's rule-based, not AI)
- Ignore context - some suggestions may not apply
- Expect it to catch every possible error
- Use it for non-English text

---

## 🔧 Troubleshooting

### Issue: "Permission denied" when running executable
**Solution:**
```bash
chmod +x ./exe/email_composer
```

### Issue: "Cannot load such file"
**Solution:** Make sure you're in the project root directory:
```bash
cd /vercel/sandbox
./exe/email_composer
```

### Issue: Ruby not found
**Solution:** Install Ruby 2.5 or higher:
```bash
ruby --version  # Check if Ruby is installed
```

---

## 📚 More Resources

- **QUICK_START.md** - Quick reference guide
- **GRAMMAR_CHECKER_README.md** - Full documentation
- **GRAMMAR_CHECKER_SUMMARY.md** - Project overview

---

## 🚀 Quick Command Reference

```bash
# Interactive email composer
./exe/email_composer

# See demo with examples
ruby demo_grammar_checker.rb

# API usage examples
ruby example_usage.rb

# Run tests
ruby test_grammar_checker.rb

# Make scripts executable
chmod +x ./exe/email_composer
chmod +x demo_grammar_checker.rb
chmod +x example_usage.rb
```

---

## 📞 Need Help?

1. Start with the **demo** to see examples
2. Read the **QUICK_START.md** for basics
3. Check **GRAMMAR_CHECKER_README.md** for details
4. Look at **example_usage.rb** for code examples

---

**Happy Writing! ✍️**

*Remember: This is a tool to help you, not replace your judgment. Always review suggestions in context!*
