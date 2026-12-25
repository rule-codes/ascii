#if Serializer
    extension ASCII.Decimal {

        public struct Serializer<T: FixedWidthInteger>: Sendable {

            @inlinable
            public init() {}
        }
    }

    extension ASCII.Decimal.Serializer: Serializing {

        public typealias Output = T

        public typealias Buffer = [ASCII.Code]

        public typealias Failure = Never

        @inlinable
        public func serialize(_ output: borrowing T, into buffer: inout [ASCII.Code]) {
            ASCII.Decimal.serialize(output, into: &buffer)
        }
    }

    extension ASCII.Decimal.Serializer: Swift.Equatable where T: Swift.Equatable {}
    extension ASCII.Decimal.Serializer: Swift.Hashable where T: Swift.Hashable {}
#endif
