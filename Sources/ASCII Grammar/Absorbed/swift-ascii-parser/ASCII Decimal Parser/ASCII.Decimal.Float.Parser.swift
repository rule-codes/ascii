#if Parser
    public import Byte
    public import Checkpoint
    public import Cursor
    public import Iterator
    public import Parser

    extension ASCII.Decimal.Float {

        public struct Parser<Input: Cursor.`Protocol`, T: ASCII.Decimal.Float.Value>
        where Input.Element == Byte, Input.Failure == Never {

            public let nonfinite: ASCII.Decimal.Float.Nonfinite

            @inlinable
            public init(nonfinite: ASCII.Decimal.Float.Nonfinite = .rejected) {
                self.nonfinite = nonfinite
            }
        }
    }

    extension ASCII.Decimal.Float.Parser: Parsing {

        public typealias Output = T

        public typealias Failure = ASCII.Decimal.Float.Error

        public typealias Body = Never

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) -> T {
            let start = input.checkpoint
            var consumed = 0

            guard let firstByte = input.next() else { throw .empty }
            var negative = false
            let first = firstByte.bitPattern
            if first == 0x2D {
                negative = true
                consumed += 1
            } else if first == 0x2B {
                consumed += 1
            } else {
                input.seek(to: start)
            }

            if nonfinite == .accepted {
                if Self.take([0x69, 0x6E, 0x66], from: &input) {
                    _ = Self.take([0x69, 0x6E, 0x69, 0x74, 0x79], from: &input)
                    return negative ? -T.infinity : T.infinity
                }
                if Self.take([0x6E, 0x61, 0x6E], from: &input) {
                    return negative ? -T.nan : T.nan
                }
            }

            var mantissa: UInt64 = 0
            var nSignificantDigits = 0
            var nDigitsAfterPoint = 0
            var tooManyDigits = false
            var sawAnyDigit = false

            while true {
                let mark = input.checkpoint
                guard let byte = input.next() else { break }
                let b = byte.bitPattern
                guard b >= 0x30, b <= 0x39 else {
                    input.seek(to: mark)
                    break
                }
                sawAnyDigit = true
                if nSignificantDigits < 19 {
                    mantissa = mantissa &* 10 &+ UInt64(b &- 0x30)
                    nSignificantDigits &+= 1
                } else {
                    tooManyDigits = true
                }
                consumed += 1
            }

            let pointMark = input.checkpoint
            if let byte = input.next(), byte.bitPattern == 0x2E {
                consumed += 1
                while true {
                    let mark = input.checkpoint
                    guard let byte = input.next() else { break }
                    let b = byte.bitPattern
                    guard b >= 0x30, b <= 0x39 else {
                        input.seek(to: mark)
                        break
                    }
                    sawAnyDigit = true
                    if nSignificantDigits < 19 {
                        mantissa = mantissa &* 10 &+ UInt64(b &- 0x30)
                        nSignificantDigits &+= 1
                    } else {
                        tooManyDigits = true
                    }
                    nDigitsAfterPoint &+= 1
                    consumed += 1
                }
            } else {
                input.seek(to: pointMark)
            }

            guard sawAnyDigit else {
                input.seek(to: start)
                throw .missingDigits
            }

            var explicitExp = 0
            let beforeExp = input.checkpoint
            let consumedBeforeExp = consumed
            if let marker = input.next(),
                marker.bitPattern == 0x65 || marker.bitPattern == 0x45
            {
                consumed += 1

                var expNegative = false
                let expSignMark = input.checkpoint
                if let s = input.next() {
                    let code = s.bitPattern
                    if code == 0x2D {
                        expNegative = true
                        consumed += 1
                    } else if code == 0x2B {
                        consumed += 1
                    } else {
                        input.seek(to: expSignMark)
                    }
                }
                var expValue = 0
                var sawExpDigit = false
                while true {
                    let mark = input.checkpoint
                    guard let byte = input.next() else { break }
                    let b = byte.bitPattern
                    guard b >= 0x30, b <= 0x39 else {
                        input.seek(to: mark)
                        break
                    }
                    sawExpDigit = true

                    if expValue < 100_000 {
                        expValue = expValue &* 10 &+ Int(b &- 0x30)
                    }
                    consumed += 1
                }

                if !sawExpDigit {
                    input.seek(to: beforeExp)
                    consumed = consumedBeforeExp
                } else {
                    explicitExp = expNegative ? 0 &- expValue : expValue
                }
            } else {
                input.seek(to: beforeExp)
            }

            let q = explicitExp &- nDigitsAfterPoint
            func text() -> [Byte] {
                input.seek(to: start)
                var raw: [Byte] = []
                raw.reserveCapacity(consumed)
                while raw.count < consumed, let byte = input.next() {
                    raw.append(byte)
                }
                return raw
            }

            let value: Swift.Double
            if !tooManyDigits {
                value =
                    ASCII.Decimal.Float.clingerFastPath(negative: negative, mantissa: mantissa, q: q)
                    ?? ASCII.Decimal.Float.eiselLemire(negative: negative, mantissa: mantissa, q: q)
            } else {
                value = ASCII.Decimal.Float.Exact.value(of: text())
            }
            return ASCII.Decimal.Float.narrowed(value, text: text)
        }

        @inlinable
        static func take(_ word: [UInt8], from input: inout Input) -> Bool {
            let mark = input.checkpoint
            for expected in word {
                guard let byte = input.next(), byte.bitPattern | 0x20 == expected else {
                    input.seek(to: mark)
                    return false
                }
            }
            return true
        }
    }

    extension ASCII.Decimal.Float {

        @inlinable
        public static func parse<T: ASCII.Decimal.Float.Value>(
            _ span: borrowing Swift.Span<Byte>,
            as type: T.Type = Swift.Double.self,
            nonfinite: ASCII.Decimal.Float.Nonfinite = .rejected
        ) throws(Self.Error) -> T {
            guard !span.isEmpty else { throw .empty }

            var i = 0
            let end = span.count
            var negative = false

            let first = span[i].bitPattern
            if first == 0x2D {
                negative = true
                i += 1
            } else if first == 0x2B {
                i += 1
            }

            if nonfinite == .accepted {
                for (word, value) in [
                    ([0x69, 0x6E, 0x66, 0x69, 0x6E, 0x69, 0x74, 0x79] as [UInt8], T.infinity),
                    ([0x69, 0x6E, 0x66], T.infinity),
                    ([0x6E, 0x61, 0x6E], T.nan),
                ] {
                    var next = i
                    var matches = true
                    for expected in word where matches {
                        if next < end, span[next].bitPattern | 0x20 == expected {
                            next += 1
                        } else {
                            matches = false
                        }
                    }
                    if matches {
                        guard next == end else { throw .malformed }
                        return negative ? -value : value
                    }
                }
            }

            var mantissa: UInt64 = 0
            var nSignificantDigits = 0
            var nDigitsAfterPoint = 0
            var tooManyDigits = false
            var sawAnyDigit = false

            while i < end {
                let b = span[i].bitPattern
                guard b >= 0x30, b <= 0x39 else { break }
                sawAnyDigit = true
                if nSignificantDigits < 19 {
                    mantissa = mantissa &* 10 &+ UInt64(b &- 0x30)
                    nSignificantDigits &+= 1
                } else {
                    tooManyDigits = true
                }
                i += 1
            }

            if i < end, span[i].bitPattern == 0x2E {
                i += 1
                while i < end {
                    let b = span[i].bitPattern
                    guard b >= 0x30, b <= 0x39 else { break }
                    sawAnyDigit = true
                    if nSignificantDigits < 19 {
                        mantissa = mantissa &* 10 &+ UInt64(b &- 0x30)
                        nSignificantDigits &+= 1
                    } else {
                        tooManyDigits = true
                    }
                    nDigitsAfterPoint &+= 1
                    i += 1
                }
            }

            guard sawAnyDigit else { throw .missingDigits }

            var explicitExp = 0
            let beforeExp = i
            if i < end {
                let b = span[i].bitPattern
                if b == 0x65 || b == 0x45 {
                    i += 1
                    var expNegative = false
                    if i < end {
                        let s = span[i].bitPattern
                        if s == 0x2D {
                            expNegative = true
                            i += 1
                        } else if s == 0x2B {
                            i += 1
                        }
                    }
                    var expValue = 0
                    var sawExpDigit = false
                    while i < end {
                        let b = span[i].bitPattern
                        guard b >= 0x30, b <= 0x39 else { break }
                        sawExpDigit = true
                        if expValue < 100_000 {
                            expValue = expValue &* 10 &+ Int(b &- 0x30)
                        }
                        i += 1
                    }
                    if !sawExpDigit {
                        i = beforeExp
                    } else {
                        explicitExp = expNegative ? 0 &- expValue : expValue
                    }
                }
            }

            guard i == end else { throw .malformed }

            let q = explicitExp &- nDigitsAfterPoint
            func text() -> [Byte] {
                var raw: [Byte] = []
                raw.reserveCapacity(end)
                for j in (0..<end) { raw.append(span[j]) }
                return raw
            }

            let value: Swift.Double
            if !tooManyDigits {
                value =
                    clingerFastPath(negative: negative, mantissa: mantissa, q: q)
                    ?? eiselLemire(negative: negative, mantissa: mantissa, q: q)
            } else {
                value = Exact.value(of: text())
            }
            return narrowed(value, text: text)
        }
    }

    extension ASCII.Decimal.Float {

        @usableFromInline
        internal static let maxMantissaFastPath: UInt64 = 9_007_199_254_740_991

        @usableFromInline
        internal static let exactPowersOfTen: [Double] = [
            1e0, 1e1, 1e2, 1e3, 1e4, 1e5, 1e6, 1e7,
            1e8, 1e9, 1e10, 1e11, 1e12, 1e13, 1e14, 1e15,
            1e16, 1e17, 1e18, 1e19, 1e20, 1e21, 1e22,
        ]

        @inlinable
        static func clingerFastPath(
            negative: Bool,
            mantissa: UInt64,
            q: Int
        ) -> Double? {
            guard mantissa <= maxMantissaFastPath else { return nil }
            let power = q < 0 ? 0 &- q : q
            guard power >= 0, power < exactPowersOfTen.count else { return nil }
            let m = Double(mantissa)
            let value: Double
            if q >= 0 {
                value = m * exactPowersOfTen[power]
            } else {
                value = m / exactPowersOfTen[power]
            }
            return negative ? -value : value
        }
    }

    extension ASCII.Decimal.Float {
        @usableFromInline
        internal static let mantissaExplicitBits: Int = 52
        @usableFromInline
        internal static let minimumExponent: Int = -1023
        @usableFromInline
        internal static let infinitePower: Int = 0x7FF
        @usableFromInline
        internal static let minExponentRoundToEven: Int = -4
        @usableFromInline
        internal static let maxExponentRoundToEven: Int = 23

        @inlinable
        static func eiselLemire(
            negative: Bool,
            mantissa: UInt64,
            q: Int
        ) -> Double {
            var w = mantissa

            let tableIndex = q &- smallestPowerOfTen
            if w == 0 || tableIndex < 0 {
                return negative ? -0.0 : 0.0
            }

            guard tableIndex < powerOfFive128.count else {
                return negative ? -.infinity : .infinity
            }
            let lz = w.leadingZeroBitCount
            w <<= lz

            let factor = powerOfFive128[tableIndex]

            var (high, low) = w.multipliedFullWidth(by: factor.high)

            let precisionMask: UInt64 = ~UInt64(0) >> (mantissaExplicitBits &+ 3)
            if (high & precisionMask) == precisionMask {
                let (h2, _) = w.multipliedFullWidth(by: factor.low)
                let newLow = low &+ h2
                if h2 > newLow {
                    high &+= 1
                }
                low = newLow
            }

            let upperBit = Int(high >> 63)
            let shift = upperBit &+ 64 &- mantissaExplicitBits &- 3
            var resultMantissa = high >> shift

            let powerOfQ = (((152170 &+ 65536) &* q) >> 16) &+ 63
            var power2 = powerOfQ &+ upperBit &- lz &- minimumExponent

            if power2 <= 0 {
                if power2 <= -63 {

                    return negative ? -0.0 : 0.0
                }
                resultMantissa >>= (1 &- power2)
                resultMantissa &+= resultMantissa & 1
                resultMantissa >>= 1

                let normalized = resultMantissa >= (UInt64(1) << mantissaExplicitBits)
                power2 = normalized ? 1 : 0
                return makeDouble(negative: negative, mantissa: resultMantissa, power2: power2)
            }

            if low <= 1,
                q >= minExponentRoundToEven, q <= maxExponentRoundToEven,
                (resultMantissa & 3) == 1
            {
                if (resultMantissa << shift) == high {
                    resultMantissa &= ~UInt64(1)
                }
            }

            resultMantissa &+= resultMantissa & 1
            resultMantissa >>= 1

            if resultMantissa >= (UInt64(2) << mantissaExplicitBits) {
                resultMantissa = UInt64(1) << mantissaExplicitBits
                power2 &+= 1
            }

            resultMantissa &= ~(UInt64(1) << mantissaExplicitBits)

            if power2 >= infinitePower {
                return negative ? -.infinity : .infinity
            }

            return makeDouble(negative: negative, mantissa: resultMantissa, power2: power2)
        }

        @inlinable
        static func makeDouble(
            negative: Bool,
            mantissa: UInt64,
            power2: Int
        ) -> Double {
            let signBit: UInt64 = negative ? (1 &<< 63) : 0
            let expBits: UInt64 = (UInt64(bitPattern: Int64(power2)) & 0x7FF) &<< 52
            let mantBits: UInt64 = mantissa & 0x000F_FFFF_FFFF_FFFF
            return Double(bitPattern: signBit | expBits | mantBits)
        }
    }

    extension ASCII.Decimal.Float.Parser: Swift.Sendable where Input: Swift.Sendable, T: Swift.Sendable {}
    extension ASCII.Decimal.Float.Parser: Swift.Equatable where Input: Swift.Equatable, T: Swift.Equatable {}
    extension ASCII.Decimal.Float.Parser: Swift.Hashable where Input: Swift.Hashable, T: Swift.Hashable {}
#endif
