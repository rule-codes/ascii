#if Parser

    extension ASCII.Whitespace {
        public struct Horizontal: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Whitespace.Horizontal: Swift.Equatable {}
    extension ASCII.Whitespace.Horizontal: Swift.Hashable {}
#endif
