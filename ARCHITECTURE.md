# Grammar Checker - Architecture

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     USER INTERFACES                         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐    │
│  │ Interactive  │  │     Demo     │  │   API Mode   │    │
│  │   Composer   │  │     Mode     │  │              │    │
│  │              │  │              │  │              │    │
│  │ exe/email_   │  │ demo_grammar │  │ require      │    │
│  │ composer     │  │ _checker.rb  │  │ 'grammar_    │    │
│  │              │  │              │  │ checker'     │    │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘    │
│         │                 │                 │             │
└─────────┼─────────────────┼─────────────────┼─────────────┘
          │                 │                 │
          └─────────────────┴─────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                   PRESENTATION LAYER                        │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌───────────────────────────────────────────────────┐    │
│  │         EmailComposer (email_composer.rb)         │    │
│  │                                                   │    │
│  │  • Interactive CLI interface                     │    │
│  │  • Color-coded output (ANSI colors)              │    │
│  │  • Real-time feedback display                    │    │
│  │  • Line-by-line checking                         │    │
│  │  • Final summary generation                      │    │
│  └───────────────────────┬───────────────────────────┘    │
│                          │                                 │
└──────────────────────────┼─────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│                    BUSINESS LOGIC LAYER                     │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌───────────────────────────────────────────────────┐    │
│  │    GrammarChecker Module (grammar_checker.rb)     │    │
│  │                                                   │    │
│  │  Public API:                                     │    │
│  │  • GrammarChecker.check(text) → issues[]        │    │
│  └───────────────────────┬───────────────────────────┘    │
│                          │                                 │
│                          ▼                                 │
│  ┌───────────────────────────────────────────────────┐    │
│  │    RulesEngine (rules_engine.rb)                  │    │
│  │                                                   │    │
│  │  • Manages all grammar rules                     │    │
│  │  • Executes pattern matching                     │    │
│  │  • Aggregates and sorts issues                   │    │
│  │  • 30+ built-in rules                            │    │
│  │                                                   │    │
│  │  Methods:                                        │    │
│  │  • check(text) → issues[]                       │    │
│  │  • add_rule(...)                                │    │
│  │  • load_default_rules()                         │    │
│  └───────────────────────┬───────────────────────────┘    │
│                          │                                 │
│                          ▼                                 │
│  ┌───────────────────────────────────────────────────┐    │
│  │           Rule (rule.rb)                          │    │
│  │                                                   │    │
│  │  • Individual rule definition                    │    │
│  │  • Pattern matching logic                        │    │
│  │  • Suggestion generation                         │    │
│  │                                                   │    │
│  │  Properties:                                     │    │
│  │  • name: String                                  │    │
│  │  • pattern: Regex                                │    │
│  │  • message: String                               │    │
│  │  • suggestion: String | Lambda                   │    │
│  │                                                   │    │
│  │  Methods:                                        │    │
│  │  • check(text) → matches[]                      │    │
│  └───────────────────────────────────────────────────┘    │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## 📊 Data Flow

```
┌──────────┐
│  User    │
│  Input   │
└────┬─────┘
     │
     ▼
┌─────────────────────┐
│  Text String        │
│  "I recieve email"  │
└────┬────────────────┘
     │
     ▼
┌─────────────────────────────────────┐
│  GrammarChecker.check(text)         │
│  ↓                                  │
│  RulesEngine.check(text)            │
│  ↓                                  │
│  For each rule:                     │
│    Rule.check(text)                 │
│    ↓                                │
│    Pattern matching (Regex)         │
│    ↓                                │
│    Generate issue objects           │
└────┬────────────────────────────────┘
     │
     ▼
┌─────────────────────────────────────┐
│  Issues Array                       │
│  [                                  │
│    {                                │
│      rule: "spelling_recieve",      │
│      match: "recieve",              │
│      position: [2, 9],              │
│      message: "Common spelling...", │
│      suggestion: "receive"          │
│    }                                │
│  ]                                  │
└────┬────────────────────────────────┘
     │
     ▼
┌─────────────────────┐
│  Display to User    │
│  (Color-coded)      │
└─────────────────────┘
```

## 🔧 Component Details

### 1. Rule Class
**Responsibility:** Define and execute individual grammar rules

**Key Features:**
- Encapsulates rule logic
- Pattern matching with regex
- Dynamic suggestion generation
- Position tracking

