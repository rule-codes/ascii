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

    extension ASCII.Quoted.Single: Swift.Equatable {}
    extension ASCII.Quoted.Single: Swift.Hashable {}
#endif
