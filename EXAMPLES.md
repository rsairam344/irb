# Grammar Agent - Usage Examples

## Table of Contents
1. [Basic Usage](#basic-usage)
2. [Outlook Integration](#outlook-integration)
3. [Advanced Usage](#advanced-usage)
4. [Real-World Scenarios](#real-world-scenarios)
5. [Programmatic Usage](#programmatic-usage)

---

## Basic Usage

### Example 1: Interactive Mode

```bash
./exe/grammar_agent
```

**Input:**
```
> Hi John,
> I hope this email find you well.
> I has a question about the project.
> END
```

**Output:**
```
================================================================================
Grammar Check Results
================================================================================

1. [Grammar] Subject-Verb Agreement
   The verb 'find' does not agree with the subject 'email'.
   Context: I hope this email find you well.
   Suggestions: "finds"

2. [Grammar] Subject-Verb Agreement
   The verb 'has' does not agree with the subject 'I'.
   Context: I has a question about the project.
   Suggestions: "have"

================================================================================
Total issues found: 2

Summary by Category:
  • Grammar: 2 issue(s)
```

### Example 2: File Mode

```bash
./exe/grammar_agent -f examples/sample_email.txt
```

Checks the grammar in the specified file and displays results.

### Example 3: Clipboard Mode

```bash
./exe/grammar_agent -m clipboard
```

Monitors clipboard and automatically checks any copied text that looks like an email.

---

## Outlook Integration

### Scenario 1: Writing a New Email

**Step-by-step:**

1. Start the agent in clipboard mode:
```bash
./exe/grammar_agent -m clipboard
```

2. In Outlook, compose your email:
```
Dear Sarah,

I wanted to reach out regarding the meeting we had yesterday. I has some 
follow-up questions about the timeline.

Could we schedule a call to discuss this further?

Best regards,
Mike
```

3. Select all (Ctrl+A) and copy (Ctrl+C)

4. Check terminal for suggestions:
```
🔍 New email text detected!

Checking text...

================================================================================
Grammar Check Results
================================================================================

1. [Grammar] Subject-Verb Agreement
   The verb 'has' does not agree with the subject 'I'.
   Context: I has some follow-up questions
   Suggestions: "have"

================================================================================
Total issues found: 1
```

5. Fix in Outlook:
```
I have some follow-up questions about the timeline.
```

6. Copy again to verify - should show: ✓ No grammar issues found!

### Scenario 2: Reviewing a Draft

1. Save draft from Outlook as `draft.txt`

2. Check the draft:
```bash
./exe/grammar_agent -f draft.txt
```

3. Review all suggestions

4. Make corrections in Outlook

5. Re-check until clean

### Scenario 3: Quick Check Before Sending

1. Keep agent running in clipboard mode

2. Before clicking "Send" in Outlook:
   - Select all email text
   - Copy to clipboard
   - Check terminal for issues

3. Fix any issues found

4. Send with confidence!

---

## Advanced Usage

### Example 4: Different Languages

**British English:**
```bash
./exe/grammar_agent -l en-GB
```

**German:**
```bash
./exe/grammar_agent -l de-DE
```

**French:**
```bash
./exe/grammar_agent -l fr-FR
```

### Example 5: Custom Monitoring Interval

Check clipboard every 5 seconds (reduce API calls):
```bash
./exe/grammar_agent -m clipboard -i 5
```

Check clipboard every second (more responsive):
```bash
./exe/grammar_agent -m clipboard -i 1
```

### Example 6: Batch Processing

Check multiple files:
```bash
for file in drafts/*.txt; do
  echo "Checking $file..."
  ./exe/grammar_agent -f "$file"
  echo "---"
done
```

### Example 7: Piping Text

```bash
echo "I has a question about this." | ./exe/grammar_agent -m interactive
```

---

## Real-World Scenarios

### Scenario 1: Customer Support Email

**Original:**
```
Dear Customer,

Thank you for contacting us. We has received your inquiry and will 
respond within 24 hours.

If you have any additional questions, please don't hesitate to reach out.

Best regards,
Support Team
```

**Command:**
```bash
./exe/grammar_agent -f customer_email.txt
```

**Issues Found:**
- "We has received" → "We have received"

**Corrected:**
```
Dear Customer,

Thank you for contacting us. We have received your inquiry and will 
respond within 24 hours.

If you have any additional questions, please don't hesitate to reach out.

Best regards,
Support Team
```

### Scenario 2: Job Application Email

**Original:**
```
Dear Hiring Manager,

I am writing to express my interest in the Software Engineer position. 
I has over 5 years of experience in web development.

I would love to discuss how my skills can contribute to your team.

Looking forward to hear from you.

Sincerely,
Jane Doe
```

**Issues Found:**
- "I has over" → "I have over"
- "Looking forward to hear" → "Looking forward to hearing"

### Scenario 3: Meeting Request

**Original:**
```
Hi Team,

Could we schedule a meeting to discuss the project timeline? I am 
available next Tuesday or Wednesday afternoon.

Please let me know what time works best for you.

Thanks,
John
```

**Result:**
```
✓ No grammar issues found!
```

### Scenario 4: Follow-up Email

**Original:**
```
Dear Mr. Johnson,

I hope this email find you well. I wanted to follow up on my previous 
email regarding the proposal.

Have you had a chance to review it? I would appreciate any feedback 
you might have.

Best regards,
Sarah
```

**Issues Found:**
- "email find you" → "email finds you"

---

## Programmatic Usage

### Example 8: Ruby Script Integration

```ruby
require_relative 'lib/grammar_agent'

# Create agent
agent = GrammarAgent::Agent.new(language: 'en-US')

# Check text
text = "I has a question about this project."
suggestions = agent.check_text(text)

# Process suggestions
if suggestions.empty?
  puts "Text is perfect!"
else
  puts "Found #{suggestions.size} issues"
  suggestions.each do |s|
    puts "- #{s[:message]}"
  end
end
```

### Example 9: Custom Checker

```ruby
require_relative 'lib/grammar_agent'

checker = GrammarAgent::GrammarChecker.new(language: 'en-US')

emails = [
  "I has a question.",
  "This is correct.",
  "She don't like it."
]

emails.each do |email|
  puts "Checking: #{email}"
  results = checker.check(email)
  puts "Issues: #{results.size}"
  puts "---"
end
```

### Example 10: Automated Email Validation

```ruby
require_relative 'lib/grammar_agent'

class EmailValidator
  def initialize
    @agent = GrammarAgent::Agent.new
  end
  
  def validate(email_text)
    suggestions = @agent.checker.check(email_text)
    
    {
      valid: suggestions.empty?,
      issue_count: suggestions.size,
      issues: suggestions.map { |s| s[:message] }
    }
  end
end

validator = EmailValidator.new

result = validator.validate("I has a question.")
puts "Valid: #{result[:valid]}"
puts "Issues: #{result[:issue_count]}"
```

---

## Tips and Tricks

### Tip 1: Create Aliases

Add to your `.bashrc` or `.zshrc`:

```bash
alias grammar='cd /path/to/sandbox && ./exe/grammar_agent'
alias grammar-clip='cd /path/to/sandbox && ./exe/grammar_agent -m clipboard'
alias grammar-check='cd /path/to/sandbox && ./exe/grammar_agent -f'
```

Usage:
```bash
grammar-clip  # Start clipboard monitoring
grammar-check my_email.txt  # Check a file
```

### Tip 2: Keyboard Shortcuts

**Windows/Linux:**
- Ctrl+A: Select all
- Ctrl+C: Copy
- Ctrl+V: Paste

**macOS:**
- Cmd+A: Select all
- Cmd+C: Copy
- Cmd+V: Paste

### Tip 3: Workflow Integration

1. Keep terminal with grammar agent visible
2. Write email in Outlook
3. Quick copy (Ctrl+A, Ctrl+C)
4. Glance at terminal
5. Fix issues
6. Repeat until clean

### Tip 4: Save Common Templates

Create a `templates/` directory:
```
templates/
  ├── meeting_request.txt
  ├── follow_up.txt
  ├── introduction.txt
  └── thank_you.txt
```

Check templates before using:
```bash
./exe/grammar_agent -f templates/meeting_request.txt
```

### Tip 5: Batch Validation

Create a script `check_all.sh`:
```bash
#!/bin/bash
for file in drafts/*.txt; do
  echo "=== Checking $file ==="
  ./exe/grammar_agent -f "$file"
  echo ""
done
```

---

## Common Patterns

### Pattern 1: Pre-Send Checklist

```bash
# 1. Check grammar
./exe/grammar_agent -f email.txt

# 2. Review output
# 3. Make corrections
# 4. Re-check
./exe/grammar_agent -f email.txt

# 5. Send when clean
```

### Pattern 2: Continuous Monitoring

```bash
# Terminal 1: Run agent
./exe/grammar_agent -m clipboard

# Terminal 2: Work in Outlook
# Copy text frequently to check
```

### Pattern 3: Template Validation

```bash
# Check all templates
for template in templates/*.txt; do
  ./exe/grammar_agent -f "$template" > "results/$(basename $template .txt)_check.txt"
done
```

---

## Troubleshooting Examples

### Issue: Too Many API Calls

**Solution:** Increase interval
```bash
./exe/grammar_agent -m clipboard -i 5
```

### Issue: Text Not Detected

**Solution:** Ensure text is long enough and looks like an email
```ruby
# Minimum requirements:
# - At least 10 characters
# - At least 5 words
# - Contains greeting or proper sentences
```

### Issue: Wrong Language Detected

**Solution:** Specify language explicitly
```bash
./exe/grammar_agent -l en-GB  # British English
./exe/grammar_agent -l en-US  # American English
```

---

## Performance Tips

1. **Reduce API calls:** Use longer intervals in clipboard mode
2. **Batch processing:** Check multiple emails at once
3. **Local caching:** Keep track of checked text
4. **Selective checking:** Only check final drafts

---

## Best Practices

1. ✅ Check before sending important emails
2. ✅ Use clipboard mode for active writing
3. ✅ Save drafts and check with file mode
4. ✅ Review all suggestions before applying
5. ✅ Keep agent running during email sessions
6. ❌ Don't check every keystroke (API limits)
7. ❌ Don't ignore context-specific suggestions
8. ❌ Don't rely solely on automated checking

---

For more information, see:
- `README_GRAMMAR_AGENT.md` - Full documentation
- `QUICK_START.md` - Quick reference
- `ARCHITECTURE.md` - Technical details
