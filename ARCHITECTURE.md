# Grammar Agent Architecture

## System Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                         Grammar Agent                            │
│                                                                   │
│  ┌────────────────┐      ┌──────────────┐      ┌─────────────┐ │
│  │   User Input   │─────▶│    Agent     │─────▶│   Output    │ │
│  │                │      │              │      │             │ │
│  │ • Interactive  │      │ • Monitors   │      │ • Formatted │ │
│  │ • Clipboard    │      │ • Validates  │      │ • Colored   │ │
│  │ • File         │      │ • Processes  │      │ • Summary   │ │
│  └────────────────┘      └──────┬───────┘      └─────────────┘ │
│                                  │                               │
│                                  ▼                               │
│                         ┌────────────────┐                       │
│                         │ GrammarChecker │                       │
│                         │                │                       │
│                         │ • API Client   │                       │
│                         │ • Parser       │                       │
│                         │ • Validator    │                       │
│                         └────────┬───────┘                       │
│                                  │                               │
│                                  ▼                               │
│                         ┌────────────────┐                       │
│                         │ LanguageTool   │                       │
│                         │      API       │                       │
│                         └────────────────┘                       │
└─────────────────────────────────────────────────────────────────┘
```

## Component Architecture

### 1. Entry Point (`exe/grammar_agent`)
- Command-line interface
- Argument parsing
- Mode selection
- Agent initialization

### 2. Agent (`lib/grammar_agent/agent.rb`)
**Responsibilities:**
- Coordinate overall workflow
- Manage different input modes
- Text validation
- Result presentation

**Modes:**
- **Interactive**: Direct user input via terminal
- **Clipboard**: Monitor system clipboard
- **File**: Read from text files

### 3. Grammar Checker (`lib/grammar_agent/grammar_checker.rb`)
**Responsibilities:**
- API communication
- Request formatting
- Response parsing
- Error handling

**Features:**
- HTTParty integration
- Language configuration
- Rate limiting awareness
- Robust error handling

### 4. Suggestion Formatter (`lib/grammar_agent/suggestion_formatter.rb`)
**Responsibilities:**
- Format suggestions for display
- Color coding
- Context highlighting
- Summary generation

**Output Elements:**
- Issue categorization
- Error context with highlighting
- Replacement suggestions
- Category summaries

## Data Flow

```
┌──────────┐
│  Input   │
│  Text    │
└────┬─────┘
     │
     ▼
┌──────────────────┐
│  Validation      │
│  • Length check  │
│  • Format check  │
└────┬─────────────┘
     │
     ▼
┌──────────────────┐
│  API Request     │
│  • Format text   │
│  • Set language  │
│  • Send POST     │
└────┬─────────────┘
     │
     ▼
┌──────────────────┐
│  API Response    │
│  • Parse JSON    │
│  • Extract data  │
└────┬─────────────┘
     │
     ▼
┌──────────────────┐
│  Format Output   │
│  • Colorize      │
│  • Highlight     │
│  • Summarize     │
└────┬─────────────┘
     │
     ▼
┌──────────────────┐
│  Display         │
│  • Terminal      │
└──────────────────┘
```

## Class Diagram

```
┌─────────────────────────┐
│   GrammarAgent::Agent   │
├─────────────────────────┤
│ - checker               │
│ - last_text             │
│ - monitoring            │
├─────────────────────────┤
│ + check_text()          │
│ + monitor_clipboard()   │
│ + check_file()          │
│ + interactive_mode()    │
│ - looks_like_email?()   │
└───────────┬─────────────┘
            │
            │ uses
            ▼
┌─────────────────────────────────┐
│ GrammarAgent::GrammarChecker    │
├─────────────────────────────────┤
│ - language                      │
├─────────────────────────────────┤
│ + check(text)                   │
│ - parse_response(data)          │
│ - handle_error(response)        │
└─────────────────────────────────┘

┌─────────────────────────────────┐
│ GrammarAgent::SuggestionFormatter│
├─────────────────────────────────┤
│ + format(suggestions, text)     │
│ + format_suggestion()           │
│ + format_summary()              │
│ + color_for_type()              │
└─────────────────────────────────┘
```

## Integration Points

### 1. Outlook Integration
```
Outlook Email ──▶ Copy (Ctrl+C) ──▶ Clipboard ──▶ Agent ──▶ Suggestions
                                                      │
                                                      ▼
                                              Terminal Display
