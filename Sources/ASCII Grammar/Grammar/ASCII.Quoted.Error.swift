#if Parser

    extension ASCII.Quoted {
        public enum Error: Swift.Error, Equatable {

            case missingOpenQuote

            case unterminatedString

            case invalidEscape(sequence: String)

            case unexpectedNewline
        }
    }

    extension ASCII.Quoted.Error: Swift.Hashable {}
#endif
