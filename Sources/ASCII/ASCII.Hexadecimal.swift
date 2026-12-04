extension ASCII {

    public enum Hexadecimal {}
}

extension ASCII.Hexadecimal {

    @inlinable
    public static func code(_ value: UInt8, `case`: ASCII.Case = .upper) -> ASCII.Code? {
        switch value {
        case 0...9:
            return ASCII.Code(ASCII.Character.Graphic.`0` + value)

        case 10...15:
            switch `case` {
            case .upper:
                return ASCII.Code(ASCII.Character.Graphic.A + value - 10)

            case .lower:
                return ASCII.Code(ASCII.Character.Graphic.a + value - 10)
            }

        default:
            return nil
        }
    }
}

extension ASCII.Hexadecimal {

    @inlinable
    public static func value(_ code: ASCII.Code) -> UInt8? {
        let byte = code.underlying
        switch byte {
        case ASCII.Character.Graphic.`0`...ASCII.Character.Graphic.`9`:
            return byte - ASCII.Character.Graphic.`0`

        case ASCII.Character.Graphic.A...ASCII.Character.Graphic.F:
            return byte - ASCII.Character.Graphic.A + 10

        case ASCII.Character.Graphic.a...ASCII.Character.Graphic.f:
            return byte - ASCII.Character.Graphic.a + 10

        default:
            return nil
        }
    }
}
