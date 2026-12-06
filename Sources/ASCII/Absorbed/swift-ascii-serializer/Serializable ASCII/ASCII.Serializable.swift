#if Serializer
    extension ASCII {

        public protocol Serializable {

            static func serialize<Buffer: RangeReplaceableCollection>(
                _ serializable: borrowing Self,
                into buffer: inout Buffer
            ) where Buffer.Element == ASCII.Code
        }
    }
#endif

#if Serializer
    extension ASCII.Serializable {

        @inlinable
        public var codes: [ASCII.Code] {
            var buffer: [ASCII.Code] = []
            Self.serialize(self, into: &buffer)
            return buffer
        }

        @inlinable
        public var serialized: [Byte] {
            codes.map({ $0.byte })
        }
    }
#endif
