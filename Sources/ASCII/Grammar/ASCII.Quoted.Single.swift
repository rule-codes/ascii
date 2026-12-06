#if Parser

    extension ASCII.Quoted {
        public struct Single: Sendable {

            public let multiline: Bool

            @inlinable
            public init(multiline: Bool = false) {
                self.multiline = multiline
            }
        }
    }

#endif
