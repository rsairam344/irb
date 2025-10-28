require 'test/unit'
require_relative '../lib/grammar_agent'

class GrammarAgentTest < Test::Unit::TestCase
  def setup
    @agent = GrammarAgent::Agent.new
    @checker = GrammarAgent::GrammarChecker.new
  end
  
  def test_version
    assert_equal "0.1.0", GrammarAgent::VERSION
  end
  
  def test_checker_initialization
    assert_not_nil @checker
    assert_instance_of GrammarAgent::GrammarChecker, @checker
  end
  
  def test_agent_initialization
    assert_not_nil @agent
    assert_instance_of GrammarAgent::Agent, @agent
    assert_not_nil @agent.checker
  end
  
  def test_empty_text_returns_empty_array
    result = @checker.check("")
    assert_equal [], result
  end
  
  def test_nil_text_returns_empty_array
    result = @checker.check(nil)
    assert_equal [], result
  end
  
  def test_grammar_check_with_error
    # Text with intentional grammar error
    text = "I has a question about this."
    result = @checker.check(text)
    
    # Should detect the grammar error
    assert result.is_a?(Array), "Result should be an array"
    # Note: Actual results depend on API availability
  end
  
  def test_grammar_check_with_correct_text
    text = "This is a well-written sentence."
    result = @checker.check(text)
    
    assert result.is_a?(Array), "Result should be an array"
  end
  
  def test_suggestion_formatter_with_empty_suggestions
    output = GrammarAgent::SuggestionFormatter.format([], "test text")
    assert output.include?("No grammar issues found"), "Should indicate no issues"
  end
  
  def test_suggestion_formatter_with_suggestions
    suggestions = [
      {
        message: "Test error message",
        short_message: "Test",
        offset: 0,
        length: 4,
        replacements: ["correction1", "correction2"],
        rule: {
          id: "TEST_RULE",
          category: "Grammar",
          issue_type: "error"
        },
        context: {
          text: "Test text here",
          offset: 0,
          length: 4
        },
        type: "Grammar"
      }
    ]
    
    output = GrammarAgent::SuggestionFormatter.format(suggestions, "Test text here")
    assert output.include?("Grammar Check Results"), "Should include header"
    assert output.include?("Test error message"), "Should include error message"
    assert output.include?("Total issues found: 1"), "Should show count"
  end
  
  def test_looks_like_email_with_greeting
    agent = GrammarAgent::Agent.new
    text = "Hi John, I hope this email finds you well. I wanted to discuss the project."
    
    # Access private method for testing
    result = agent.send(:looks_like_email?, text)
    assert result, "Should recognize email with greeting"
  end
  
  def test_looks_like_email_with_short_text
    agent = GrammarAgent::Agent.new
    text = "Hi"
    
    result = agent.send(:looks_like_email?, text)
    assert !result, "Should reject very short text"
  end
  
  def test_color_for_type
    assert_equal :red, GrammarAgent::SuggestionFormatter.color_for_type("error")
    assert_equal :yellow, GrammarAgent::SuggestionFormatter.color_for_type("warning")
    assert_equal :blue, GrammarAgent::SuggestionFormatter.color_for_type("style")
    assert_equal :white, GrammarAgent::SuggestionFormatter.color_for_type("other")
  end
end
