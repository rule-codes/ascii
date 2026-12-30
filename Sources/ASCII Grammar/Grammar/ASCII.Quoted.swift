#if Parser
    public import Parser

    extension ASCII {

        public enum Quoted: Sendable {}
    }

    extension ASCII.Quoted.Double: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = String
        public typealias Failure = ASCII.Quoted.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) -> Output {

            guard let open = input.first, open == .ascii.quotationMark else {
                throw .missingOpenQuote
            }
            input.removeFirst()

            var result: [UInt8] = []

            while let byte = input.first {
                if byte == .ascii.quotationMark {

                    input.removeFirst()
                    return String(decoding: result, as: UTF8.self)
                } else if byte == .ascii.backslash {

                    input.removeFirst()
                    guard let escaped = input.first else {
                        throw .unterminatedString
                    }
                    input.removeFirst()

                    switch escaped {
                    case .ascii.backslash: result.append(.ascii.backslash)
                    case .ascii.quotationMark: result.append(.ascii.quotationMark)
                    case .ascii.n: result.append(.ascii.lf)
                    case .ascii.r: result.append(.ascii.cr)
                    case .ascii.t: result.append(.ascii.tab)
                    case .ascii.0: result.append(.ascii.nul)
                    case .ascii.b: result.append(.ascii.bs)
                    case .ascii.f: result.append(.ascii.ff)

                    default:
                        throw .invalidEscape(sequence: "\\" + String(UnicodeScalar(escaped)))
                    }
                } else if byte == .ascii.lf || byte == .ascii.cr {

                    guard multiline else {
                        throw .unexpectedNewline
                    }
                    result.append(byte)
                    input.removeFirst()
                } else {
                    result.append(byte)
                    input.removeFirst()
                }
            }

            throw .unterminatedString
        }
    }

    extension ASCII.Quoted.Single: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = String
        public typealias Failure = ASCII.Quoted.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) -> Output {

            guard let open = input.first, open == .ascii.apostrophe else {
                throw .missingOpenQuote
            }
            input.removeFirst()

            var result: [UInt8] = []

            while let byte = input.first {
                if byte == .ascii.apostrophe {

                    input.removeFirst()
                    return String(decoding: result, as: UTF8.self)
                } else if byte == .ascii.lf || byte == .ascii.cr {

                    guard multiline else {
                        throw .unexpectedNewline
                    }
                    result.append(byte)
                    input.removeFirst()
                } else {
                    result.append(byte)
                    input.removeFirst()
                }
            }

            throw .unterminatedString
        }
    }

    extension ASCII.Quoted.Doubling: Parsing {

        public typealias Input = Substring.UTF8View
        public typealias Output = String
        public typealias Failure = ASCII.Quoted.Error

        @inlinable
        public func parse(_ input: inout Input) throws(Failure) -> Output {

            let mark = quote.underlying
            guard let open = input.first, open == mark else {
                throw .missingOpenQuote
            }
            input.removeFirst()

            var result: [UInt8] = []

            while let byte = input.first {
                if byte == mark {
                    input.removeFirst()

                    guard let next = input.first, next == mark else {
                        return String(decoding: result, as: UTF8.self)
                    }
                    result.append(mark)
                    input.removeFirst()
                } else {
                    result.append(byte)
                    input.removeFirst()
                }
            }

            throw .unterminatedString
        }
    }
#endif
