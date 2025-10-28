# frozen_string_literal: true

require_relative 'grammar_checker/rule'
require_relative 'grammar_checker/rules_engine'

module GrammarChecker
  VERSION = '1.0.0'

  def self.check(text)
    engine = RulesEngine.new
    engine.check(text)
  end
end
