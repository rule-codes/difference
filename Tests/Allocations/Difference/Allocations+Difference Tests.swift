#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Difference
    import Foundation
    import Testing

    extension Allocations {
        enum Domain {}

        typealias Offset = Tagged<Domain, Difference>

        static let differenceTwo = Difference(exactly: 2)
        static let differenceMinusThree = Difference(exactly: -3)
        static let differenceCardinal = Cardinal(5 as UInt)
        static let differenceMagnitude = Difference.Magnitude(Cardinal(7 as UInt))
        static let differencePolarity = Polarity.negative
        static let differenceOffsetTwo = Offset(exactly: 2)
        static let differenceOffsetOne = Offset(exactly: 1)
        static let differenceCount = Tagged<Domain, Cardinal>(Cardinal(4 as UInt))
        static let differenceArray = [10, 20, 30, 40]

        @Test
        func `Difference.init(polarity:magnitude:)`() {
            Self.record("Difference.init(polarity:magnitude:)", expected: 0) {
                Benchmark.consume(Difference(polarity: Self.differencePolarity, magnitude: Self.differenceMagnitude))
            }
        }

        @Test
        func `Difference.positive(_:)`() {
            Self.record("Difference.positive(_:)", expected: 0) {
                Benchmark.consume(Difference.positive(Self.differenceMagnitude))
            }
        }

        @Test
        func `Difference.negative(_:)`() {
            Self.record("Difference.negative(_:)", expected: 0) {
                Benchmark.consume(Difference.negative(Self.differenceMagnitude))
            }
        }

        @Test
        func `Difference.decodeAtomicRepresentation(_:)`() {
            let representation = Difference.encodeAtomicRepresentation(Self.differenceMinusThree)
            Self.record("Difference.decodeAtomicRepresentation(_:)", expected: 0) {
                Benchmark.consume(Difference.decodeAtomicRepresentation(representation))
            }
        }

        @Test
        func `Difference.encode(to:)`() {
            let encoder = JSONEncoder()
            Self.record("Difference.encode(to:)", expected: 32) {
                do { Benchmark.consume(try encoder.encode(Self.differenceMinusThree)) } catch {}
            }
        }

        @Test
        func `Difference.init(from:)`() throws {
            let json = try JSONEncoder().encode(Self.differenceMinusThree)
            let decoder = JSONDecoder()
            #expect(try decoder.decode(Difference.self, from: json) == Self.differenceMinusThree)
            Self.record("Difference.init(from:)", expected: 32) {
                do { Benchmark.consume(try decoder.decode(Difference.self, from: json)) } catch {}
            }
        }

        @Test
        func `Property.exact(_:)`() {
            Self.record("Property.exact(_:)", expected: 0) {
                do throws(Difference.Error) {
                    Benchmark.consume(try Self.differenceTwo.add.exact(Self.differenceMinusThree))
                    Benchmark.consume(try Self.differenceTwo.subtract.exact(Self.differenceMinusThree))
                    Benchmark.consume(try Self.differenceOffsetTwo.add.exact(Self.differenceOffsetOne))
                    Benchmark.consume(try Self.differenceOffsetTwo.subtract.exact(Self.differenceOffsetOne))
                } catch {}
            }
        }

        @Test
        func `Property.saturating(_:)`() {
            Self.record("Property.saturating(_:)", expected: 0) {
                Benchmark.consume(Self.differenceTwo.add.saturating(Self.differenceMinusThree))
                Benchmark.consume(Self.differenceTwo.subtract.saturating(Self.differenceMinusThree))
                Benchmark.consume(Self.differenceOffsetTwo.add.saturating(Self.differenceOffsetOne))
                Benchmark.consume(Self.differenceOffsetTwo.subtract.saturating(Self.differenceOffsetOne))
            }
        }

        @Test
        func `<(_:_:)`() {
            Self.record("<(_:_:)", expected: 0) {
                Benchmark.consume(Self.differenceOffsetTwo < Self.differenceCount)
                Benchmark.consume(Self.differenceCount < Self.differenceOffsetTwo)
            }
        }

        @Test
        func `<=(_:_:)`() {
            Self.record("<=(_:_:)", expected: 0) {
                Benchmark.consume(Self.differenceOffsetTwo <= Self.differenceCount)
                Benchmark.consume(Self.differenceCount <= Self.differenceOffsetTwo)
            }
        }

        @Test
        func `>(_:_:)`() {
            Self.record(">(_:_:)", expected: 0) {
                Benchmark.consume(Self.differenceOffsetTwo > Self.differenceCount)
                Benchmark.consume(Self.differenceCount > Self.differenceOffsetTwo)
            }
        }

        @Test
        func `>=(_:_:)`() {
            Self.record(">=(_:_:)", expected: 0) {
                Benchmark.consume(Self.differenceOffsetTwo >= Self.differenceCount)
                Benchmark.consume(Self.differenceCount >= Self.differenceOffsetTwo)
            }
        }

        @Test
        func `Swift::Int.init(exactly:)`() {
            Self.record("Swift::Int.init(exactly:)", expected: 0) {
                Benchmark.consume(Int(exactly: Self.differenceMinusThree))
                Benchmark.consume(Int(exactly: Self.differenceOffsetTwo))
            }
        }

        @Test
        func `Swift::Int.init(_:)`() {
            Self.record("Swift::Int.init(_:)", expected: 0) {
                do throws(Difference.Error) {
                    Benchmark.consume(try Int(Self.differenceMinusThree))
                    Benchmark.consume(try Int(Self.differenceOffsetTwo))
                } catch {}
            }
        }

        @Test
        func `Tagged.init(_:)`() {
            Self.record("Tagged.init(_:)", expected: 0) {
                Benchmark.consume(Offset(Self.differenceCount))
                do throws(Cardinal.Error) {
                    Benchmark.consume(try Tagged<Domain, Cardinal>(Self.differenceOffsetTwo))
                } catch {}
            }
        }

        @Test
        func `Tagged.init(exactly:)`() {
            Self.record("Tagged.init(exactly:)", expected: 0) {
                Benchmark.consume(Offset(exactly: Self.differenceArray.count))
            }
        }

        @Test
        func `an offset from a count that a carrier holds`() {
            Self.record("Tagged.init(_: C)", expected: 0) {
                Benchmark.consume(Offset(Self.differenceCount))
            }
        }

        @Test
        func `Carrier.Protocol.difference`() {
            Self.record("Carrier.`Protocol`.difference", expected: 0) {
                Benchmark.consume(Self.differenceOffsetTwo.difference)
            }
        }

        @Test
        func `Carrier.Protocol.zero`() {
            Self.record("Carrier.`Protocol`.zero", expected: 0) {
                Benchmark.consume(Offset.zero)
            }
        }

        @Test
        func `Carrier.Protocol.one`() {
            Self.record("Carrier.`Protocol`.one", expected: 0) {
                Benchmark.consume(Offset.one)
            }
        }

        @Test
        func `Carrier.Protocol.prefix -(_:)`() {
            Self.record("Carrier.`Protocol`.prefix -(_:)", expected: 0) {
                Benchmark.consume(-Self.differenceOffsetTwo)
            }
        }

        @Test
        func `Carrier.Protocol.+(_:_:)`() {
            Self.record("Carrier.`Protocol`.+(_:_:)", expected: 0) {
                do throws(Difference.Error) {
                    Benchmark.consume(try Self.differenceOffsetTwo + Self.differenceOffsetOne)
                    Benchmark.consume(try Self.differenceTwo + Self.differenceMinusThree)
                } catch {}
            }
        }

        @Test
        func `Carrier.Protocol.-(_:_:)`() {
            Self.record("Carrier.`Protocol`.-(_:_:)", expected: 0) {
                do throws(Difference.Error) {
                    Benchmark.consume(try Self.differenceOffsetTwo - Self.differenceOffsetOne)
                    Benchmark.consume(try Self.differenceTwo - Self.differenceMinusThree)
                } catch {}
            }
        }

        @Test
        func `Carrier.Protocol.+=(_:_:)`() {
            Self.record("Carrier.`Protocol`.+=(_:_:)", expected: 0) {
                var offset = Self.differenceOffsetTwo
                do throws(Difference.Error) { try offset += Self.differenceOffsetOne } catch {}
                Benchmark.consume(offset)
            }
        }

        @Test
        func `Carrier.Protocol.-=(_:_:)`() {
            Self.record("Carrier.`Protocol`.-=(_:_:)", expected: 0) {
                var offset = Self.differenceOffsetTwo
                do throws(Difference.Error) { try offset -= Self.differenceOffsetOne } catch {}
                Benchmark.consume(offset)
            }
        }

        @Test
        func `Carrier.Protocol.add`() {
            Self.record("Carrier.`Protocol`.add", expected: 0) {
                Benchmark.consume(Self.differenceOffsetTwo.add)
            }
        }

        @Test
        func `Carrier.Protocol.subtract`() {
            Self.record("Carrier.`Protocol`.subtract", expected: 0) {
                Benchmark.consume(Self.differenceOffsetTwo.subtract)
            }
        }
    }
#endif
