#
#  Parser Class
#
load "TinyToken.rb"
load "TinyLexer.rb"
class Parser < Lexer
	def initialize(filename)
    	super(filename)
    	consume()
			@errors = 0
   	end
   	
	def consume()
      	@lookahead = nextToken()
      	while(@lookahead.type == Token::WS)
        	@lookahead = nextToken()
      	end
   	end
  	
	def match(dtype)
      	if (@lookahead.type != dtype)
         	puts "Expected #{dtype} found #{@lookahead.text}"
					@errors += 1
      	end
      	consume()
   	end
   	
	def program()
        	puts "Entering STMTSEQ Rule"
					statementseq()
				puts "There were #{@errors} parse errors found."
   	end
	def statementseq()
		while( @lookahead.type != Token::EOF)
			puts "Entering STMT Rule"
			statement()
		if (@lookahead.type == Token::ENDOP)
			break
		end
		end
		puts "Exiting STMTSEQ Rule"
	end
	def statement()
		if (@lookahead.type == Token::PRINT)
			puts "Found PRINT Token: #{@lookahead.text}"
			match(Token::PRINT)
			puts "Entering EXP Rule"
			exp()
		elsif(@lookahead.type == Token::ID || @lookahead.type == Token::ASSGN|| @lookahead.type == Token::SEMICOLON)
			puts "Entering ASSGN Rule"
			assign()
		elsif	(@lookahead.type == Token::IFOP)
			puts "Entering IFSTMT Rule"
			ifstmt()
		elsif	(@lookahead.type == Token::WHILEOP)
			puts "Entering LOOPSTMT Rule"
			loopstmt()
		elsif (@lookahead.type == Token::ENDOP)
			#do nothing
		else
			puts "Expected print or id or if or while found #{@lookahead.text}"
			@errors += 1
			consume()
		end
		puts "Exiting STMT Rule"
	end
	def ifstmt()
		if (@lookahead.type == Token::IFOP)
			puts "Found IFOP Token: #{@lookahead.text}"
			match(Token::IFOP)			
		else 
			puts "Expected if found #{@lookahead.text}"
			@errors += 1
			consume()
		end
		puts "Entering COMPARISON Rule"
		comparison()
		if (@lookahead.type == Token::THENOP)
			puts "Found THENOP Token: #{@lookahead.text}"
			match(Token::THENOP)
		else 
			puts "Expected then found #{@lookahead.text}"
			@errors += 1
			consume()
		end
		puts "Entering STMTSEQ Rule"
		statementseq()
		if (@lookahead.type == Token::ENDOP)
			puts "Found ENDOP Token: #{@lookahead.text}"
			match(Token::ENDOP)
		else 
			puts "Expected end found #{@lookahead.text}"
			@errors += 1
			consume()
		end
		puts "Exiting IFSTMT Rule"
	end
	def loopstmt()
		if (@lookahead.type == Token::WHILEOP)
			puts "Found WHILEOP Token: #{@lookahead.text}"
			match(Token::WHILEOP)
		else 
			puts "Expected while found #{@lookahead.text}"
			@errors += 1
			consume()
		end
		puts "Entering COMPARISON Rule"
		comparison()
		if (@lookahead.type == Token::THENOP)
			puts "Found THENOP Token: #{@lookahead.text}"
			match(Token::THENOP)
		else 
			puts "Expected then found #{@lookahead.text}"
			@errors += 1
			consume()
		end
		puts "Entering STMTSEQ Rule"
		statementseq()
		if (@lookahead.type == Token::ENDOP)
			puts "Found ENDOP Token: #{@lookahead.text}"
			match(Token::ENDOP)
		else 
			puts "Expected end found #{@lookahead.text}"
			@errors += 1
			consume()
		end
		puts "Exiting LOOPSTMT Rule"
	end
	def comparison()
		puts "Entering FACTOR Rule"
		factor()
		if (@lookahead.type == Token::LT)
			puts "Found LT Token: #{@lookahead.text}"
			match(Token::LT)
		elsif (@lookahead.type == Token::GT)
			puts "Found GT Token: #{@lookahead.text}"
			match(Token::GT)
		elsif (@lookahead.type == Token::ANDOP)
			puts "Found ANDOP Token: #{@lookahead.text}"
			match(Token::ANDOP)
		else 
			puts "Expected < or > or & found #{@lookahead.text}"
			@errors += 1
			consume()
		end
		puts "Entering FACTOR Rule"
		factor()
		puts "Exiting COMPARISON Rule"
	end
	def assign()
		if (@lookahead.type == Token::ID)
			puts "Found ID Token: #{@lookahead.text}"
			match(Token::ID)
		else
			puts "Expected id found #{@lookahead.text}"
			@errors += 1
			consume()
		end
			if(@lookahead.type == Token::ASSGN)
				puts "Found ASSGN Token: #{@lookahead.text}"
				match(Token::ASSGN)
			else
				puts "Expected = found #{@lookahead.text}"
				@errors += 1
				consume()
			end
			puts "Entering EXP Rule"
			exp()
			puts "Exiting ASSGN Rule"
	end
	def exp()
		puts "Entering TERM Rule"
		term()
		puts "Entering ETAIL Rule"
		etail()
		puts "Exiting EXP Rule"
	end
	def etail()
		if(	@lookahead.type == Token::ADDOP)
		puts "Found ADDOP Token: #{@lookahead.text}"
		match(Token::ADDOP)
		puts "Entering TERM Rule"
		term()
		puts "Entering ETAIL Rule"
		etail()
		elsif(@lookahead.type == Token::SUBOP)
		puts "Found SUBOP Token: #{@lookahead.text}"
		match(Token::SUBOP)
		puts "Entering TERM Rule"
		term()
		puts "Entering ETAIL Rule"
		etail()
		else
			puts "Did not find ADDOP or SUBOP Token, choosing EPSILON production"
		end
		puts "Exiting ETAIL Rule"
	end
	def term()
		puts "Entering FACTOR Rule"
		factor()
		puts "Entering TTAIL Rule"
		ttail()
		puts "Exiting TERM Rule"
	end
	def ttail()
		if(	@lookahead.type == Token::MULTOP)
			puts "Found MULTOP Token: #{@lookahead.text}"
			match(Token::MULTOP)
			puts "Entering FACTOR Rule"
			factor()
			puts "Entering TTAIL Rule"
			ttail()
		elsif(@lookahead.type == Token::DIVOP)
			puts "Found DIVOP Token: #{@lookahead.text}"
			match(Token::DIVOP)
			puts "Entering FACTOR Rule"
			factor()
			puts "Entering TTAIL Rule"
			ttail()
		else
			puts "Did not find MULTOP or DIVOP Token, choosing EPSILON production"
		end
		puts "Exiting TTAIL Rule"
	end
	def factor()
		if(	@lookahead.type == Token::LPAREN)
			puts "Found LPAREN Token: #{@lookahead.text}"
			match(Token::LPAREN)
			puts "Entering EXP Rule"
			exp()
			puts "Found RPAREN Token: #{@lookahead.text}"
			match(Token::RPAREN)
		elsif(	@lookahead.type == Token::INT)
			puts "Found INT Token: #{@lookahead.text}"
			match(Token::INT)
		elsif (@lookahead.type == Token::ID)
			puts "Found ID Token: #{@lookahead.text}"
			match(Token::ID)
		else
			puts "Expected ( or INT or ID found #{@lookahead.text}"
			@errors += 1
			consume()
		end

		puts "Exiting FACTOR Rule"
	end
end
