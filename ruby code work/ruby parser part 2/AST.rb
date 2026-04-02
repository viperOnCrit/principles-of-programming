class AST
  # attr_accessor :down
  # attr_accessor :right
  # attr_accessor :token

   def initialize(tok)
      @token = tok
      @down = nil
      @right = nil
   end
   
   def get_token()
      return @token
   end
   
   def set_token(x)
      @token = x
   end

   def addChild(node)
      if (node == nil) then return nil end
      t = @down
      if (t != nil)
         while (t.getNextSibling() != nil)
             t = t.getNextSibling()
         end
         t.setNextSibling(node)
      else
         self.setFirstChild(node) 
      end
   end
   def swapChildren()
      if @down && @down.getNextSibling
        first_child = @down
        second_child = @down.getNextSibling
  
        # Swap the children
        @down = second_child
        first_child.setNextSibling(second_child.getNextSibling)
        second_child.setNextSibling(first_child)
      else
        raise "Node does not have two children to swap"
      end
    end
   
   def getFirstChild
      return @down
   end
   
   def setFirstChild(c)
       @down = c
   end
   
   def getNextSibling
      return @right
   end
   
   def setNextSibling(n)
      @right = n
   end
   
   def to_s
     return @token.to_s    
   end
   
   def toStringList
      t = self
      ts = ""
      if (t.getFirstChild() != nil)then ts += " (" end
      ts += " #{self.to_s()}"
      if (t.getFirstChild() != nil)
         ts += t.getFirstChild().toStringList()
      end
      if (t.getFirstChild() != nil)then  ts += " )" end
      if (t.getNextSibling() != nil)
         ts += t.getNextSibling().toStringList()
      end
      return ts
   end
end  

