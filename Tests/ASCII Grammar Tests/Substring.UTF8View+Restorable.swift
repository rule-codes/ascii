#if Parser
    public import Checkpoint
    import ASCII
    import Parser

    extension Substring.UTF8View: @retroactive Checkpoint.`Protocol` {

        public struct Mark: Equatable {
            let view: Substring.UTF8View

            public static func == (lhs: Self, rhs: Self) -> Bool { lhs.view.startIndex == rhs.view.startIndex }
        }

        public var checkpoint: Mark { Mark(view: self) }

        public mutating func seek(to checkpoint: Mark) { self = checkpoint.view }
    }
#endif
