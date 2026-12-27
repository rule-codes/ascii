#if Serializer
    extension ASCII.Binary {

        public struct Serializer<T: FixedWidthInteger>: Sendable {

            @inlinable
            public init() {}
        }
    }

    extension ASCII.Binary.Serializer: Serializing {

        public typealias Output = T

        public typealias Buffer = [ASCII.Code]

        public typealias Failure = Never

        public typealias Body = Never

        @inlinable
        public func serialize(_ output: T, into buffer: inout [ASCII.Code]) {
            ASCII.Serializer.append(output, bits: 1, to: &buffer)
        }
    }

    extension ASCII.Binary.Serializer: Swift.Equatable where T: Swift.Equatable {}
    extension ASCII.Binary.Serializer: Swift.Hashable where T: Swift.Hashable {}
#endif
