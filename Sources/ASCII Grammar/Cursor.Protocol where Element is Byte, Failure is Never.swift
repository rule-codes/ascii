public import Byte
public import Cursor

extension Cursor.`Protocol` where Element == Byte, Failure == Never {

    @inlinable
    public mutating func upcoming() -> ASCII.Code? {
        let mark = checkpoint
        defer { seek(to: mark) }
        guard let byte = next() else { return nil }
        do throws(ASCII.Code.Error) {
            return try ASCII.Code(byte)
        } catch {
            return nil
        }
    }

    @inlinable
    public mutating func advance(past code: ASCII.Code) -> Bool {
        guard upcoming() == code else { return false }
        _ = next()
        return true
    }
}
