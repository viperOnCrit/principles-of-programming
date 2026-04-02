#
#  Class Lexer - Reads a TINY program and emits tokens
#
class Lexer
  # Constructor - Is passed a file to scan and outputs a token
  #               each time nextToken() is invoked.
  #   @c        - A one character lookahead
  def initialize(filename)
    # Need to modify this code so that the program
    # doesn't abend if it can't open the file but rather
    # displays an informative message
    begin
      @f = File.open(filename, 'r:utf-8')
    rescue Errno::ENOENT
      puts 'Error: File not found'
      return
    end

    # Go ahead and read in the first character in the source
    # code file (if there is one) so that you can begin
    # lexing the source code file
    if !@f.eof?
      @c = @f.getc
    else
      @c = 'eof'
      @f.close
    end
  end

  # Method nextCh() returns the next character in the file
  def nextCh()
		if (! @f.eof?)
			@c = @f.getc()
		else
			@c = "eof"
		end
		
		return @c
	end

  # Method nextToken() reads characters in the file and returns
  # the next token
  def nextToken

    if @c == 'eof'
      return Token.new(Token::EOF, 'eof')

    elsif whitespace?(@c)
      str = ''

      while whitespace?(@c)
        str += @c
        nextCh
      end

      return Token.new(Token::WS, str)
      
    elsif numeric?(@c)
      tok = ''
      while numeric?(@c)
        tok += @c
        nextCh
      end
      return Token.new(Token::INT, tok)

    elsif letter?(@c)
      tok = ''
      while letter?(@c)
        tok += @c
        nextCh
      end
      if tok == 'print'
        return Token.new(Token::PRINT, tok)
      end
      return Token.new(Token::ID, tok)
      
    elsif @c == '('
      tok = @c
      nextCh()
      return Token.new(Token::LPAREN, tok)
    elsif @c == ')'
      tok = @c
      nextCh()
      return  Token.new(Token::RPAREN, tok)
    elsif @c == '+'
      tok = @c
      nextCh
      return Token.new(Token::ADDOP, tok)
    elsif @c == '!'
      tok = @c
      nextCh
      return Token.new(Token::NOT, tok)
    elsif @c == ';'
      tok = @c
      nextCh
      return Token.new(Token::SEMICOLON, tok)
    elsif @c == '='
      tok = @c
      nextCh
      return Token.new(Token::EQUALS, tok)
    elsif @c == '/'
      tok = @c
      nextCh
      return Token.new(Token::DIVOP, tok)
    elsif @c == '<'
      tok = @c
      nextCh
      return Token.new(Token::LESSTHAN, tok)
    elsif @c == '>'
      tok = @c
      nextCh
      return Token.new(Token::GREATERTHAN, tok)
    elsif @c == '*'
      tok = @c
      nextCh
      return Token.new(Token::MULTOP, tok)
    elsif @c == '&'
      tok = @c
      nextCh
      return Token.new(Token::AND, tok)
    else
      tok= @c
      nextCh
      return Token.new(Token::UNKWN, @c)
    end
    # elsif ...
    # more code needed here! complete the code here
    # so that your scanner can correctly recognize,
    # print (to a text file), and display all tokens
    # in our grammar that we found in the source code file

    # FYI: You don't HAVE to just stick to if statements
    # any type of selection statement "could" work. We just need
    # to be able to programatically identify tokens that we
    # encounter in our source code file.

    # don't want to give back nil token!
    # remember to include some case to handle
    # unknown or unrecognized tokens.
    # below is an example of how you "could"
    # create an "unknown" token directly from
    # this scanner. You could also choose to define
    # this "type" of token in your token class

    # this should never be reached, infact, it should be impossible
  end
end

#
# Helper methods for Scanner
#
def letter?(lookAhead)
  lookAhead =~ /^[a-z]|[A-Z]$/
end

def numeric?(lookAhead)
  lookAhead =~ /^(\d)+$/
end

def whitespace?(lookAhead)
  lookAhead =~ /^(\s)+$/
end
