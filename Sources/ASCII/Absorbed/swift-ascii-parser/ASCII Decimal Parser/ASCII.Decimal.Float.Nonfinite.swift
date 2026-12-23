#if Parser
    extension ASCII.Decimal.Float {

        public enum Nonfinite: Sendable, Equatable, Hashable {

            case rejected

            case accepted
        }
    }
#endif
