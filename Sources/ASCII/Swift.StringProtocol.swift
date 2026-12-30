public import Byte

extension Swift.StringProtocol {
    public static func normalized<S: StringProtocol>(
        _ string: S,
        to lineEnding: ASCII::ASCII.Line.Ending
    ) -> S {
        let bytes = string.utf8.lazy.map(Byte.init(bitPattern:))
        let cr = ASCII::ASCII.Code.cr.byte
        let lf = ASCII::ASCII.Code.lf.byte
        guard bytes.contains(where: { $0 == cr || $0 == lf }) else {
            return S(decoding: string.utf8, as: UTF8.self)
        }
        return ASCII::ASCII.normalized(bytes, to: lineEnding).withUnsafeBytes {
            unsafe S(decoding: $0, as: UTF8.self)
        }
    }

    public func normalized(to lineEnding: ASCII::ASCII.Line.Ending) -> Self {
        Self.normalized(self, to: lineEnding)
    }

    public init(ascii lineEnding: ASCII::ASCII.Line.Ending) {
        let text: Swift.String =
            switch lineEnding {
            case .lf: "\n"
            case .cr: "\r"
            case .crlf: "\r\n"
            }
        self.init(decoding: text.utf8, as: UTF8.self)
    }

    public init?(ascii bytes: [Byte]) {
        guard bytes.allSatisfy({ $0.bitPattern < 0x80 }) else { return nil }
        self = bytes.withUnsafeBytes { unsafe Self(decoding: $0, as: UTF8.self) }
    }

    @inlinable
    public init<Codes: Swift.Sequence>(ascii codes: Codes)
    where Codes.Element == ASCII::ASCII.Code {
        var text = ""
        text.reserveCapacity(codes.underestimatedCount)
        for code in codes {
            text.unicodeScalars.append(Unicode.Scalar(code.underlying))
        }
        self.init(decoding: text.utf8, as: UTF8.self)
    }

    public init?(ascii byte: Byte) {
        guard byte.bitPattern < 0x80 else { return nil }
        self.init(decoding: CollectionOfOne(byte.bitPattern), as: UTF8.self)
    }
}
