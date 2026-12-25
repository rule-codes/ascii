#if Serializer
    extension Swift.String {

        public init<Value: ASCII.Serializable>(ascii value: Value) {
            self.init(decoding: value.codes.map({ $0.underlying }), as: Swift.UTF8.self)
        }
    }
#endif
