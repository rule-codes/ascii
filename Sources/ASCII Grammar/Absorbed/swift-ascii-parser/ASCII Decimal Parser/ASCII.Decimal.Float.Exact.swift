#if Parser
    internal import Byte

    extension ASCII.Decimal.Float {

        @usableFromInline
        internal struct Exact {
            private var digits = Natural()
            private var leading: UInt64 = 0
            private var count = 0
            private var exponent = 0
            private let negative: Bool

            private init(_ text: [Byte]) {
                negative = text.first?.bitPattern == 0x2D
                var index = 0
                var dropped = false
                var pointSeen = false
                while index < text.count {
                    let byte = text[index].bitPattern
                    if byte == 0x65 || byte == 0x45 { break }
                    index += 1
                    if byte == 0x2E {
                        pointSeen = true
                        continue
                    }
                    guard byte >= 0x30, byte <= 0x39 else { continue }
                    let digit = byte &- 0x30
                    if count == 0, digit == 0 {
                        if pointSeen { exponent -= 1 }
                        continue
                    }
                    if count < 800 {
                        digits.scale(by: 10, adding: UInt32(digit))
                        if count < 19 { leading = leading &* 10 &+ UInt64(digit) }
                        count += 1
                        if pointSeen { exponent -= 1 }
                    } else {
                        dropped = dropped || digit != 0
                        if !pointSeen { exponent += 1 }
                    }
                }
                if dropped {
                    digits.scale(by: 10, adding: 1)
                    count += 1
                    exponent -= 1
                }
                var written = 0
                var sign = 1
                while index < text.count {
                    let byte = text[index].bitPattern
                    index += 1
                    if byte == 0x2D { sign = -1 }
                    guard byte >= 0x30, byte <= 0x39, written < 100_000 else { continue }
                    written = written * 10 + Int(byte &- 0x30)
                }
                exponent += sign * written
            }
        }
    }

    extension ASCII.Decimal.Float.Exact {

        @usableFromInline
        internal static func value(of text: [Byte]) -> Double {
            let exact = Self(text)
            let magnitude = exact.rounded(from: exact.estimate)
            return exact.negative ? -magnitude : magnitude
        }

        @usableFromInline
        internal static func leaving(midpoint: Double, toward text: [Byte]) -> Double {
            let magnitude = midpoint.magnitude
            let (significand, exponent) = parts(of: magnitude)
            let order = Self(text).order(against: significand, exponent)
            let value = order > 0 ? magnitude.nextUp : order < 0 ? magnitude.nextDown : magnitude
            return midpoint.sign == .minus ? -value : value
        }

        private var estimate: Double {
            ASCII.Decimal.Float.eiselLemire(
                negative: false,
                mantissa: leading,
                q: exponent + Swift.max(count - 19, 0)
            )
        }

        private func rounded(from estimate: Double) -> Double {
            var value = estimate
            while value.isFinite {
                let (significand, exponent) = Self.parts(of: value)
                let order = order(against: 2 * significand + 1, exponent - 1)
                if order < 0 || (order == 0 && significand & 1 == 0) { break }
                value = value.nextUp
                if order == 0 { break }
            }
            return value
        }

        private static func parts(of value: Double) -> (significand: UInt64, exponent: Int) {
            let field = Int(value.exponentBitPattern)
            let fraction = value.significandBitPattern
            return field == 0 ? (fraction, -1074) : (fraction | (1 << 52), field - 1075)
        }

        private func order(against significand: UInt64, _ power: Int) -> Int {
            if count == 0 { return significand == 0 ? 0 : -1 }
            if count + exponent > 310 { return 1 }
            if count + exponent < -330 { return significand == 0 ? 1 : -1 }
            var left = digits
            var right = Natural(significand)
            if exponent >= 0 {
                left.scale(byPowerOfTen: exponent)
            } else {
                right.scale(byPowerOfTen: -exponent)
            }
            if power >= 0 {
                right.scale(byPowerOfTwo: power)
            } else {
                left.scale(byPowerOfTwo: -power)
            }
            return left.order(against: right)
        }
    }
#endif
