import Cardinal
import Carrier
import Difference
import Tagged
import Testing

private enum Element {}

private struct Offset: Carrier.`Protocol` {
    typealias Domain = Element
    let underlying: Difference
    init(_ underlying: Difference) { self.underlying = underlying }
}

private struct Count: Carrier.`Protocol` {
    typealias Domain = Element
    let underlying: Cardinal
    init(_ underlying: Cardinal) { self.underlying = underlying }
}

@Test(arguments: [-7, 0, 4, 5, 6])
func `an offset compares with a count as the integers do`(_ value: Int) {
    let offset = Offset(Difference(exactly: value))
    let count = Count(Cardinal(5 as UInt))

    #expect((offset < count) == (value < 5))
    #expect((offset <= count) == (value <= 5))
    #expect((offset > count) == (value > 5))
    #expect((offset >= count) == (value >= 5))
    #expect((count < offset) == (5 < value))
    #expect((count <= offset) == (5 <= value))
    #expect((count > offset) == (5 > value))
    #expect((count >= offset) == (5 >= value))
}

@Test
func `a tagged offset is made from an Int or a count, and gives a count only when not negative`() throws {
    let offset = Tagged<Element, Difference>(exactly: 4)
    let counted = Tagged<Element, Difference>(Count(Cardinal(4 as UInt)))

    #expect(counted == offset)
    #if Tagged
        #expect(try Tagged<Element, Cardinal>(offset).underlying == Cardinal(4 as UInt))
        #expect(throws: Cardinal.Error.negativeMagnitude(4)) {
            try Tagged<Element, Cardinal>(Tagged<Element, Difference>(exactly: -4))
        }
    #endif
}
