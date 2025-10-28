require 'httparty'
require 'clipboard'
require 'colorize'
require 'json'

require_relative 'grammar_agent/version'
require_relative 'grammar_agent/grammar_checker'
require_relative 'grammar_agent/suggestion_formatter'
require_relative 'grammar_agent/agent'

module GrammarAgent
  class Error < StandardError; end
end
