#if Parser
    public import Byte
    public import Cursor

    extension Swift.UInt: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.UInt> { .init() }
    }
#endif