**Example:**
```ruby
Rule.new(
  name: 'spelling_recieve',
  pattern: /\brecieve\b/i,
  message: 'Common spelling mistake',
  suggestion: 'receive'
)
```

### 2. RulesEngine Class
**Responsibility:** Manage and execute all grammar rules

**Key Features:**
- Rule registry
- Batch checking
- Issue aggregation
- Extensible architecture

**Built-in Rule Categories:**
- Spelling (5 rules)
- Grammar (8 rules)
- Punctuation (5 rules)
- Homophones (4 rules)
- Formatting (4 rules)
- Other (4 rules)

### 3. GrammarChecker Module
**Responsibility:** Public API interface

**Key Features:**
- Simple, clean API
- Stateless operation
- Easy integration

**Usage:**
```ruby
issues = GrammarChecker.check(text)
```

### 4. EmailComposer Class
**Responsibility:** Interactive user interface

**Key Features:**
- Real-time checking
- Color-coded output
- Line-by-line feedback
- Final summary
- User-friendly prompts

## 🎨 Design Patterns Used

### 1. **Strategy Pattern**
Each `Rule` is a strategy for checking specific grammar issues.

### 2. **Registry Pattern**
`RulesEngine` maintains a registry of all rules.

### 3. **Facade Pattern**
`GrammarChecker` module provides a simple facade over the complex rule system.

### 4. **Builder Pattern**
Rules are built using a fluent interface in `load_default_rules()`.

## 🔄 Extension Points

### Adding New Rules
```ruby
# In rules_engine.rb
add_rule(
  name: 'your_rule',
  pattern: /your_pattern/,
  message: 'Your message',
  suggestion: 'Your suggestion'
)
```

### Custom Rules Engine
```ruby
engine = GrammarChecker::RulesEngine.new
engine.add_rule(...)
issues = engine.check(text)
```

### Custom UI
```ruby
require_relative 'lib/grammar_checker'

class MyCustomUI
  def check_text(text)
    issues = GrammarChecker.check(text)
    # Your custom display logic
  end
end
```

## 📈 Performance Characteristics

### Time Complexity
- **Per Rule:** O(n) where n = text length
- **Total:** O(r × n) where r = number of rules
- **Current:** ~30 rules, linear with text length

### Space Complexity
- **Issues Array:** O(m) where m = number of matches
- **Typically:** Small, as most text has few issues

### Optimization Opportunities
1. Parallel rule execution
2. Early termination for certain rules
3. Caching for repeated checks
4. Rule prioritization

## 🔒 Design Principles

### SOLID Principles
- ✅ **Single Responsibility:** Each class has one clear purpose
- ✅ **Open/Closed:** Easy to add rules without modifying core
- ✅ **Liskov Substitution:** Rules are interchangeable
- ✅ **Interface Segregation:** Clean, minimal interfaces
- ✅ **Dependency Inversion:** Depends on abstractions (Rule interface)

### Additional Principles
- **DRY:** Rule logic is not repeated
- **KISS:** Simple, straightforward implementation
- **YAGNI:** Only essential features included

## 🧪 Testing Strategy

### Unit Tests
- Test individual rules
- Test rule engine
- Test issue generation

### Integration Tests
- Test complete checking flow
- Test multiple rules interaction

### Demo Scripts
- Visual verification
- Example-based testing

## 📦 Dependencies

### External
- **None** - Uses only Ruby standard library

### Internal
- `io/console` - For terminal interaction
- Standard Ruby regex engine
- ANSI color codes (built-in)

## 🚀 Deployment

### Requirements
- Ruby 2.5+
- Unix-like terminal (for colors)
- No compilation needed

### Installation
```bash
bundle install  # If using Gemfile
./exe/email_composer  # Ready to use
```

## 🔮 Future Architecture Enhancements

### Potential Improvements
1. **Plugin System:** Load rules from external files
2. **Configuration:** YAML/JSON rule configuration
3. **AI Integration:** ML-based suggestions
4. **Multi-language:** Support for other languages
5. **Performance:** Parallel rule execution
6. **Caching:** Memoization for repeated checks
7. **Web API:** REST API for remote checking

### Scalability Considerations
- Current design scales well to 100+ rules
- Text length is the main performance factor
- Could be optimized with rule indexing
- Suitable for real-time checking up to ~10KB text

---

**Architecture designed for simplicity, extensibility, and maintainability.**
