#if Parser

    extension ASCII.Quoted {
        public enum EscapeStyle: Sendable {

            case backslash

            case doubling

            case none
        }
    }
#endif
