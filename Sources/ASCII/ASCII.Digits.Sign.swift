extension ASCII.Digits {

    public enum Sign: Equatable {

        case none

        case optional
    }
}

extension ASCII.Digits.Sign: Swift.Sendable {}
