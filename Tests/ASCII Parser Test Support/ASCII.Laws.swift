public import ASCII_Grammar

extension ASCII {
    public enum Laws {}
}

#if Parser
    extension ASCII.Laws {
        public static func slices<V: ASCII.Parseable & Equatable>(_: V.Type, _ bytes: [Byte]) -> Bool {
            let whole: V?
            do throws(V.Failure) {
                whole = try V(ascii: bytes)
            } catch {
                whole = nil
            }
            let part: V?
            do throws(V.Failure) {
                part = try V(ascii: (bytes + bytes).dropFirst(bytes.count))
            } catch {
                part = nil
            }
            return whole == part
        }

        public static func rereads<V: ASCII.Decimal.Float.Value>(_ value: V) -> Bool {
            guard let read = V(value.description) else { return false }
            return value.isNaN ? read.isNaN : read == value && read.sign == value.sign
        }
    }
#endif

#if Serializer
    extension ASCII.Laws {
        public static func appends<V: ASCII.Serializable>(_ value: V) -> Bool {
            var codes: [ASCII.Code] = []
            V.serialize(value, into: &codes)
            var after = codes
            V.serialize(value, into: &after)
            return after == codes + codes
        }
    }
#endif
