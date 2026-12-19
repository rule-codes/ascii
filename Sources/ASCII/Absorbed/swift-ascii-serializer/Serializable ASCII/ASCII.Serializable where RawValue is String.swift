#if Serializer
    extension ASCII.Serializable
    where
        Self: Swift.RawRepresentable,
        Self.RawValue == String
    {

        @inlinable
        public static func serialize<Buffer: RangeReplaceableCollection>(
            _ value: borrowing Self,
            into buffer: inout Buffer
        ) where Buffer.Element == ASCII.Code {

            let spelling = value.rawValue
            for byte in spelling.utf8 {
                buffer.append(ASCII.Code(byte))
            }
        }
    }
#endif
