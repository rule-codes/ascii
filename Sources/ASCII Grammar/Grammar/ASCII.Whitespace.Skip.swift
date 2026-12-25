#if Parser

    extension ASCII.Whitespace {
        public struct Skip: Sendable {

            public let kind: Kind

            @inlinable
            public init(kind: Kind = .any) {
                self.kind = kind
            }
        }
    }

    extension ASCII.Whitespace.Skip: Swift.Equatable {}
    extension ASCII.Whitespace.Skip: Swift.Hashable {}
#endif
