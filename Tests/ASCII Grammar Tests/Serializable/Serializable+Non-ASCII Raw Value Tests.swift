#if Serializer
    import ASCII_Grammar
    import Standard_Library_Extensions_Test_Support
    import Testing

    enum Accent: String, ASCII.Serializable {
        case acute = "é"
    }

    extension Accent {
        @Suite(.hang) struct `A raw value that is not ASCII breaks the conformance` {
        }
    }

    extension Accent.`A raw value that is not ASCII breaks the conformance` {

        @Test
        func `The String serializer traps for a raw value that is not ASCII`() async {
            await #expect(processExitsWith: .failure) {
                _ = Accent.acute.codes
            }
        }

        @Test
        func `The byte array serializer traps for a raw value that is not ASCII`() async {
            await #expect(processExitsWith: .failure) {
                _ = Frame(rawValue: [0x4F, 0x80].map(Byte.init(bitPattern:))).codes
            }
        }
    }
#endif
