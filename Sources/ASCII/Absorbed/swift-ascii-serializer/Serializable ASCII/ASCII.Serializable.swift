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

        @available(*, deprecated, renamed: "codes")
        @inlinable
        // swift-linter:disable:next compound identifier
        // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
        public var asciiCodes: [ASCII.Code] { codes }

        @inlinable
        public var serialized: [Byte] {
            codes.map({ $0.byte })
        }
    }
#endif
