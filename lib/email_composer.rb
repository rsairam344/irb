# frozen_string_literal: true

require_relative 'grammar_checker'
require 'io/console'

class EmailComposer
  COLORS = {
    red: "\e[31m",
    green: "\e[32m",
    yellow: "\e[33m",
    blue: "\e[34m",
    magenta: "\e[35m",
    cyan: "\e[36m",
    reset: "\e[0m",
    bold: "\e[1m"
  }

  def initialize
    @subject = ""
    @body = ""
    @checker = GrammarChecker::RulesEngine.new
  end

  def start
    clear_screen
    print_header
    compose_email
  end

  private

  def clear_screen
    print "\e[2J\e[H"
  end

  def print_header
    puts "#{COLORS[:bold]}#{COLORS[:cyan]}╔═══════════════════════════════════════════════════════════╗#{COLORS[:reset]}"
    puts "#{COLORS[:bold]}#{COLORS[:cyan]}║         Email Composer with Grammar Checking             ║#{COLORS[:reset]}"
    puts "#{COLORS[:bold]}#{COLORS[:cyan]}╚═══════════════════════════════════════════════════════════╝#{COLORS[:reset]}"
    puts ""
  end

  def compose_email
    # Compose Subject
    puts "#{COLORS[:bold]}Subject:#{COLORS[:reset]}"
    print "> "
    @subject = gets.chomp
    
    unless @subject.empty?
      check_and_display_issues(@subject, "Subject")
    end

    puts ""
    
    # Compose Body
    puts "#{COLORS[:bold]}Email Body:#{COLORS[:reset]}"
    puts "#{COLORS[:yellow]}(Type your email. Press Ctrl+D or type 'END' on a new line when finished)#{COLORS[:reset]}"
    puts ""
    
    lines = []
    line_number = 1
    
    loop do
      print "#{COLORS[:blue]}#{line_number}.#{COLORS[:reset]} "
      line = gets
      break if line.nil? # Ctrl+D pressed
      
      line = line.chomp
      break if line == 'END'
      
      lines << line
      
      # Check current line for grammar issues
      unless line.strip.empty?
        issues = @checker.check(line)
        if issues.any?
          display_line_issues(line, issues, line_number)
        end
      end
      
      line_number += 1
    end
    
    @body = lines.join("\n")
    
    # Final summary
    display_final_summary
  end

  def check_and_display_issues(text, section)
    issues = @checker.check(text)
    
    if issues.any?
      puts ""
      puts "#{COLORS[:yellow]}⚠ Grammar issues found in #{section}:#{COLORS[:reset]}"
      issues.each_with_index do |issue, index|
        puts "  #{index + 1}. #{COLORS[:red]}#{issue[:message]}#{COLORS[:reset]}"
        puts "     Found: '#{issue[:match]}'"
        puts "     #{COLORS[:green]}Suggestion: #{issue[:suggestion]}#{COLORS[:reset]}" if issue[:suggestion]
        puts ""
      end
    else
      puts "#{COLORS[:green]}✓ No grammar issues found in #{section}#{COLORS[:reset]}"
    end
  end

  def display_line_issues(line, issues, line_number)
    puts ""
    puts "  #{COLORS[:yellow]}⚠ Issues on line #{line_number}:#{COLORS[:reset]}"
    issues.each do |issue|
      puts "    • #{COLORS[:red]}#{issue[:message]}#{COLORS[:reset]}"
      puts "      Found: '#{issue[:match]}'"
      puts "      #{COLORS[:green]}Suggestion: #{issue[:suggestion]}#{COLORS[:reset]}" if issue[:suggestion]
    end
    puts ""
  end

  def display_final_summary
    clear_screen
    print_header
    
    puts "#{COLORS[:bold]}#{COLORS[:cyan]}═══════════════════════════════════════════════════════════#{COLORS[:reset]}"
    puts "#{COLORS[:bold]}                    FINAL EMAIL REVIEW#{COLORS[:reset]}"
    puts "#{COLORS[:bold]}#{COLORS[:cyan]}═══════════════════════════════════════════════════════════#{COLORS[:reset]}"
    puts ""
    
    # Display Subject
    puts "#{COLORS[:bold]}Subject:#{COLORS[:reset]} #{@subject}"
    subject_issues = @checker.check(@subject)
    if subject_issues.any?
      puts "#{COLORS[:red]}  ⚠ #{subject_issues.length} issue(s) found#{COLORS[:reset]}"
    else
      puts "#{COLORS[:green]}  ✓ No issues#{COLORS[:reset]}"
    end
    puts ""
    
    # Display Body
    puts "#{COLORS[:bold]}Body:#{COLORS[:reset]}"
    puts "#{COLORS[:cyan]}─────────────────────────────────────────────────────────────#{COLORS[:reset]}"
    @body.split("\n").each_with_index do |line, index|
      puts "#{index + 1}. #{line}"
    end
    puts "#{COLORS[:cyan]}─────────────────────────────────────────────────────────────#{COLORS[:reset]}"
    puts ""
    
    # Check entire body
    body_issues = @checker.check(@body)
    
    # Display all issues
    all_issues = subject_issues + body_issues
    
    if all_issues.any?
      puts "#{COLORS[:bold]}#{COLORS[:yellow]}Grammar Issues Summary (#{all_issues.length} total):#{COLORS[:reset]}"
      puts ""
      
      all_issues.each_with_index do |issue, index|
        puts "#{index + 1}. #{COLORS[:red]}#{issue[:message]}#{COLORS[:reset]}"
        puts "   Found: '#{issue[:match]}'"
        if issue[:suggestion]
          puts "   #{COLORS[:green]}Suggestion: #{issue[:suggestion]}#{COLORS[:reset]}"
        end
        puts ""
      end
    else
      puts "#{COLORS[:bold]}#{COLORS[:green]}✓ No grammar issues found! Your email looks great!#{COLORS[:reset]}"
      puts ""
    end
    
    puts "#{COLORS[:cyan]}═══════════════════════════════════════════════════════════#{COLORS[:reset]}"
  end
end
