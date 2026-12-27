#if Parser
    import ASCII_Grammar
    import Parser
    import Testing

    enum `Parser.Comment Tests` {}

    extension `Parser.Comment Tests` {
        @Suite
        struct `ASCII.Comment` {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }
    }

    extension `Parser.Comment Tests`.`ASCII.Comment`.Unit {
        @Test
        func `Line parses C-style comment`() throws {
            let parser = ASCII.Comment.Line()
            var input = "// hello\nworld"[...].utf8

            let result = try parser.parse(&input)

            #expect(result == " hello")
            #expect(input.first == UInt8(ascii: "\n"))
        }

        @Test
        func `Line parses hash comment`() throws {
            let parser = ASCII.Comment.Line(prefix: "#")
            var input = "# comment\nnext"[...].utf8

            let result = try parser.parse(&input)

            #expect(result == " comment")
        }

        @Test
        func `Block parses simple block comment`() throws {
            let parser = ASCII.Comment.Block()
            var input = "/* hello */rest"[...].utf8

            let result = try parser.parse(&input)

            #expect(result == " hello ")
            #expect(input.first == UInt8(ascii: "r"))
        }

        @Test
        func `Block parses nested comment when nestable`() throws {
            let parser = ASCII.Comment.Block(nestable: true)
            var input = "/* outer /* inner */ end */rest"[...].utf8

            let result = try parser.parse(&input)

            #expect(result == " outer /* inner */ end ")
            #expect(input.first == UInt8(ascii: "r"))
        }
    }

    extension `Parser.Comment Tests`.`ASCII.Comment`.`Edge Case` {
        @Test
        func `Line fails without prefix`() {
            let parser = ASCII.Comment.Line()
            var input = "not a comment"[...].utf8

            #expect(throws: Parser.Match.Error.self) {
                try parser.parse(&input)
            }
        }

        @Test
        func `Block fails when unterminated`() {
            let parser = ASCII.Comment.Block()
            var input = "/* unclosed"[...].utf8

            #expect(throws: ASCII.Comment.Block.Error.self) {
                try parser.parse(&input)
            }
        }

        @Test
        func `Block fails without opening delimiter`() {
            let parser = ASCII.Comment.Block()
            var input = "not a comment */"[...].utf8

            #expect(throws: ASCII.Comment.Block.Error.self) {
                try parser.parse(&input)
            }
        }

        @Test
        func `Line parses to end when no newline`() throws {
            let parser = ASCII.Comment.Line()
            var input = "// final comment"[...].utf8

            let result = try parser.parse(&input)

            #expect(result == " final comment")
            #expect(input.isEmpty)
        }

        @Test
        func `Block with an empty opening nests nothing and ends`() throws {
            let parser = ASCII.Comment.Block(open: "", close: ";", nestable: true)
            var input = "abc;d"[...].utf8
            #expect(try parser.parse(&input) == "abc")
            #expect(Substring(input) == "d")
        }
    }
#endif
