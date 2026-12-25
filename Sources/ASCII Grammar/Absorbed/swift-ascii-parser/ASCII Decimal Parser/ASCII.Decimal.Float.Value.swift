#if Parser
    extension ASCII.Decimal.Float {

        public protocol Value: BinaryFloatingPoint, LosslessStringConvertible {}
    }
#endif
