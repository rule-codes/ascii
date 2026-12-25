#if Parser
    public import Parser

    extension ASCII.Quoted {
        public struct Doubling: Sendable {

            public let quote: UInt8

            @inlinable
            public init(quote: UInt8 = .ascii.quotationMark) {
                self.quote = quote
            }
        }
    }

    extension ASCII.Quoted.Doubling: Swift.Equatable {}
    extension ASCII.Quoted.Doubling: Swift.Hashable {}
#endif
