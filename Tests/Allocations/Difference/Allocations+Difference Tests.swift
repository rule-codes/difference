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
                Benchmark.consume(Self.differenceOffsetTwo + Self.differenceOffsetOne)
            }
        }

        @Test
        func `Carrier.Protocol.-(_:_:)`() {
            Self.record("Carrier.`Protocol`.-(_:_:)", expected: 0) {
                Benchmark.consume(Self.differenceOffsetTwo - Self.differenceOffsetOne)
            }
        }

        @Test
        func `Carrier.Protocol.+=(_:_:)`() {
            Self.record("Carrier.`Protocol`.+=(_:_:)", expected: 0) {
                var offset = Self.differenceOffsetTwo
                offset += Self.differenceOffsetOne
                Benchmark.consume(offset)
            }
        }

        @Test
        func `Carrier.Protocol.-=(_:_:)`() {
            Self.record("Carrier.`Protocol`.-=(_:_:)", expected: 0) {
                var offset = Self.differenceOffsetTwo
                offset -= Self.differenceOffsetOne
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

        @Test
        func `Swift::Collection.index(_:offsetBy:)`() {
            Self.record("Swift::Collection.index(_:offsetBy:)", expected: 0) {
                Benchmark.consume(Self.differenceArray.index(0, offsetBy: Self.differenceOffsetTwo))
            }
        }

        @Test
        func `Swift::Collection.index(_:offsetBy:limitedBy:)`() {
            Self.record("Swift::Collection.index(_:offsetBy:limitedBy:)", expected: 0) {
                Benchmark.consume(Self.differenceArray.index(0, offsetBy: Self.differenceOffsetTwo, limitedBy: 3))
            }
        }

        @Test
        func `Swift::Collection.formIndex(_:offsetBy:)`() {
            Self.record("Swift::Collection.formIndex(_:offsetBy:)", expected: 0) {
                var index = 0
                Self.differenceArray.formIndex(&index, offsetBy: Self.differenceOffsetTwo)
                Benchmark.consume(index)
            }
        }

        @Test
        func `Swift::Collection.formIndex(_:offsetBy:limitedBy:)`() {
            Self.record("Swift::Collection.formIndex(_:offsetBy:limitedBy:)", expected: 0) {
                var index = 0
                Benchmark.consume(Self.differenceArray.formIndex(&index, offsetBy: Self.differenceOffsetTwo, limitedBy: 3))
                Benchmark.consume(index)
            }
        }

        @Test
        func `Swift::UnsafeRawPointer.advanced(by:)`() {
            Self.differenceArray.withUnsafeBytes { bytes in
                let base = bytes.baseAddress!
                Self.record("Swift::UnsafeRawPointer.advanced(by:)", expected: 0) {
                    Benchmark.consume(base.advanced(by: Self.differenceOffsetTwo))
                }
            }
        }

        @Test
        func `Swift::UnsafeRawPointer.load(fromByteOffset:as:)`() {
            Self.differenceArray.withUnsafeBytes { bytes in
                let base = bytes.baseAddress!
                Self.record("Swift::UnsafeRawPointer.load(fromByteOffset:as:)", expected: 0) {
                    Benchmark.consume(base.load(fromByteOffset: Self.differenceOffsetOne, as: UInt8.self))
                }
            }
        }

        @Test
        func `Swift::UnsafeMutableRawPointer.advanced(by:)`() {
            var array = Self.differenceArray
            array.withUnsafeMutableBytes { bytes in
                let base = bytes.baseAddress!
                Self.record("Swift::UnsafeMutableRawPointer.advanced(by:)", expected: 0) {
                    Benchmark.consume(base.advanced(by: Self.differenceOffsetTwo))
                }
            }
        }

        @Test
        func `Swift::UnsafeMutableRawPointer.load(fromByteOffset:as:)`() {
            var array = Self.differenceArray
            array.withUnsafeMutableBytes { bytes in
                let base = bytes.baseAddress!
                Self.record("Swift::UnsafeMutableRawPointer.load(fromByteOffset:as:)", expected: 0) {
                    Benchmark.consume(base.load(fromByteOffset: Self.differenceOffsetOne, as: UInt8.self))
                }
            }
        }

        @Test
        func `Swift::UnsafeMutableRawPointer.storeBytes(of:toByteOffset:as:)`() {
            var array = Self.differenceArray
            array.withUnsafeMutableBytes { bytes in
                let base = bytes.baseAddress!
                Self.record("Swift::UnsafeMutableRawPointer.storeBytes(of:toByteOffset:as:)", expected: 0) {
                    base.storeBytes(of: 9 as UInt8, toByteOffset: Self.differenceOffsetOne, as: UInt8.self)
                }
            }
        }
    }
#endif
