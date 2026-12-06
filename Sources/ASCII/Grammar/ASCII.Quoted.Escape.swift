#if Parser

    extension ASCII.Quoted {
        public enum Escape: Sendable {

            case backslash

            case doubling

            case none
        }
    }

#endif
