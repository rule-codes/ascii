#if Parser

    extension ASCII.Newline {
        public struct CRLF: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Newline.CRLF: Swift.Equatable {}
    extension ASCII.Newline.CRLF: Swift.Hashable {}
#endif
