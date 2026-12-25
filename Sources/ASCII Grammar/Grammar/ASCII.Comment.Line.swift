#if Parser

    extension ASCII.Comment {
        public struct Line: Sendable {

            @usableFromInline
            let prefix: StaticString

            @inlinable
            public init(prefix: StaticString = "//") {
                self.prefix = prefix
            }
        }
    }
#endif
