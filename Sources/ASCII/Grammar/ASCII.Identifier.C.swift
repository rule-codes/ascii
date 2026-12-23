#if Parser

    extension ASCII.Identifier {
        public struct C: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Identifier.C: Swift.Equatable {}
    extension ASCII.Identifier.C: Swift.Hashable {}
#endif
