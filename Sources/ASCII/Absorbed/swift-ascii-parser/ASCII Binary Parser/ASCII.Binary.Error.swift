#if Parser
    extension ASCII.Binary {

        public enum Error: Swift.Error, Equatable {

            case invalidCount(Int)

            case noDigits

            case overflow

            case insufficientDigits

            case invalidSign
        }
    }

    extension ASCII.Binary.Error: Swift.Hashable {}
#endif
