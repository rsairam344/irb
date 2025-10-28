module GrammarAgent
  class Agent
    attr_reader :checker, :last_text
    
    def initialize(language: 'en-US')
      @checker = GrammarChecker.new(language: language)
      @last_text = ""
      @monitoring = false
    end
    
    def check_text(text)
      return if text.nil? || text.strip.empty?
      
      puts "\nChecking text...".cyan
      suggestions = @checker.check(text)
      
      output = SuggestionFormatter.format(suggestions, text)
      puts output
      
      summary = SuggestionFormatter.format_summary(suggestions)
      puts summary unless summary.empty?
      
      suggestions
    end
    
    def monitor_clipboard(interval: 2)
      @monitoring = true
      puts "Grammar Agent started!".green.bold
      puts "Monitoring clipboard for email text...".cyan
      puts "Copy your email text to clipboard to check grammar.".yellow
      puts "Press Ctrl+C to stop.\n\n"
      
      loop do
        begin
          current_text = Clipboard.paste
          
          if current_text != @last_text && !current_text.strip.empty?
            @last_text = current_text
            
            if looks_like_email?(current_text)
              puts "\n" + "🔍 New email text detected!".green.bold
              check_text(current_text)
            end
          end
          
          sleep interval
        rescue Interrupt
          puts "\n\nGrammar Agent stopped.".red.bold
          break
        rescue StandardError => e
          puts "Error: #{e.message}".red
          sleep interval
        end
      end
    end
    
    def check_file(file_path)
      unless File.exist?(file_path)
        puts "Error: File not found - #{file_path}".red
        return
      end
      
      text = File.read(file_path)
      puts "Checking file: #{file_path}".cyan
      check_text(text)
    end
    
    def interactive_mode
      puts "Grammar Agent - Interactive Mode".green.bold
      puts "=" * 80
      puts "Enter your email text (type 'END' on a new line when done):".yellow
      puts "Type 'quit' or 'exit' to leave interactive mode.\n\n"
      
      loop do
        lines = []
        
        loop do
          print "> "
          line = gets
          break unless line
          
          line = line.chomp
          
          if line.downcase == 'quit' || line.downcase == 'exit'
            puts "Goodbye!".green
            return
          end
          
          break if line == 'END'
          lines << line
        end
        
        text = lines.join("\n")
        
        if text.strip.empty?
          puts "No text entered. Try again or type 'quit' to exit.".yellow
          next
        end
        
        check_text(text)
        
        puts "\n" + "-" * 80
        puts "Enter more text or type 'quit' to exit:".yellow
      end
    end
    
    private
    
    def looks_like_email?(text)
      # Simple heuristic: check if text has reasonable length and structure
      return false if text.length < 10
      return false if text.length > 50000
      
      # Check for common email patterns
      has_greeting = text.match?(/\b(hi|hello|dear|hey|greetings)\b/i)
      has_sentences = text.match?(/[.!?]\s+[A-Z]/)
      has_words = text.split(/\s+/).length > 5
      
      has_words && (has_greeting || has_sentences)
    end
  end
end
