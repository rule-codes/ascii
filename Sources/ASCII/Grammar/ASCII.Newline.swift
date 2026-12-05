#if Parser
    public import Parser

    extension ASCII {

        public enum Newline: Sendable {}
    }

    extension ASCII.Newline.LF: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = Void
        public typealias Failure = Parser.Match.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) {
            guard input.first == .ascii.lf else {
                throw .predicateFailed(description: "LF (\\n)")
            }
            input.removeFirst()
        }
    }

    extension ASCII.Newline.CR: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = Void
        public typealias Failure = Parser.Match.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) {
            guard input.first == .ascii.cr else {
                throw .predicateFailed(description: "CR (\\r)")
            }
            input.removeFirst()
        }
    }

    extension ASCII.Newline.CRLF: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = Void
        public typealias Failure = Parser.Match.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) {
            guard input.first == .ascii.cr else {
                throw .predicateFailed(description: "CRLF (\\r\\n)")
            }

            var copy = input
            copy.removeFirst()

            guard copy.first == .ascii.lf else {
                throw .predicateFailed(description: "CRLF (\\r\\n)")
            }

            input = copy
            input.removeFirst()
        }
    }

    extension ASCII.Newline.`Any`: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = Void
        public typealias Failure = Parser.Match.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) {
            guard let first = input.first else {
                throw .predicateFailed(description: "newline")
            }

            if first == .ascii.cr {

                input.removeFirst()
                if input.first == .ascii.lf {
                    input.removeFirst()
                }

            } else if first == .ascii.lf {
                input.removeFirst()
            } else {
                throw .predicateFailed(description: "newline")
            }
        }
    }

    extension ASCII.Newline.Line: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = Int
        public typealias Failure = Never

        @inlinable
        public func parse(_ input: inout Input) -> Output {
            var count = 0

            while let byte = input.first, byte != .ascii.lf, byte != .ascii.cr {
                input.removeFirst()
                count += 1
            }

            return count
        }
    }
#endif
