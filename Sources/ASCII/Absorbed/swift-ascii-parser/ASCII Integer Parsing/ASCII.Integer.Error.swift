#if Parser
    extension ASCII.Integer {
        @usableFromInline
        package enum Error: Swift.Error {
            case noDigits, overflow, insufficientDigits, invalidSign
            case invalidCount(Int)
        }
    }
#endif
