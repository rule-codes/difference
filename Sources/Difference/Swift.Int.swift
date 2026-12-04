public import Carrier

extension Swift::Int {

    @inlinable
    public init(_ difference: Difference) throws(Difference.Error) {
        switch difference.polarity {
        case nil:
            self = 0

        case .positive:
            guard difference.magnitude.value.rawValue <= UInt(Int.max) else {
                throw .unrepresentable
            }
            self = Int(difference.magnitude.value.rawValue)

        case .negative:
            let minimum = UInt(Int.max) + 1
            guard difference.magnitude.value.rawValue <= minimum else {
                throw .unrepresentable
            }
            self =
                difference.magnitude.value.rawValue == minimum
                ? Int.min : -Int(difference.magnitude.value.rawValue)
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
