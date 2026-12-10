public import Carrier

extension Swift::Int {

    @inlinable
    public init(_ difference: Difference) throws(Difference.Error) {
        switch difference.polarity {
        case nil:
            self = 0

        case .positive:
            guard UInt(difference.magnitude.value) <= UInt(Int.max) else {
                throw .unrepresentable
            }
            self = Int(UInt(difference.magnitude.value))

        case .negative:
            let minimum = UInt(Int.max) + 1
            guard UInt(difference.magnitude.value) <= minimum else {
                throw .unrepresentable
            }
            self =
                UInt(difference.magnitude.value) == minimum
                ? Int.min : -Int(UInt(difference.magnitude.value))
        }
    }

    @inlinable
    public init?(exactly difference: Difference) {
        do {
            self = try Int(difference)
        } catch {
            return nil
        }
    }
}

extension Swift::Int {
    @inlinable
    public init?<D: Carrier.`Protocol`>(exactly displacement: D)
    where D.Underlying == Difference {
        self.init(exactly: displacement.difference)
    }
}
