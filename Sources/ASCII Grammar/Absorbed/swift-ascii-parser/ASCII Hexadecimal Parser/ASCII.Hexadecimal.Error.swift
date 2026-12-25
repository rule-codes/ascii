#if Parser
    extension ASCII.Hexadecimal {

        public enum Error: Swift.Error, Equatable {

            case invalidCount(Int)

            case noDigits

            case overflow

            case insufficientDigits

            case invalidSign
        }
    }

    extension ASCII.Hexadecimal.Error: Swift.Hashable {}
#endif
