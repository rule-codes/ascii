#if Parser

    extension ASCII.Quoted {
        public struct Single: Sendable {

            public let allowNewlines: Bool

            @inlinable
            public init(allowNewlines: Bool = false) {
                self.allowNewlines = allowNewlines
            }
        }
    }
#endif
