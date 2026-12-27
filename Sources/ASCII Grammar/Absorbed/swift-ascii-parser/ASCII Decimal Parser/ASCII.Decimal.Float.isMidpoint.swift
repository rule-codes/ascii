#if Parser
    extension ASCII.Decimal.Float {

        @inlinable
        static func isMidpoint<T: Value>(_ value: Swift.Double, in type: T.Type) -> Bool {
            guard T.significandBitCount < Swift.Double.significandBitCount else { return false }
            let magnitude = value.magnitude
            guard magnitude.isFinite, magnitude != 0 else { return false }
            let exponent = Swift.max(Int(magnitude.exponent), Int(truncatingIfNeeded: T.leastNormalMagnitude.exponent))
            guard exponent <= Int(truncatingIfNeeded: T.greatestFiniteMagnitude.exponent) else { return false }
            let unit = Swift.Double(
                sign: .plus,
                exponent: exponent &- T.significandBitCount,
                significand: 1
            )
            let units = magnitude / unit
            return units - units.rounded(.down) == 0.5
        }

        @inlinable
        static func narrowed<T: Value>(_ value: Swift.Double, text: () -> Swift.String) -> T {
            if isMidpoint(value, in: T.self), let exact = T(text()) {
                return exact
            }
            return T(value)
        }
    }
#endif
