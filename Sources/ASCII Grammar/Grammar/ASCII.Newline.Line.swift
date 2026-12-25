#if Parser

    extension ASCII.Newline {
        public struct Line: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Newline.Line: Swift.Equatable {}
    extension ASCII.Newline.Line: Swift.Hashable {}
#endif
