# frozen_string_literal: true

module GrammarChecker
  class Rule
    attr_reader :name, :pattern, :message, :suggestion

    def initialize(name:, pattern:, message:, suggestion: nil)
      @name = name
      @pattern = pattern
      @message = message
      @suggestion = suggestion
    end

    def check(text)
      matches = []
      text.scan(pattern) do |match|
        position = Regexp.last_match.offset(0)
        matches << {
          rule: name,
          match: match.is_a?(Array) ? match[0] : match,
          position: position,
          message: message,
          suggestion: suggestion.is_a?(Proc) ? suggestion.call(match) : suggestion
        }
      end
      matches
    end
  end
end
