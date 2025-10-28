#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative 'lib/grammar_checker'

puts "Testing Grammar Checker..."
puts "=" * 60
puts ""

test_cases = [
  {
    text: "I recieve your email yesterday.",
    description: "Spelling mistake: recieve -> receive"
  },
  {
    text: "The meeting occured last week.",
    description: "Spelling mistake: occured -> occurred"
  },
  {
    text: "I could of done better.",
    description: "Grammar mistake: could of -> could have"
  },
  {
    text: "Your going to love this.",
    description: "Grammar mistake: Your -> You're"
  },
  {
    text: "This is is a test.",
    description: "Word repetition: is is"
  },
  {
    text: "Hello.How are you?",
    description: "Missing space after punctuation"
  },
  {
    text: "This is better then that.",
    description: "Grammar mistake: better then -> better than"
  },
  {
    text: "I definately agree with you.",
    description: "Spelling mistake: definately -> definitely"
  },
  {
    text: "hello world",
    description: "Lowercase at start"
  },
  {
    text: "This has  multiple  spaces.",
    description: "Multiple consecutive spaces"
  }
]

test_cases.each_with_index do |test_case, index|
  puts "Test #{index + 1}: #{test_case[:description]}"
  puts "Text: \"#{test_case[:text]}\""
  
  issues = GrammarChecker.check(test_case[:text])
  
  if issues.any?
    puts "✓ Issues found:"
    issues.each do |issue|
      puts "  - #{issue[:message]}"
      puts "    Found: '#{issue[:match]}'"
      puts "    Suggestion: #{issue[:suggestion]}" if issue[:suggestion]
    end
  else
    puts "✗ No issues found (unexpected)"
  end
  
  puts ""
  puts "-" * 60
  puts ""
end

puts "Testing complete!"
