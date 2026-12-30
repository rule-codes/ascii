#if Parser
    extension ASCII.Decimal.Float.Exact {

        internal struct Natural {
            private var limbs: [UInt32] = []

            internal init() {}

            internal init(_ value: UInt64) {
                limbs = [UInt32(truncatingIfNeeded: value), UInt32(truncatingIfNeeded: value >> 32)]
                while limbs.last == 0 { limbs.removeLast() }
            }
        }
    }

    extension ASCII.Decimal.Float.Exact.Natural {

        internal mutating func scale(by factor: UInt32, adding addend: UInt32 = 0) {
            var carry = UInt64(addend)
            for index in limbs.indices {
                let product = UInt64(limbs[index]) * UInt64(factor) + carry
                limbs[index] = UInt32(truncatingIfNeeded: product)
                carry = product >> 32
            }
            if carry != 0 { limbs.append(UInt32(truncatingIfNeeded: carry)) }
        }

        internal mutating func scale(byPowerOfTen power: Int) {
            for _ in 0..<(power / 9) { scale(by: 1_000_000_000) }
            for _ in 0..<(power % 9) { scale(by: 10) }
        }

        internal mutating func scale(byPowerOfTwo power: Int) {
            for _ in 0..<(power / 31) { scale(by: 1 << 31) }
            scale(by: 1 << UInt32(power % 31))
        }

        internal func order(against other: Self) -> Int {
            if limbs.count != other.limbs.count { return limbs.count < other.limbs.count ? -1 : 1 }
            for index in limbs.indices.reversed() where limbs[index] != other.limbs[index] {
                return limbs[index] < other.limbs[index] ? -1 : 1
            }
            return 0
        }
    }
#endif
