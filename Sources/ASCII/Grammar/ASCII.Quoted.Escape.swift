#if Parser

    extension ASCII.Quoted {
        public enum Escape: Sendable {

            case backslash

            case doubling

            case none
        }
    }

    extension ASCII.Quoted {
        @available(*, deprecated, renamed: "ASCII.Quoted.Escape")
        public typealias EscapeStyle = ASCII.Quoted.Escape
    }
#endif
