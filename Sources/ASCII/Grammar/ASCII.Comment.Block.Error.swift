#if Parser

    extension ASCII.Comment.Block {
        public enum Error: Swift.Error, Equatable {

            case missingOpen

            case unterminatedComment
        }
    }
#endif
