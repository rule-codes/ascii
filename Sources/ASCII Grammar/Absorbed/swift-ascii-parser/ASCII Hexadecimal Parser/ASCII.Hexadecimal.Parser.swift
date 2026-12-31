#if Parser
    public import Byte
    import Checkpoint
    public import Cursor
    public import Iterator
    public import Parser

    extension ASCII.Hexadecimal {

        public struct Parser<Input: Cursor.`Protocol`, T: FixedWidthInteger>
        where Input.Element == Byte, Input.Failure == Never {

            public let sign: ASCII.Digits.Sign

            public let count: ASCII.Digits.Count

            @inlinable
            public init(sign: ASCII.Digits.Sign = .none, count: ASCII.Digits.Count = .greedy) {
                self.sign = sign
                self.count = count
            }
        }
    }

    extension ASCII.Hexadecimal.Parser: Parsing {

        public typealias Output = T

        public typealias Failure = ASCII.Hexadecimal.Error

        public typealias Body = Never

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) -> T {
            do throws(ASCII.Integer.Error) {
                return try ASCII.Integer.parse(
                    &input,
                    as: T.self,
                    base: 16,
                    sign: sign,
                    count: count
                )
            } catch {
                switch error {
                case .noDigits: throw .noDigits
                case .overflow: throw .overflow
                case .insufficientDigits: throw .insufficientDigits
                case .invalidSign: throw .invalidSign
                case .invalidCount(let count): throw .invalidCount(count)
                }
            }
        }
    }

    extension ASCII.Hexadecimal.Parser: Swift.Sendable where Input: Swift.Sendable, T: Swift.Sendable {}
    extension ASCII.Hexadecimal.Parser: Swift.Equatable where Input: Swift.Equatable, T: Swift.Equatable {}
    extension ASCII.Hexadecimal.Parser: Swift.Hashable where Input: Swift.Hashable, T: Swift.Hashable {}
#endif
