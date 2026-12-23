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

    extension ASCII.Quoted.Double: Swift.Equatable {}
    extension ASCII.Quoted.Double: Swift.Hashable {}
#endif
