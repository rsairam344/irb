module GrammarAgent
  class GrammarChecker
    include HTTParty
    
    # Using public LanguageTool API
    base_uri 'https://api.languagetoolplus.com/v2'
    
    def initialize(language: 'en-US')
      @language = language
    end
    
    def check(text)
      return [] if text.nil? || text.strip.empty?
      
      response = self.class.post('/check', 
        body: {
          text: text,
          language: @language,
          enabledOnly: false
        }
      )
      
      if response.success?
        parse_response(response.parsed_response)
      else
        handle_error(response)
        []
      end
    rescue StandardError => e
      puts "Error checking grammar: #{e.message}".red
      []
    end
    
    private
    
    def parse_response(data)
      return [] unless data && data['matches']
      
      data['matches'].map do |match|
        {
          message: match['message'],
          short_message: match['shortMessage'],
          offset: match['offset'],
          length: match['length'],
          replacements: match['replacements']&.first(3)&.map { |r| r['value'] } || [],
          rule: {
            id: match['rule']['id'],
            category: match['rule']['category']['name'],
            issue_type: match['rule']['issueType']
          },
          context: {
            text: match['context']['text'],
            offset: match['context']['offset'],
            length: match['context']['length']
          },
          type: match['type']['typeName']
        }
      end
    end
    
    def handle_error(response)
      puts "API Error: #{response.code} - #{response.message}".red
      puts "Response: #{response.body}".yellow if response.body
    end
  end
end
