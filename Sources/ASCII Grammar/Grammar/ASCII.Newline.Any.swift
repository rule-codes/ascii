#if Parser

    extension ASCII.Newline {
        public struct `Any`: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Newline.`Any`: Swift.Equatable {}
    extension ASCII.Newline.`Any`: Swift.Hashable {}
#endif
