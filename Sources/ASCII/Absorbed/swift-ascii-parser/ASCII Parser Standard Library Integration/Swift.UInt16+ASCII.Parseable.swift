#if Parser
    public import Byte
    public import Cursor

    extension Swift.UInt16: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.UInt16> { .init() }
    }
#endif
