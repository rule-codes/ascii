#if Parser
    public import Byte
    public import Cursor
    public import Iterator
    public import Parser
    public import Radix

    extension ASCII.Integer {

        public struct Parser<Input: Cursor.`Protocol`, T: FixedWidthInteger>
        where Input.Element == Byte, Input.Failure == Never {

            public let radix: Radix

            public let sign: ASCII.Digits.Sign

            public let count: ASCII.Digits.Count

            @inlinable
            public init(radix: Radix, sign: ASCII.Digits.Sign = .none, count: ASCII.Digits.Count = .greedy) {
                self.radix = radix
                self.sign = sign
                self.count = count
            }
        }
    }

    extension ASCII.Integer.Parser: Parsing {

        public typealias Output = T

        public typealias Failure = ASCII.Integer.Error

        public typealias Body = Never

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) -> T {
            try ASCII.Integer.parse(
                &input,
                as: T.self,
                base: radix.base,
                sign: sign,
                count: count,
                value: { byte in
                    guard byte < 0x80 else { return nil }
                    return radix.position(of: Unicode.Scalar(byte)).flatMap { Int(exactly: $0) }
                }
            )
        }
    }

    extension ASCII.Integer.Parser: Swift.Sendable where Input: Swift.Sendable, T: Swift.Sendable {}
    extension ASCII.Integer.Parser: Swift.Equatable where Input: Swift.Equatable, T: Swift.Equatable {}
    extension ASCII.Integer.Parser: Swift.Hashable where Input: Swift.Hashable, T: Swift.Hashable {}
#endif
