#if Parser
    public import Parser

    extension ASCII {

        public enum Comment: Sendable {}
    }

    extension ASCII.Comment.Line: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = String
        public typealias Failure = Parser.Match.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) -> Output {

            guard ASCII.Comment.consume(prefix, from: &input) else {
                throw .predicateFailed(description: "line comment prefix")
            }

            var content: [UInt8] = []
            while let byte = input.first, byte != .ascii.lf, byte != .ascii.cr {
                content.append(byte)
                input.removeFirst()
            }

            return String(decoding: content, as: UTF8.self)
        }
    }

    extension ASCII.Comment.Block: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = String
        public typealias Failure = ASCII.Comment.Block.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) -> Output {

            guard ASCII.Comment.consume(open, from: &input) else {
                throw .missingOpen
            }

            var content: [UInt8] = []
            var depth = 1

            while !input.isEmpty {

                if ASCII.Comment.consume(close, from: &input) {
                    depth -= 1
                    if depth == 0 {
                        return String(decoding: content, as: UTF8.self)
                    }
                    ASCII.Comment.append(close, to: &content)
                } else if nestable && ASCII.Comment.consume(open, from: &input) {
                    depth += 1
                    ASCII.Comment.append(open, to: &content)
                } else {
                    guard let byte = input.first else {
                        preconditionFailure("input is non-empty inside the scanning loop")
                    }
                    content.append(byte)
                    input.removeFirst()
                }
            }

            throw .unterminatedComment
        }
    }

    extension ASCII.Comment {

        @inlinable
        package static func consume(_ text: StaticString, from input: inout Substring.UTF8View) -> Bool {
            text.withUTF8Buffer { bytes in
                var check = input
                for unsafe expected in unsafe bytes {
                    guard check.first == expected else { return false }
                    check.removeFirst()
                }
                input = check
                return true
            }
        }

        @inlinable
        package static func append(_ text: StaticString, to content: inout [UInt8]) {
            text.withUTF8Buffer { bytes in
                unsafe content.append(contentsOf: bytes)
            }
        }
    }
#endif
