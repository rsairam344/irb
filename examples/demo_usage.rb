#!/usr/bin/env ruby

# Demo script showing how to use the Grammar Agent programmatically

require_relative '../lib/grammar_agent'

puts "=" * 80
puts "Grammar Agent Demo".bold.green
puts "=" * 80
puts ""

# Create an agent instance
agent = GrammarAgent::Agent.new(language: 'en-US')

# Example 1: Check a simple text with errors
puts "Example 1: Checking text with grammar errors".cyan.bold
puts "-" * 80

text1 = "I has a question about this project. Could you please help me with it?"
puts "Original text:".yellow
puts "  \"#{text1}\""
puts ""

suggestions1 = agent.check_text(text1)

puts "\n\n"

# Example 2: Check a more complex email
puts "Example 2: Checking a business email".cyan.bold
puts "-" * 80

text2 = <<~EMAIL
  Dear Mr. Smith,
  
  I hope this email find you well. I wanted to reach out regarding the proposal.
  
  I has reviewed the documents and I think there is some interesting opportunities.
  
  Looking forward to hear from you.
  
  Best regards,
  John
EMAIL

puts "Original email:".yellow
puts text2
puts ""

suggestions2 = agent.check_text(text2)

puts "\n\n"

# Example 3: Check correct text
puts "Example 3: Checking well-written text".cyan.bold
puts "-" * 80

text3 = "This is a well-written sentence with proper grammar and punctuation."
puts "Original text:".yellow
puts "  \"#{text3}\""
puts ""

suggestions3 = agent.check_text(text3)

puts "\n\n"

# Summary
puts "=" * 80
puts "Demo Complete!".green.bold
puts "=" * 80
puts ""
puts "To use the Grammar Agent interactively, run:".yellow
puts "  ./exe/grammar_agent"
puts ""
puts "To monitor clipboard for Outlook emails, run:".yellow
puts "  ./exe/grammar_agent -m clipboard"
puts ""
puts "For more options, run:".yellow
puts "  ./exe/grammar_agent --help"
puts ""
