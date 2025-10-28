module GrammarAgent
  class SuggestionFormatter
    def self.format(suggestions, text)
      return "✓ No grammar issues found!".green if suggestions.empty?
      
      output = []
      output << "\n" + "=" * 80
      output << "Grammar Check Results".bold.cyan
      output << "=" * 80
      output << ""
      
      suggestions.each_with_index do |suggestion, index|
        output << format_suggestion(suggestion, index + 1, text)
        output << "-" * 80 if index < suggestions.size - 1
      end
      
      output << "=" * 80
      output << "Total issues found: #{suggestions.size}".bold
      output << ""
      
      output.join("\n")
    end
    
    def self.format_suggestion(suggestion, number, text)
      lines = []
      
      # Issue number and type
      type_color = color_for_type(suggestion[:type])
      lines << "#{number}. [#{suggestion[:rule][:category]}] #{suggestion[:type]}".send(type_color).bold
      
      # Message
      lines << "   #{suggestion[:message]}".yellow
      
      # Context with highlighting
      context = suggestion[:context][:text]
      offset = suggestion[:context][:offset]
      length = suggestion[:context][:length]
      
      before = context[0...offset]
      error = context[offset...(offset + length)]
      after = context[(offset + length)..-1]
      
      lines << "   Context: #{before}#{"#{error}".red.bold}#{after}"
      
      # Suggestions
      unless suggestion[:replacements].empty?
        replacements = suggestion[:replacements].map { |r| "\"#{r}\"" }.join(", ")
        lines << "   Suggestions: #{replacements}".green
      end
      
      lines << ""
      lines.join("\n")
    end
    
    def self.color_for_type(type)
      case type
      when /error/i
        :red
      when /warning/i
        :yellow
      when /style/i
        :blue
      else
        :white
      end
    end
    
    def self.format_summary(suggestions)
      return "" if suggestions.empty?
      
      categories = suggestions.group_by { |s| s[:rule][:category] }
      
      output = []
      output << "\nSummary by Category:".bold.cyan
      categories.each do |category, items|
        output << "  • #{category}: #{items.size} issue(s)"
      end
      
      output.join("\n")
    end
  end
end
