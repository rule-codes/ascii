extension ASCII {
    public enum Case {

        case upper

        case lower
    }
}

extension Swift.Character {
    @available(*, deprecated, renamed: "ASCII.Case")
    public typealias Case = ASCII::ASCII.Case
}
