#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative 'lib/grammar_checker'

# ANSI color codes
COLORS = {
  red: "\e[31m",
  green: "\e[32m",
  yellow: "\e[33m",
  blue: "\e[34m",
  cyan: "\e[36m",
  bold: "\e[1m",
  reset: "\e[0m"
}

def print_header
  puts "#{COLORS[:bold]}#{COLORS[:cyan]}╔═══════════════════════════════════════════════════════════╗#{COLORS[:reset]}"
  puts "#{COLORS[:bold]}#{COLORS[:cyan]}║         Grammar Checker Demo                             ║#{COLORS[:reset]}"
  puts "#{COLORS[:bold]}#{COLORS[:cyan]}╚═══════════════════════════════════════════════════════════╝#{COLORS[:reset]}"
  puts ""
end

def check_text(text, description)
  puts "#{COLORS[:bold]}#{COLORS[:blue]}Testing: #{description}#{COLORS[:reset]}"
  puts "#{COLORS[:yellow]}Text: \"#{text}\"#{COLORS[:reset]}"
  puts ""
  
  issues = GrammarChecker.check(text)
  
  if issues.any?
    puts "#{COLORS[:red]}✗ Found #{issues.length} issue(s):#{COLORS[:reset]}"
    issues.each_with_index do |issue, index|
      puts "  #{index + 1}. #{issue[:message]}"
      puts "     #{COLORS[:yellow]}Found:#{COLORS[:reset]} '#{issue[:match]}'"
      if issue[:suggestion]
        puts "     #{COLORS[:green]}Suggestion:#{COLORS[:reset]} #{issue[:suggestion]}"
      end
    end
  else
    puts "#{COLORS[:green]}✓ No issues found!#{COLORS[:reset]}"
  end
  
  puts ""
  puts "#{COLORS[:cyan]}─────────────────────────────────────────────────────────────#{COLORS[:reset]}"
  puts ""
end

# Main demo
print_header

puts "#{COLORS[:bold]}This demo shows how the grammar checker detects various issues:#{COLORS[:reset]}"
puts ""

# Test cases
check_text(
  "I recieve your email yesterday.",
  "Spelling mistake"
)

check_text(
  "I could of done better with the project.",
  "Grammar mistake (could of)"
)

check_text(
  "Your going to love this new feature.",
  "Your vs You're"
)

check_text(
  "This is is a duplicate word.",
  "Word repetition"
)

check_text(
  "Hello.How are you doing today?",
  "Missing space after punctuation"
)

check_text(
  "This solution is better then the previous one.",
  "Then vs Than"
)

check_text(
  "I definately agree with your assessment.",
  "Spelling mistake (definitely)"
)

check_text(
  "hello world, this is a test.",
  "Lowercase at start"
)

check_text(
  "This text has  multiple  consecutive  spaces.",
  "Multiple spaces"
)

check_text(
  "The meeting occured last week and we should of attended.",
  "Multiple issues in one sentence"
)

check_text(
  "Hello! This is a well-written sentence with proper grammar.",
  "Perfect sentence (no issues)"
)

puts "#{COLORS[:bold]}#{COLORS[:green]}Demo complete!#{COLORS[:reset]}"
puts ""
puts "#{COLORS[:bold]}To use the interactive email composer, run:#{COLORS[:reset]}"
puts "  #{COLORS[:cyan]}./exe/email_composer#{COLORS[:reset]}"
puts ""
