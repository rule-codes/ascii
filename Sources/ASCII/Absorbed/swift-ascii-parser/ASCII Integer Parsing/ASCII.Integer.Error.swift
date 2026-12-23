#if Parser
    extension ASCII.Integer {
        public enum Error: Swift.Error, Equatable {
            case noDigits, overflow, insufficientDigits, invalidSign
            case invalidCount(Int)
        }
    }

    extension ASCII.Integer.Error: Swift.Hashable {}
#endif
