#if Parser
    extension ASCII.Octal {

        public enum Error: Swift.Error, Equatable {

            case invalidCount(Int)

            case noDigits

            case overflow

            case insufficientDigits

            case invalidSign
        }
    }

    extension ASCII.Octal.Error: Swift.Hashable {}
#endif
