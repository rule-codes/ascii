#if Parser

    extension ASCII.Quoted {
        public enum Escape: Sendable {

            case backslash

            case doubling

            case none
        }
    }

    extension ASCII.Quoted {
        // swift-linter:disable:next compound type name
        // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
        @available(*, deprecated, renamed: "ASCII.Quoted.Escape")
        public typealias EscapeStyle = ASCII.Quoted.Escape
    }
#endif
