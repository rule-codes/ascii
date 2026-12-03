#if Parser

    extension ASCII.Comment.Block {
        public enum Error: Swift.Error, Sendable, Equatable {

            case missingOpen

            case unterminatedComment
        }
    }
#endif
