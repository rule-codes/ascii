#if Parser
    public import Byte
    public import Cursor

    extension Swift.UInt8: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.UInt8> { .init() }
    }
#endif
