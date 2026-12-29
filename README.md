# ascii

Use this package when you read or write bytes as ASCII text: naming characters by their ASCII names, classifying and case-converting bytes, normalising line endings, and converting integers and decimal floating-point numbers to and from ASCII digits.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ascii", branch: "main")`
- `.product(name: "ASCII", package: "ascii")`
- `.product(name: "ASCII Grammar", package: "ascii")`
- `.product(name: "ASCII Decimal Machine", package: "ascii")`
- `.product(name: "ASCII Parser Test Support", package: "ascii")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ASCII` (library)
- `ASCII Grammar` (library)
- `ASCII Decimal Machine` (library)
- `ASCII Parser Test Support` (library)

## Traits

- `Coder`
- `Parser`
- `Serializer`
- `Binary`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ASCII

- `ASCII` (enum)
- `ASCII.Binary` (enum)
- `ASCII.Case` (enum)
- `ASCII.Case.Conversion` (enum)
- `ASCII.Character` (enum)
- `ASCII.Character.Control` (enum)
- `ASCII.Character.Graphic` (enum)
- `ASCII.Classification` (enum)
- `ASCII.Code` (struct)
- `ASCII.Code.Error` (enum)
- `ASCII.Code.Underlying` (typealias)
- `ASCII.Decimal` (enum)
- `ASCII.Digits` (enum)
- `ASCII.Digits.Count` (enum)
- `ASCII.Digits.Sign` (enum)
- `ASCII.Hexadecimal` (enum)
- `ASCII.Line` (enum)
- `ASCII.Line.Ending` (enum)
- `ASCII.Namespace` (enum)
- `ASCII.Octal` (enum)
- `ASCII.SPACE` (enum)
- `ASCII.Validation` (enum)
- `Character.ASCII` (struct)

### ASCII_Decimal_Machine

- `ASCII.Decimal.Machine` (enum)

### ASCII_Grammar

