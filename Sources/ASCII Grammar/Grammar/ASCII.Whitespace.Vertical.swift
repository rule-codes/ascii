#if Parser

    extension ASCII.Whitespace {
        public struct Vertical: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Whitespace.Vertical: Swift.Equatable {}
    extension ASCII.Whitespace.Vertical: Swift.Hashable {}
#endif
