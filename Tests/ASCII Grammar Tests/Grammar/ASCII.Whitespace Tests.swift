#if Parser
    import ASCII_Grammar
    import Parser
    import Testing

    enum `Parser.Whitespace Tests` {}

    extension `Parser.Whitespace Tests` {
        @Suite
        struct `ASCII.Whitespace` {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }
    }

    extension `Parser.Whitespace Tests`.`ASCII.Whitespace`.Unit {
        @Test
        func `Horizontal consumes spaces`() throws {
            let parser = ASCII.Whitespace.Horizontal()
            var input = "   abc"[...].utf8

            let count = try parser.parse(&input)

            #expect(count == 3)
        }

        @Test
        func `Horizontal consumes tabs`() throws {
            let parser = ASCII.Whitespace.Horizontal()
            var input = "\t\tabc"[...].utf8

            let count = try parser.parse(&input)

            #expect(count == 2)
        }

        @Test
        func `Horizontal consumes mixed spaces and tabs`() throws {
            let parser = ASCII.Whitespace.Horizontal()
            var input = " \t abc"[...].utf8

            let count = try parser.parse(&input)

            #expect(count == 3)
        }

        @Test
        func `Skip is infallible and returns Void`() {
            let parser = ASCII.Whitespace.Skip()
            var input = "   abc"[...].utf8

            parser.parse(&input)

            #expect(input.first == UInt8(ascii: "a"))
        }
    }

    extension `Parser.Whitespace Tests`.`ASCII.Whitespace`.`Edge Case` {
        @Test
        func `Horizontal fails with no whitespace`() {
            let parser = ASCII.Whitespace.Horizontal()
            var input = "abc"[...].utf8

            #expect(throws: Parser.Constraint.Error.self) {
                try parser.parse(&input)
            }
        }

        @Test
        func `Skip succeeds with no whitespace`() {
            let parser = ASCII.Whitespace.Skip()
            var input = "abc"[...].utf8

            parser.parse(&input)

            #expect(input.first == UInt8(ascii: "a"))
        }

        @Test
        func `Skip on empty input`() {
            let parser = ASCII.Whitespace.Skip()
            var input = ""[...].utf8

            parser.parse(&input)

            #expect(input.isEmpty)
        }
    }

    extension `Parser.Whitespace Tests`.`ASCII.Whitespace`.Unit {
        @Test
        func `Vertical counts each line ending once`() throws {
            var input = "\n\r\n\ra"[...].utf8

            #expect(try ASCII.Whitespace.Vertical().parse(&input) == 3)
            #expect(Substring(input) == "a")
        }

        @Test
        func `Any consumes spaces and line endings`() throws {
            var input = " \t\r\na"[...].utf8

            #expect(try ASCII.Whitespace.`Any`().parse(&input) == 4)
            #expect(Substring(input) == "a")
        }

        @Test(arguments: [
            (ASCII.Whitespace.Skip.Kind.horizontal, "\n\ra"),
            (ASCII.Whitespace.Skip.Kind.vertical, " a"),
            (ASCII.Whitespace.Skip.Kind.any, "a"),
        ])
        func `Skip consumes only its kind`(kind: ASCII.Whitespace.Skip.Kind, rest: String) {
            let text =
                switch kind {
                case .horizontal: " \t\n\ra"
                case .vertical: "\n\r\n\r a"
                case .any: " \n\t\ra"
                }
            var input = text[...].utf8

            ASCII.Whitespace.Skip(kind: kind).parse(&input)

            #expect(Substring(input) == rest)
        }
    }

    extension `Parser.Whitespace Tests`.`ASCII.Whitespace`.`Edge Case` {
        @Test
        func `Vertical and Any refuse input that starts with text`() {
            var vertical = "a"[...].utf8
            var any = "a"[...].utf8

            #expect(throws: Parser.Constraint.Error.self) {
                try ASCII.Whitespace.Vertical().parse(&vertical)
            }
            #expect(throws: Parser.Constraint.Error.self) {
                try ASCII.Whitespace.`Any`().parse(&any)
            }
        }
    }
#endif
