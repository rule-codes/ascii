#if Parser

    extension ASCII.Identifier {
        public struct C: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Identifier {
        @available(*, deprecated, renamed: "ASCII.Identifier.C")
        public typealias CStyle = ASCII.Identifier.C
    }
#endif
