#if Parser
    public import Byte

    extension ASCII {

        public protocol Parseable {

            associatedtype Failure: Swift.Error

            init<Bytes: Swift.Collection>(ascii bytes: Bytes) throws(Failure)
            where Bytes.Element == Byte
        }
    }

    extension ASCII.Parseable {

        @_disfavoredOverload
        @inlinable
        public init(ascii text: some StringProtocol) throws(Failure) {
            try self.init(ascii: text.utf8.lazy.map(Byte.init(bitPattern:)))
        }
    }
#endif
