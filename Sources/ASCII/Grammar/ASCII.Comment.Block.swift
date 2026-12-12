#if Parser

    extension ASCII.Comment {
        public struct Block: Sendable {

            @usableFromInline
            let open: StaticString

            @usableFromInline
            let close: StaticString

            public let nestable: Bool

            @inlinable
            public init(
                open: StaticString = "/*",
                close: StaticString = "*/",
                nestable: Bool = false
            ) {
                self.open = open
                self.close = close
                self.nestable = nestable
            }
        }
    }
#endif
