#if Parser

    extension ASCII.Identifier {
        public struct C: Sendable {
            @inlinable
            public init() {}
        }
    }

    extension ASCII.Identifier {
        // swift-linter:disable:next compound type name
        // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
        @available(*, deprecated, renamed: "ASCII.Identifier.C")
        public typealias CStyle = ASCII.Identifier.C
    }
#endif
