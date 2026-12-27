import Cardinal
import Carrier
import Difference
import Testing

#if SYNCHRONIZATION_AVAILABLE
    import Synchronization
#endif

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

            @Test
            func `an atomic representation made elsewhere decodes to a difference`() {
                let magnitude = Difference.Magnitude(Cardinal(UInt.max))
                #expect(
                    Difference.decodeAtomicRepresentation(UInt128.encodeAtomicRepresentation(.max))
                        == .negative(magnitude)
                )
            }
        #endif
    }
}

extension `Difference Standard Library Integration Tests` {
    @Suite
    struct Carriers {

        @Test
        func `a carrier of a difference does the arithmetic of its difference`() throws {
            #expect(Offset.zero.difference == .zero)
            #expect(Offset.one.difference == .one)
            #expect(try (Offset(Difference(3)) + Offset(Difference(-5))).difference == Difference(-2))
            #expect(try (Offset(Difference(3)) - Offset(Difference(-5))).difference == Difference(8))

            var offset = Offset(Difference(10))
            try offset += Offset(Difference(4))
            #expect(offset.difference == Difference(14))
            try offset -= Offset(Difference(20))
            #expect(offset.difference == Difference(-6))
        }

        @Test
        func `differences subtract and accumulate`() throws {
            var value = try Difference(2) - Difference(7)
            #expect(value == Difference(-5))
            try value += Difference(8)
            #expect(value == Difference(3))
            try value -= Difference(4)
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
        func `a carrier converts to Int or says that it does not fit`() throws {
            let beyond = Offset(.negative(Difference.Magnitude(Cardinal(UInt.max))))

            #expect(try Int(Offset(Difference(-3))) == -3)
            #expect(throws: Difference.Error.unrepresentable) { try Int(beyond) }
        }

        @Test
        func `the operators throw where the magnitude overflows`() {
            let most = Offset(.positive(Difference.Magnitude(Cardinal(UInt.max))))
            let least = Offset(.negative(Difference.Magnitude(Cardinal(UInt.max))))

            #expect(throws: Difference.Error.overflow) { try most.difference + .one }
            #expect(throws: Difference.Error.overflow) { try least.difference - .one }
            #expect(throws: Difference.Error.overflow) { try most + .one }
            #expect(throws: Difference.Error.overflow) { try least - .one }

            var difference = most.difference
            #expect(throws: Difference.Error.overflow) { try difference += .one }
            #expect(difference == most.difference)
            var offset = least
            #expect(throws: Difference.Error.overflow) { try offset -= .one }
            #expect(offset.difference == least.difference)
        }
    }
}
