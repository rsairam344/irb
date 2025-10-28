#!/usr/bin/env ruby
# frozen_string_literal: true

# Example: Using the Grammar Checker in your Ruby code

require_relative 'lib/grammar_checker'

puts "=" * 60
puts "Grammar Checker - Simple API Example"
puts "=" * 60
puts ""

# Example 1: Check a simple sentence
puts "Example 1: Basic usage"
puts "-" * 60
text1 = "I recieve your email yesterday."
puts "Text: #{text1}"
puts ""

issues1 = GrammarChecker.check(text1)
puts "Issues found: #{issues1.length}"
issues1.each do |issue|
  puts "  - #{issue[:message]}"
  puts "    Match: '#{issue[:match]}'"
  puts "    Suggestion: #{issue[:suggestion]}" if issue[:suggestion]
end
puts ""

# Example 2: Check an email subject
puts "Example 2: Email subject"
puts "-" * 60
subject = "Meeting followup - we could of done better"
puts "Subject: #{subject}"
puts ""

issues2 = GrammarChecker.check(subject)
if issues2.any?
  puts "Issues found: #{issues2.length}"
  issues2.each do |issue|
    puts "  - #{issue[:message]}"
    puts "    Match: '#{issue[:match]}'"
    puts "    Suggestion: #{issue[:suggestion]}" if issue[:suggestion]
  end
else
  puts "No issues found!"
end
puts ""

# Example 3: Check a longer email body
puts "Example 3: Email body with multiple issues"
puts "-" * 60
email_body = <<~EMAIL
  Hi team,
  
  I recieve your feedback yesterday. Your going to love the new features.
  We could of done better with the the documentation.
  
  The meeting occured last week and was definately productive.
  
  Best regards
EMAIL

puts "Email body:"
puts email_body
puts ""

issues3 = GrammarChecker.check(email_body)
puts "Issues found: #{issues3.length}"
issues3.each_with_index do |issue, index|
  puts "#{index + 1}. #{issue[:message]}"
  puts "   Match: '#{issue[:match]}'"
  puts "   Suggestion: #{issue[:suggestion]}" if issue[:suggestion]
  puts ""
end

# Example 4: Perfect text with no issues
puts "Example 4: Well-written text"
puts "-" * 60
perfect_text = "Hello! This is a well-written sentence with proper grammar and spelling."
puts "Text: #{perfect_text}"
puts ""

issues4 = GrammarChecker.check(perfect_text)
if issues4.any?
  puts "Issues found: #{issues4.length}"
  issues4.each do |issue|
    puts "  - #{issue[:message]}"
  end
else
  puts "✓ No issues found! Great job!"
end
puts ""

puts "=" * 60
puts "For interactive email composition, run: ./exe/email_composer"
puts "=" * 60
