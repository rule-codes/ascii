#if Parser
import ASCII
import Parser
import Testing

enum `Parser.Identifier Tests` {}

extension `Parser.Identifier Tests` {
    @Suite
    struct `ASCII.Identifier` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Parser.Identifier Tests`.`ASCII.Identifier`.Unit {
    @Test
    func `CStyle matches simple identifier`() throws {
        let parser = ASCII.Identifier.CStyle()
        var input = "hello world"[...].utf8

        let count = try parser.parse(&input)

        #expect(count == 5)
    }

    @Test
    func `CStyle matches identifier with underscore`() throws {
        let parser = ASCII.Identifier.CStyle()
        var input = "my_var = 1"[...].utf8

        let count = try parser.parse(&input)

        #expect(count == 6)
    }

    @Test
    func `CStyle matches underscore-only identifier`() throws {
        let parser = ASCII.Identifier.CStyle()
        var input = "_"[...].utf8

        let count = try parser.parse(&input)

        #expect(count == 1)
    }

    @Test
    func `CStyle matches identifier with digits`() throws {
        let parser = ASCII.Identifier.CStyle()
        var input = "x123"[...].utf8

        let count = try parser.parse(&input)

        #expect(count == 4)
    }
}

extension `Parser.Identifier Tests`.`ASCII.Identifier`.`Edge Case` {
    @Test
    func `CStyle fails when starting with digit`() {
        let parser = ASCII.Identifier.CStyle()
        var input = "123abc"[...].utf8

        #expect(throws: Match.Error.self) {
            try parser.parse(&input)
        }
    }

    @Test
    func `CStyle fails on empty input`() {
        let parser = ASCII.Identifier.CStyle()
        var input = ""[...].utf8

        #expect(throws: Match.Error.self) {
            try parser.parse(&input)
        }
    }
}
#endif