```

### 2. File Integration
```
Text File ──▶ Read ──▶ Agent ──▶ Check ──▶ Display ──▶ Edit File
```

### 3. Interactive Integration
```
User Input ──▶ Terminal ──▶ Agent ──▶ Check ──▶ Display ──▶ Iterate
```

## API Integration

### LanguageTool API
- **Endpoint**: `https://api.languagetoolplus.com/v2/check`
- **Method**: POST
- **Parameters**:
  - `text`: Text to check
  - `language`: Language code (e.g., en-US)
  - `enabledOnly`: false (check all rules)

### Response Structure
```json
{
  "matches": [
    {
      "message": "Error description",
      "shortMessage": "Brief description",
      "offset": 0,
      "length": 4,
      "replacements": [
        {"value": "correction1"},
        {"value": "correction2"}
      ],
      "rule": {
        "id": "RULE_ID",
        "category": {"name": "Grammar"},
        "issueType": "error"
      },
      "context": {
        "text": "Context text",
        "offset": 0,
        "length": 4
      },
      "type": {"typeName": "Grammar"}
    }
  ]
}
```

## Error Handling

### Levels
1. **Input Validation**: Check text before API call
2. **API Errors**: Handle HTTP errors gracefully
3. **Parsing Errors**: Validate API response structure
4. **Display Errors**: Fallback to simple output

### Strategy
- Fail gracefully with user-friendly messages
- Continue operation when possible
- Log errors for debugging
- Provide actionable feedback

## Performance Considerations

### Optimization
- Avoid duplicate checks (track last_text)
- Configurable check intervals
- Text length limits
- Efficient clipboard monitoring

### Rate Limiting
- Public API has limits
- Configurable check intervals
- User feedback on errors
- Graceful degradation

## Security

### Best Practices
- No sensitive data storage
- HTTPS for API calls
- Input sanitization
- Error message sanitization

### Privacy
- Text sent to external API
- No local storage of content
- Clipboard access only when monitoring
- User control over all operations

## Extensibility

### Future Enhancements
- Custom rule configuration
- Local LanguageTool server support
- Multiple API provider support
- Caching for repeated checks
- Custom dictionary support
- Integration with other email clients
- Browser extension
- VS Code extension

### Plugin Architecture
```
┌─────────────────┐
│  Core Agent     │
├─────────────────┤
│  Plugin API     │
└────────┬────────┘
         │
    ┌────┴────┬────────┬──────────┐
    ▼         ▼        ▼          ▼
┌────────┐ ┌──────┐ ┌──────┐ ┌────────┐
│ Custom │ │ Dict │ │ Rules│ │ Output │
│ API    │ │      │ │      │ │ Format │
└────────┘ └──────┘ └──────┘ └────────┘
```

## Testing Strategy

### Unit Tests
- Individual component testing
- Mock API responses
- Edge case handling
- Error scenarios

### Integration Tests
- End-to-end workflows
- API communication
- File operations
- Clipboard operations

### Manual Tests
- Real email checking
- Different text types
- Various languages
- Performance testing

## Dependencies

### Runtime
- `httparty` - HTTP client for API calls
- `clipboard` - System clipboard access
- `colorize` - Terminal color output

### Development
- `test-unit` - Testing framework
- `rake` - Task automation

### System
- Ruby >= 2.5
- xclip/xsel (Linux clipboard support)
- Internet connection (for API)

## Configuration

### Files
- `config/grammar_agent_config.yml` - Main configuration
- `Gemfile` - Dependency management
- `.env` (optional) - API keys for premium services

### Environment Variables
- `LANGUAGETOOL_API_KEY` - Premium API key (optional)
- `LANGUAGETOOL_ENDPOINT` - Custom endpoint (optional)

## Deployment

### Local Installation
```bash
bundle install
./exe/grammar_agent
```

### System-wide Installation
```bash
gem build grammar_agent.gemspec
gem install grammar_agent-*.gem
grammar_agent
```

### Docker (Future)
```dockerfile
FROM ruby:3.0
COPY . /app
WORKDIR /app
RUN bundle install
CMD ["./exe/grammar_agent"]
```
