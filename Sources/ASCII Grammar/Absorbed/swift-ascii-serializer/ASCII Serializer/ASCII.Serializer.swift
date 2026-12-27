#if Serializer
    extension ASCII {

        public enum Serializer {}
    }

    extension ASCII.Serializer {

        @inlinable
        @inline(__always)
        package static func append<T: FixedWidthInteger>(
            _ value: T,
            bits: Int,
            to buffer: inout [ASCII.Code]
        ) {
            if value < 0 {
                buffer.append(.hyphen)
            }
            let magnitude = value.magnitude
            let mask = UInt8(truncatingIfNeeded: (1 as Int) << bits &- 1)
            let width = Swift.max(T.bitWidth &- magnitude.leadingZeroBitCount, 1)
            var position = (width &+ bits &- 1) / bits &* bits
            while position > 0 {
                position &-= bits
                let digit = UInt8(truncatingIfNeeded: magnitude >> position) & mask
                buffer.append(ASCII.Hexadecimal.digit(digit, case: .lower))
            }
        }
    }
#endif
