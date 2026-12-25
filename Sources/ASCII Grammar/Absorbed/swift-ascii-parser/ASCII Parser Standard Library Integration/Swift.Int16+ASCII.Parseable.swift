#if Parser
    public import Byte
    public import Cursor

    extension Swift.Int16: ASCII.Parseable {

        public static var parser: ASCII.Decimal.Parser<ArraySlice<Byte>, Swift.Int16> { .init() }
    }
#endif
