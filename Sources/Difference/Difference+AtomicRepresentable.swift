import Magnitude

#if SYNCHRONIZATION_AVAILABLE
    public import Cardinal
#endif

#if SYNCHRONIZATION_AVAILABLE
    public import Polarity
#endif

#if SYNCHRONIZATION_AVAILABLE
    public import Synchronization
#endif

#if SYNCHRONIZATION_AVAILABLE

    extension Difference: AtomicRepresentable {

        public typealias AtomicRepresentation = UInt128.AtomicRepresentation

        @inlinable
        public static func encodeAtomicRepresentation(
            _ value: consuming Self
        ) -> AtomicRepresentation {
            let sign: UInt128 = value.polarity == .negative ? 1 : 0
            let bits = sign << UInt.bitWidth | UInt128(UInt(value.magnitude.value))
            return UInt128.encodeAtomicRepresentation(bits)
        }

        @inlinable
        public static func decodeAtomicRepresentation(
            _ representation: consuming AtomicRepresentation
        ) -> Self {
            let bits = UInt128.decodeAtomicRepresentation(representation)
            return Difference(
                polarity: bits >> UInt.bitWidth == 0 ? .positive : .negative,
                magnitude: Difference.Magnitude(Cardinal(UInt(truncatingIfNeeded: bits)))
            )
        }
    }
#endif
