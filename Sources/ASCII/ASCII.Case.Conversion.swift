extension ASCII.Case {

    public enum Conversion {}
}

extension ASCII.Case.Conversion {

    public static let offset: UInt8 = 0x20
}

extension ASCII.Case.Conversion {

    @_transparent
    public static func convert(_ code: ASCII.Code, to case: ASCII.Case) -> ASCII.Code {
        let byte = code.underlying
        switch `case` {
        case .upper:

            let isLower = (byte &- 0x61) < 26
            return ASCII.Code(truncating: isLower ? byte &- 0x20 : byte)

        case .lower:

            let isUpper = (byte &- 0x41) < 26
            return ASCII.Code(truncating: isUpper ? byte &+ 0x20 : byte)
        }
    }
}

extension ASCII {

    @inlinable
    public static func convert<C: Swift.Collection>(
        _ codes: C,
        to case: ASCII.Case
    ) -> [ASCII.Code] where C.Element == Self.Code {
        var result = [Self.Code]()
        result.reserveCapacity(codes.count)

        switch `case` {
        case .upper:
            for code in codes {
                result.append(Self.Case.Conversion.convert(code, to: .upper))
            }

        case .lower:
            for code in codes {
                result.append(Self.Case.Conversion.convert(code, to: .lower))
            }
        }

        return result
    }

    @inlinable
    public static func convert<S: StringProtocol>(_ string: S, to case: ASCII.Case) -> S {
        let bytes = string.utf8
        let first: UInt8 =
            switch `case` {
            case .upper: 0x61
            case .lower: 0x41
            }
        guard bytes.contains(where: { ($0 &- first) < 26 }) else { return string }
        let result = Swift.String(unsafeUninitializedCapacity: bytes.count) { buffer in
            var count = 0
            for byte in bytes where count < buffer.count {
                unsafe buffer[count] = (byte &- first) < 26 ? byte ^ 0x20 : byte
                count += 1
            }
            return count
        }
        var converted = string
        if let text = S(result) { converted = text }
        return converted
    }
}
