#if Parser

    extension ASCII.Newline {
        public struct LF: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Newline.LF: Swift.Equatable {}
    extension ASCII.Newline.LF: Swift.Hashable {}
#endif
