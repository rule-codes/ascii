#if Parser

    extension ASCII.Whitespace {
        public struct `Any`: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Whitespace.`Any`: Swift.Equatable {}
    extension ASCII.Whitespace.`Any`: Swift.Hashable {}
#endif
