#if Parser
    public import Byte
    public import Cursor

    extension Swift.UInt32: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.UInt32> { .init() }
    }
#endif