- `ASCII.Binary.Error` (enum)
- `ASCII.Binary.Parser` (struct)
- `ASCII.Binary.Parser.Body` (typealias)
- `ASCII.Binary.Parser.Failure` (typealias)
- `ASCII.Binary.Parser.Output` (typealias)
- `ASCII.Binary.Serializer` (struct)
- `ASCII.Binary.Serializer.Body` (typealias)
- `ASCII.Binary.Serializer.Buffer` (typealias)
- `ASCII.Binary.Serializer.Failure` (typealias)
- `ASCII.Binary.Serializer.Output` (typealias)
- `ASCII.Comment` (enum)
- `ASCII.Comment.Block` (struct)
- `ASCII.Comment.Block.Error` (enum)
- `ASCII.Comment.Block.Failure` (typealias)
- `ASCII.Comment.Block.Input` (typealias)
- `ASCII.Comment.Block.Output` (typealias)
- `ASCII.Comment.Line` (struct)
- `ASCII.Comment.Line.Failure` (typealias)
- `ASCII.Comment.Line.Input` (typealias)
- `ASCII.Comment.Line.Output` (typealias)
- `ASCII.Decimal.Coder` (struct)
- `ASCII.Decimal.Coder.Failure` (typealias)
- `ASCII.Decimal.Coder.Output` (typealias)
- `ASCII.Decimal.Error` (enum)
- `ASCII.Decimal.Float` (enum)
- `ASCII.Decimal.Float.Error` (enum)
- `ASCII.Decimal.Float.Nonfinite` (enum)
- `ASCII.Decimal.Float.Parser` (struct)
- `ASCII.Decimal.Float.Parser.Body` (typealias)
- `ASCII.Decimal.Float.Parser.Failure` (typealias)
- `ASCII.Decimal.Float.Parser.Output` (typealias)
- `ASCII.Decimal.Float.Value` (protocol)
- `ASCII.Decimal.Parser` (struct)
- `ASCII.Decimal.Parser.Body` (typealias)
- `ASCII.Decimal.Parser.Failure` (typealias)
- `ASCII.Decimal.Parser.Output` (typealias)
- `ASCII.Decimal.Serializer` (struct)
- `ASCII.Decimal.Serializer.Buffer` (typealias)
- `ASCII.Decimal.Serializer.Failure` (typealias)
- `ASCII.Decimal.Serializer.Output` (typealias)
- `ASCII.Hexadecimal.Error` (enum)
- `ASCII.Hexadecimal.Parser` (struct)
- `ASCII.Hexadecimal.Parser.Body` (typealias)
- `ASCII.Hexadecimal.Parser.Failure` (typealias)
- `ASCII.Hexadecimal.Parser.Output` (typealias)
- `ASCII.Hexadecimal.Serializer` (struct)
- `ASCII.Hexadecimal.Serializer.Body` (typealias)
- `ASCII.Hexadecimal.Serializer.Buffer` (typealias)
- `ASCII.Hexadecimal.Serializer.Failure` (typealias)
- `ASCII.Hexadecimal.Serializer.Output` (typealias)
- `ASCII.Identifier` (enum)
- `ASCII.Identifier.C` (struct)
- `ASCII.Identifier.C.Failure` (typealias)
- `ASCII.Identifier.C.Input` (typealias)
- `ASCII.Identifier.C.Output` (typealias)
- `ASCII.Identifier.Custom` (struct)
- `ASCII.Identifier.Custom.Failure` (typealias)
- `ASCII.Identifier.Custom.Input` (typealias)
- `ASCII.Identifier.Custom.Output` (typealias)
- `ASCII.Integer` (enum)
- `ASCII.Integer.Error` (enum)
- `ASCII.Integer.Parser` (struct)
- `ASCII.Integer.Parser.Body` (typealias)
- `ASCII.Integer.Parser.Failure` (typealias)
- `ASCII.Integer.Parser.Output` (typealias)
- `ASCII.Newline` (enum)
- `ASCII.Newline.Any` (struct)
- `ASCII.Newline.Any.Failure` (typealias)
- `ASCII.Newline.Any.Input` (typealias)
- `ASCII.Newline.Any.Output` (typealias)
- `ASCII.Newline.CR` (struct)
- `ASCII.Newline.CR.Failure` (typealias)
- `ASCII.Newline.CR.Input` (typealias)
- `ASCII.Newline.CR.Output` (typealias)
- `ASCII.Newline.CRLF` (struct)
- `ASCII.Newline.CRLF.Failure` (typealias)
- `ASCII.Newline.CRLF.Input` (typealias)
- `ASCII.Newline.CRLF.Output` (typealias)
- `ASCII.Newline.LF` (struct)
- `ASCII.Newline.LF.Failure` (typealias)
- `ASCII.Newline.LF.Input` (typealias)
- `ASCII.Newline.LF.Output` (typealias)
- `ASCII.Newline.Line` (struct)
- `ASCII.Newline.Line.Failure` (typealias)
- `ASCII.Newline.Line.Input` (typealias)
- `ASCII.Newline.Line.Output` (typealias)
- `ASCII.Octal.Error` (enum)
- `ASCII.Octal.Parser` (struct)
- `ASCII.Octal.Parser.Body` (typealias)
- `ASCII.Octal.Parser.Failure` (typealias)
- `ASCII.Octal.Parser.Output` (typealias)
- `ASCII.Octal.Serializer` (struct)
- `ASCII.Octal.Serializer.Body` (typealias)
- `ASCII.Octal.Serializer.Buffer` (typealias)
- `ASCII.Octal.Serializer.Failure` (typealias)
- `ASCII.Octal.Serializer.Output` (typealias)
- `ASCII.Parseable` (protocol)
- `ASCII.Parser` (enum)
- `ASCII.Quoted` (enum)
- `ASCII.Quoted.Double` (struct)
- `ASCII.Quoted.Double.Failure` (typealias)
- `ASCII.Quoted.Double.Input` (typealias)
- `ASCII.Quoted.Double.Output` (typealias)
- `ASCII.Quoted.Doubling` (struct)
- `ASCII.Quoted.Doubling.Failure` (typealias)
- `ASCII.Quoted.Doubling.Input` (typealias)
- `ASCII.Quoted.Doubling.Output` (typealias)
- `ASCII.Quoted.Error` (enum)
- `ASCII.Quoted.Escape` (enum)
- `ASCII.Quoted.Single` (struct)
- `ASCII.Quoted.Single.Failure` (typealias)
- `ASCII.Quoted.Single.Input` (typealias)
- `ASCII.Quoted.Single.Output` (typealias)
- `ASCII.Serializable` (protocol)
- `ASCII.Serializer` (enum)
- `ASCII.Whitespace` (enum)
- `ASCII.Whitespace.Any` (struct)
- `ASCII.Whitespace.Any.Failure` (typealias)
- `ASCII.Whitespace.Any.Input` (typealias)
- `ASCII.Whitespace.Any.Output` (typealias)
- `ASCII.Whitespace.Horizontal` (struct)
- `ASCII.Whitespace.Horizontal.Failure` (typealias)
- `ASCII.Whitespace.Horizontal.Input` (typealias)
- `ASCII.Whitespace.Horizontal.Output` (typealias)
- `ASCII.Whitespace.Skip` (struct)
- `ASCII.Whitespace.Skip.Failure` (typealias)
- `ASCII.Whitespace.Skip.Input` (typealias)
- `ASCII.Whitespace.Skip.Kind` (enum)
- `ASCII.Whitespace.Skip.Output` (typealias)
- `ASCII.Whitespace.Vertical` (struct)
- `ASCII.Whitespace.Vertical.Failure` (typealias)
- `ASCII.Whitespace.Vertical.Input` (typealias)
- `ASCII.Whitespace.Vertical.Output` (typealias)
