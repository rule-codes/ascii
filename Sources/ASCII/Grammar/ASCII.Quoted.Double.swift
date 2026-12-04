#if Parser

    extension ASCII.Quoted {
        public struct Double: Sendable {

            public let multiline: Bool

            @inlinable
            public init(multiline: Bool = false) {
                self.multiline = multiline
            }
        }
    }

    extension ASCII.Quoted.Double {
        @available(*, deprecated, renamed: "multiline")
        // swift-linter:disable:next compound identifier
        // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
        public var allowNewlines: Bool { multiline }

        @available(*, deprecated, renamed: "init(multiline:)")
        @inlinable
        // swift-linter:disable:next compound identifier
        // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
        // swift-linter:disable:next bool public parameter
        // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
        public init(allowNewlines: Bool) {
            self.init(multiline: allowNewlines)
        }
    }
#endif
