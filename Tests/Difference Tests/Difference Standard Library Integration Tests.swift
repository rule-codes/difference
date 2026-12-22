import Cardinal
import Carrier
import Difference
import Testing

private struct Offset: Carrier.`Protocol` {
    let underlying: Difference
    init(_ underlying: Difference) { self.underlying = underlying }
}

enum `Difference Standard Library Integration Tests` {}

extension `Difference Standard Library Integration Tests` {
    @Suite
    struct `Difference adapters preserve signed offsets and exact representation` {

        @Test
        func `exact Int conversion covers both boundaries`() throws {
            #expect(Int(exactly: Difference(exactly: Int.min)) == Int.min)
            #expect(Int(exactly: Difference(exactly: Int.max)) == Int.max)
            #expect(Int(exactly: Difference.zero) == 0)
            #expect(Int(exactly: .positive(Difference.Magnitude(Cardinal(UInt(Int.max) + 1)))) == nil)
            #expect(Int(exactly: .negative(Difference.Magnitude(Cardinal(UInt(Int.max) + 2)))) == nil)
            #expect(try Int(Difference(exactly: Int.min)) == Int.min)
            #expect(try Int(Difference(exactly: Int.max)) == Int.max)
        }

        @Test
        func `collection offsets preserve their sign`() {
            let values = Array(0..<10)
            let forward = values.index(values.startIndex, offsetBy: Offset(Difference(6)))
            let backward = values.index(forward, offsetBy: Offset(Difference(-4)))
            #expect(values[forward] == 6)
            #expect(values[backward] == 2)

            var index = forward
            values.formIndex(&index, offsetBy: Offset(Difference(-2)))
            #expect(values[index] == 4)
            #expect(
                values.index(forward, offsetBy: Offset(Difference(8)), limitedBy: values.endIndex)
                    == nil
            )
        }

        @Test
        func `raw pointer adapters use exact byte offsets`() {
            let pointer = UnsafeMutableRawPointer.allocate(byteCount: 8, alignment: 4)
            defer { unsafe pointer.deallocate() }

            unsafe pointer.storeBytes(
                of: UInt32(0xAABB_CCDD),
                toByteOffset: Offset(Difference(4)),
                as: UInt32.self
            )
            let mutableValue = unsafe pointer.load(
                fromByteOffset: Offset(Difference(4)),
                as: UInt32.self
            )
            let immutable = UnsafeRawPointer(pointer)
            let immutableValue = unsafe immutable.load(
                fromByteOffset: Offset(Difference(4)),
                as: UInt32.self
            )
            let mutableAdvancedMatches =
                unsafe pointer.advanced(
                    by: Offset(Difference(4))
                ) == pointer + 4
            let immutableAdvancedMatches =
                unsafe immutable.advanced(
                    by: Offset(Difference(4))
                ) == immutable + 4

            #expect(mutableValue == 0xAABB_CCDD)
            #expect(immutableValue == 0xAABB_CCDD)
            #expect(mutableAdvancedMatches)
            #expect(immutableAdvancedMatches)
        }

        #if SYNCHRONIZATION_AVAILABLE
            @Test(arguments: [
                Difference.zero,
                .one,
                Difference(-1),
                Difference(exactly: Int.min),
                Difference(exactly: Int.max),
                .positive(Difference.Magnitude(Cardinal(UInt.max))),
                .negative(Difference.Magnitude(Cardinal(UInt.max))),
            ])
            func `atomic representation round trips the complete range`(_ value: Difference) {
                let representation = Difference.encodeAtomicRepresentation(value)
                #expect(Difference.decodeAtomicRepresentation(representation) == value)
            }
        #endif
    }
}

extension `Difference Standard Library Integration Tests` {
    @Suite
    struct Carriers {

        @Test
        func `a carrier of a difference does the arithmetic of its difference`() {
            #expect(Offset.zero.difference == .zero)
            #expect(Offset.one.difference == .one)
            #expect((Offset(Difference(3)) + Offset(Difference(-5))).difference == Difference(-2))
            #expect((Offset(Difference(3)) - Offset(Difference(-5))).difference == Difference(8))

            var offset = Offset(Difference(10))
            offset += Offset(Difference(4))
            #expect(offset.difference == Difference(14))
            offset -= Offset(Difference(20))
            #expect(offset.difference == Difference(-6))
        }

        @Test
        func `differences subtract and accumulate`() {
            var value = Difference(2) - Difference(7)
            #expect(value == Difference(-5))
            value += Difference(8)
            #expect(value == Difference(3))
            value -= Difference(4)
            #expect(value == Difference(-1))
        }

        @Test
        func `saturating arithmetic stops at the largest magnitude`() {
            let most = Offset(.positive(Difference.Magnitude(Cardinal(UInt.max))))
            let least = Offset(.negative(Difference.Magnitude(Cardinal(UInt.max))))

            #expect(most.add.saturating(Offset.one).difference == most.difference)
            #expect(least.subtract.saturating(Offset.one).difference == least.difference)
            #expect(most.difference.add.saturating(.one) == most.difference)
            #expect(least.difference.subtract.saturating(.one) == least.difference)
            #expect(Difference.zero.add.saturating(.zero) == .zero)
            #expect(Difference.zero.subtract.saturating(.zero) == .zero)
        }

        @Test
        func `a carrier converts to Int only where it is representable`() {
            let beyond = Offset(.positive(Difference.Magnitude(Cardinal(UInt.max))))

            #expect(Int(exactly: Offset(Difference(-3))) == -3)
            #expect(Int(exactly: beyond) == nil)
        }

        @Test
        func `a collection index moves by a signed offset up to its limit`() {
            let values = Array(0..<10)
            var index = values.startIndex

            #expect(values.formIndex(&index, offsetBy: Offset(Difference(3)), limitedBy: values.endIndex))
            #expect(index == 3)
            #expect(!values.formIndex(&index, offsetBy: Offset(Difference(20)), limitedBy: values.endIndex))
            #expect(index == values.endIndex)
        }
    }
}
