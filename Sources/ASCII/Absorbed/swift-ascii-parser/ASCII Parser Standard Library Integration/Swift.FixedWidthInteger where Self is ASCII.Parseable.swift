#if Parser
    public import Byte
    public import Cursor

    extension Swift.FixedWidthInteger where Self: ASCII.Parseable {

        @inlinable
        public init<Bytes: Swift.Collection>(ascii bytes: Bytes) throws(ASCII.Decimal.Error)
        where Bytes.Element == Byte {
            var input = Swift.Array(bytes)[...]
            let leaf = ASCII.Decimal.Parser<ArraySlice<Byte>, Self>()
            self = try leaf.parse(&input)
        }
    }
#endif
