#if Parser
    import ASCII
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
#endif
