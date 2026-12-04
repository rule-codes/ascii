extension ASCII {
    public enum Case {

        case upper

        case lower
    }
}

extension Swift.Character {
    // swift-linter:disable:next namespace adoption typealias
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "ASCII.Case")
    public typealias Case = ASCII::ASCII.Case
}
