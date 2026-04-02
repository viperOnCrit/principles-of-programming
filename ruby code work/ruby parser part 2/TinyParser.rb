#
#  Parser Class
#
load "TinyLexer.rb"
load "TinyToken.rb"
load "AST.rb"

class Parser < Lexer

    def initialize(filename)
        super(filename)
        consume()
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
			@errors_found+=1
        end
        consume()
    end

	def program()
        p = AST.new(Token.new("program","program"))
                statementseq()
            puts "There were #{@errors} parse errors found."
   end
    def program()
    	@errors_found = 0
		
		p = AST.new(Token.new("program","program"))
		
	    while( @lookahead.type != Token::EOF)
            p.addChild(statement())
        end
        
        puts "There were #{@errors_found} parse errors found."
      
		return p
    end

    def statement()
		stmt = AST.new(Token.new("statement","statement"))
        if (@lookahead.type == Token::PRINT)
			stmt = AST.new(@lookahead)
            match(Token::PRINT)
            stmt.addChild(exp())
        else
            stmt = assign()
        end
		return stmt
    end

    def exp()
        exp_ast = term()
        etail_ast = etail()
        if etail_ast
            etail_ast.addChild(exp_ast)
            etail_ast.swapChildren()
            return etail_ast
        else
            return exp_ast
        end
    end

    def term()
        term_ast = factor()
        ttail_ast = ttail()
        if ttail_ast
            ttail_ast.addChild(term_ast)
            ttail_ast.swapChildren()
            return ttail_ast
        else
            return term_ast
        end
    end

    def factor()
        if (@lookahead.type == Token::LPAREN)
            match(Token::LPAREN)
            exp_ast = exp()
            if (@lookahead.type == Token::RPAREN)
                match(Token::RPAREN)
            else
                match(Token::RPAREN)
            end
            return exp_ast
        elsif (@lookahead.type == Token::INT)
            int_ast = AST.new(@lookahead)
            match(Token::INT)
            return int_ast
        elsif (@lookahead.type == Token::ID)
            id_ast = AST.new(@lookahead)
            match(Token::ID)
            return id_ast
        else
            puts "Expected ( or INT or ID found #{@lookahead.text}"
            @errors_found += 1
            consume()
            return nil
        end
    end

    def ttail()
        if (@lookahead.type == Token::MULTOP)
            mult = AST.new(@lookahead)
            match(Token::MULTOP)
            mult.addChild(factor())
            mult.addChild(ttail())
            return mult
        elsif (@lookahead.type == Token::DIVOP)
            div = AST.new(@lookahead)
            match(Token::DIVOP)
            div.addChild(ttail())
            div.addChild(factor())
            return div
		else
			return nil
        end
    end

    def etail()
        if (@lookahead.type == Token::ADDOP)
            add = AST.new(@lookahead)
            match(Token::ADDOP)
            add.addChild(term())
            add.addChild(etail())
            return add
        elsif (@lookahead.type == Token::SUBOP)
            sub = AST.new(@lookahead)
            add.addChild(term())
            add.addChild(etail())
            return sub
		else
			return nil
        end
    end

    def assign()
        assgn = AST.new(Token.new("assignment","assignment"))
		if (@lookahead.type == Token::ID)
			idtok = AST.new(@lookahead)
			match(Token::ID)
			if (@lookahead.type == Token::ASSGN)
				assgn = AST.new(@lookahead)
				assgn.addChild(idtok)
            	match(Token::ASSGN)
				assgn.addChild(exp())
        	else
				match(Token::ASSGN)
			end
		else
			match(Token::ID)
        end
		return assgn
	end
end
