public import Byte

extension Swift.StringProtocol {
    public static func normalized<S: StringProtocol>(
        _ string: S,
        to lineEnding: ASCII_Code::ASCII.Line.Ending
    ) -> S {
        .init(
            decoding: ASCII_Code::ASCII.normalized(string.utf8, to: lineEnding),
            as: UTF8.self
        )
    }

    public func normalized(to lineEnding: ASCII_Code::ASCII.Line.Ending) -> Self {
        Self.normalized(self, to: lineEnding)
    }

    public init(ascii lineEnding: ASCII_Code::ASCII.Line.Ending) {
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
        let text = Swift.String(unsafeUninitializedCapacity: bytes.count) { buffer in
            for (offset, byte) in bytes.enumerated() {
                unsafe buffer[offset] = byte.bitPattern
            }
            return bytes.count
        }
        self.init(decoding: text.utf8, as: UTF8.self)
    }

    @inlinable
    public init<Codes: Swift.Sequence>(ascii codes: Codes)
    where Codes.Element == ASCII_Code::ASCII.Code {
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
