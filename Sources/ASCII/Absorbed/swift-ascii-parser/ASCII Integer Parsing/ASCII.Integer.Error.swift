#if Parser
    extension ASCII.Integer {
        package enum Error: Swift.Error {
            case noDigits, overflow, insufficientDigits, invalidSign
            case invalidCount(Int)
        }
    }
#endif
