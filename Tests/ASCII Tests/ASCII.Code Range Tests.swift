import Standard_Library_Extensions_Test_Support
import Testing

@testable import ASCII

enum `ASCII.Code Range Tests` {}

extension `ASCII.Code Range Tests` {
    @Suite(.hang)
    struct `An ASCII code holds only 0x00 to 0x7F` {
    }
}

extension `ASCII.Code Range Tests`.`An ASCII code holds only 0x00 to 0x7F` {

    @Test(arguments: [UInt8(0x00), 0x41, 0x7F])
    func `Octets below 0x80 make a code through every initializer`(octet: UInt8) throws {
        #expect(ASCII.Code(octet).underlying == octet)
        #expect(ASCII.Code(unchecked: Byte(bitPattern: octet)).underlying == octet)
        #expect(try ASCII.Code(Byte(bitPattern: octet)).underlying == octet)
    }

    @Test(arguments: [UInt8(0x80), 0xFF])
    func `The throwing initializer rejects an octet of 0x80 or more`(octet: UInt8) {
        let byte = Byte(bitPattern: octet)
        #expect(throws: ASCII.Code.Error.notASCII(byte: byte)) {
            try ASCII.Code(byte)
        }
    }

    @Test(arguments: [UInt8(0x80), 0xFF])
    func `The octet initializer traps for an octet of 0x80 or more`(octet: UInt8) async {
        await #expect(processExitsWith: .failure) { [octet] in
            _ = ASCII.Code(octet)
        }
    }

    @Test
    func `The unchecked initializer traps for an octet of 0x80 or more`() async {
        await #expect(processExitsWith: .failure) {
            _ = ASCII.Code(unchecked: Byte(bitPattern: 0x80))
        }
    }
}
