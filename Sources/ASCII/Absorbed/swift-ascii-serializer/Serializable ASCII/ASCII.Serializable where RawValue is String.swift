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

            // swift-linter:disable:next chained rawvalue access
            // REASON: a raw value of String is the value's spelling, which this serializer writes out.
            for byte in value.rawValue.utf8 {
                buffer.append(ASCII.Code(byte))
            }
        }
    }
#endif
