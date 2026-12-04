#if Parser

    extension ASCII.Quoted {
        public struct Single: Sendable {

            public let multiline: Bool

            // swift-linter:disable:next compound identifier
            // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
            @available(*, deprecated, renamed: "multiline")
            public var allowNewlines: Bool { multiline }

            @inlinable
            public init(multiline: Bool = false) {
                self.multiline = multiline
            }

            // swift-linter:disable:next compound identifier
            // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
            @available(*, deprecated, renamed: "init(multiline:)")
            @inlinable
            public init(allowNewlines: Bool) {
                self.init(multiline: allowNewlines)
            }
        }
    }
#endif
