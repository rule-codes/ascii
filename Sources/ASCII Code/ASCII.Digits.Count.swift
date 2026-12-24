extension ASCII.Digits {

    public enum Count: Equatable {

        case greedy

        case exactly(Int)

        case atMost(Int)
    }
}

extension ASCII.Digits.Count: Swift.Sendable {}
extension ASCII.Digits.Count: Swift.Hashable {}
