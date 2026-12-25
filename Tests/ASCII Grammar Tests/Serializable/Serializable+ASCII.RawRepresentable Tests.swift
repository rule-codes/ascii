#if Serializer
    import ASCII_Grammar
    import Testing

    enum Command: String, ASCII.Serializable {
        case ok = "OK"
    }

    struct Frame: Swift.RawRepresentable, ASCII.Serializable {
        let rawValue: [Byte]
    }

    extension Command {
        @Suite struct `Raw values determine the ASCII representation` {
        }
    }

    extension Command.`Raw values determine the ASCII representation` {
        @Suite struct `Serialization preserves the represented bytes` {}
    }

    extension Command.`Raw values determine the ASCII representation`
        .`Serialization preserves the represented bytes`
    {
        @Test
        func `String raw values serialize as UTF8 bytes`() {
            #expect(Command.ok.serialized == [0x4F, 0x4B].map(Byte.init(bitPattern:)))
        }

        @Test
        func `String raw values serialize as ASCII codes`() {
            #expect(Command.ok.codes == [0x4F, 0x4B])
        }

        @Test
        func `The default output preserves the string raw value`() {
            let command = Command.ok

            let expected = command.rawValue.utf8.map { ASCII.Code($0) }
            #expect(command.codes == expected)
        }
    }

    extension Frame {
        @Suite struct `Raw values determine the ASCII representation` {
        }
    }

    extension Frame.`Raw values determine the ASCII representation` {
        @Suite struct `Serialization preserves the represented bytes` {}
    }

    extension Frame.`Raw values determine the ASCII representation`
        .`Serialization preserves the represented bytes`
    {
        @Test
        func `Byte raw values serialize without changing their values`() {
            #expect(
                Frame(rawValue: [0x3E, 0x4F, 0x4B].map(Byte.init(bitPattern:))).serialized
                    == [0x3E, 0x4F, 0x4B].map(Byte.init(bitPattern:))
            )
        }

        @Test
        func `Byte raw values serialize as ASCII codes`() {
            #expect(
                Frame(rawValue: [0x3E, 0x4F, 0x4B].map(Byte.init(bitPattern:))).codes == [
                    0x3E, 0x4F, 0x4B,
                ]
            )
        }

        @Test
        func `The default output preserves the byte raw value`() {
            let value = Frame(rawValue: [0x3E, 0x4F, 0x4B].map(Byte.init(bitPattern:)))

            let expected: [ASCII.Code] = [0x3E, 0x4F, 0x4B]
            #expect(value.codes == expected)
        }
    }
#endif
