extension ASCII.Line {

    public enum Ending {

        case lf

        case cr

        case crlf
    }
}

extension ASCII.Line.Ending: Swift.Sendable {}
