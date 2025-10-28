# frozen_string_literal: true

require_relative 'rule'

module GrammarChecker
  class RulesEngine
    attr_reader :rules

    def initialize
      @rules = []
      load_default_rules
    end

    def check(text)
      issues = []
      rules.each do |rule|
        issues.concat(rule.check(text))
      end
      issues.sort_by { |issue| issue[:position][0] }
    end

    private

    def load_default_rules
      # Double spaces
      add_rule(
        name: 'double_space',
        pattern: /  +/,
        message: 'Multiple consecutive spaces found',
        suggestion: ' '
      )

      # Word repetition
      add_rule(
        name: 'word_repetition',
        pattern: /\b(\w+)\s+\1\b/i,
        message: 'Repeated word detected',
        suggestion: ->(match) { match.is_a?(Array) ? match[0] : match }
      )

      # Missing space after punctuation
      add_rule(
        name: 'missing_space_after_punctuation',
        pattern: /[.!?,;:](?=[A-Za-z])/,
        message: 'Missing space after punctuation',
        suggestion: nil
      )

      # Capitalization after period
      add_rule(
        name: 'lowercase_after_period',
        pattern: /\.\s+[a-z]/,
        message: 'Sentence should start with a capital letter',
        suggestion: nil
      )

      # Common spelling mistakes
      add_rule(
        name: 'spelling_recieve',
        pattern: /\brecieve\b/i,
        message: 'Common spelling mistake',
        suggestion: 'receive'
      )

      add_rule(
        name: 'spelling_occured',
        pattern: /\boccured\b/i,
        message: 'Common spelling mistake',
        suggestion: 'occurred'
      )

      add_rule(
        name: 'spelling_seperate',
        pattern: /\bseperate\b/i,
        message: 'Common spelling mistake',
        suggestion: 'separate'
      )

      add_rule(
        name: 'spelling_definately',
        pattern: /\bdefinately\b/i,
        message: 'Common spelling mistake',
        suggestion: 'definitely'
      )

      add_rule(
        name: 'spelling_accomodate',
        pattern: /\baccomodate\b/i,
        message: 'Common spelling mistake',
        suggestion: 'accommodate'
      )

      # Common grammar mistakes
      add_rule(
        name: 'could_of',
        pattern: /\bcould of\b/i,
        message: 'Incorrect phrase',
        suggestion: 'could have'
      )

      add_rule(
        name: 'would_of',
        pattern: /\bwould of\b/i,
        message: 'Incorrect phrase',
        suggestion: 'would have'
      )

      add_rule(
        name: 'should_of',
        pattern: /\bshould of\b/i,
        message: 'Incorrect phrase',
        suggestion: 'should have'
      )

      # Its vs It's
      add_rule(
        name: 'its_possessive',
        pattern: /\bit's\s+\w+/i,
        message: 'Check if you mean "its" (possessive) instead of "it\'s" (it is)',
        suggestion: nil
      )

      # Your vs You're
      add_rule(
        name: 'your_youre',
        pattern: /\byour\s+(going|coming|being|doing)/i,
        message: 'Did you mean "you\'re" (you are)?',
        suggestion: nil
      )

      # Their vs They're vs There
      add_rule(
        name: 'their_theyre',
        pattern: /\btheir\s+(going|coming|being|doing)/i,
        message: 'Did you mean "they\'re" (they are)?',
        suggestion: nil
      )

      # Then vs Than
      add_rule(
        name: 'better_then',
        pattern: /\bbetter then\b/i,
        message: 'Did you mean "better than"?',
        suggestion: 'better than'
      )

      # Affect vs Effect
      add_rule(
        name: 'effect_verb',
        pattern: /\bwill effect\b/i,
        message: 'Did you mean "will affect" (verb)?',
        suggestion: 'will affect'
      )

      # Multiple punctuation
      add_rule(
        name: 'multiple_punctuation',
        pattern: /[!?]{2,}/,
        message: 'Multiple punctuation marks',
        suggestion: nil
      )

      # Space before punctuation
      add_rule(
        name: 'space_before_punctuation',
        pattern: /\s+[.!?,;:]/,
        message: 'Unnecessary space before punctuation',
        suggestion: nil
      )

      # Missing capital at start
      add_rule(
        name: 'lowercase_start',
        pattern: /^[a-z]/,
        message: 'Email should start with a capital letter',
        suggestion: nil
      )

      # Loose vs Lose
      add_rule(
        name: 'loose_lose',
        pattern: /\bloose\s+(the|my|your|his|her|their|our)/i,
        message: 'Did you mean "lose" (to not win)?',
        suggestion: nil
      )
    end

    def add_rule(name:, pattern:, message:, suggestion: nil)
      @rules << Rule.new(name: name, pattern: pattern, message: message, suggestion: suggestion)
    end
  end
end
