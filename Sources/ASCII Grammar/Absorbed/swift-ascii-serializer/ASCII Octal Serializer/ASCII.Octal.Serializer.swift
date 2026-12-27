#if Serializer
    extension ASCII.Octal {

        public struct Serializer<T: FixedWidthInteger>: Sendable {

            @inlinable
            public init() {}
        }
    }

    extension ASCII.Octal.Serializer: Serializing {

        public typealias Output = T

        public typealias Buffer = [ASCII.Code]

        public typealias Failure = Never

        public typealias Body = Never

        @inlinable
        public func serialize(_ output: T, into buffer: inout [ASCII.Code]) {
            ASCII.Serializer.append(output, bits: 3, to: &buffer)
        }
    }

    extension ASCII.Octal.Serializer: Swift.Equatable where T: Swift.Equatable {}
    extension ASCII.Octal.Serializer: Swift.Hashable where T: Swift.Hashable {}
#endif
