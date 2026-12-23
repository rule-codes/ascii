#if Parser

    extension ASCII.Newline {
        public struct CR: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Newline.CR: Swift.Equatable {}
    extension ASCII.Newline.CR: Swift.Hashable {}
#endif
