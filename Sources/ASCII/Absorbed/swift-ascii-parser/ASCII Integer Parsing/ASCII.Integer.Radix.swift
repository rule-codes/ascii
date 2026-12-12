#if Parser
    extension ASCII.Integer {
        @usableFromInline
        package enum Radix: Int {
            case binary = 2
            case octal = 8
            case decimal = 10
            case hexadecimal = 16
        }
    }
#endif
