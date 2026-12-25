#if Parser
    public import ASCII_Grammar

    extension Swift.ArraySlice where Element == Byte {

        public static func bytes(_ values: UInt8...) -> ArraySlice<Byte> {
            values.map(Byte.init(bitPattern:))[...]
        }
    }
#endif
