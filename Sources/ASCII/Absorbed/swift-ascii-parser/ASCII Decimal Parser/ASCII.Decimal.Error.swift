#if Parser
    extension ASCII.Decimal {

        public enum Error: Swift.Error, Equatable {

            case invalidCount(Int)

            case noDigits

            case overflow

            case insufficientDigits

            case invalidSign
        }
    }

    extension ASCII.Decimal.Error: Swift.Hashable {}
#endif
