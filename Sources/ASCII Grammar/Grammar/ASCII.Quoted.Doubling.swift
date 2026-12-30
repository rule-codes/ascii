#if Parser
    extension ASCII.Quoted {
        public struct Doubling: Sendable {

            public let quote: ASCII.Code

            @inlinable
            public init(quote: ASCII.Code = .quotationMark) {
                self.quote = quote
            }
        }
    }

    extension ASCII.Quoted.Doubling: Swift.Equatable {}
    extension ASCII.Quoted.Doubling: Swift.Hashable {}
#endif
