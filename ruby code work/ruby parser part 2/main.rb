load "TinyParser.rb"

parse = Parser.new("input9.tiny")
mytree = parse.program()
puts mytree.toStringList()
