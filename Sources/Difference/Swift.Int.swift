public import Carrier

extension Swift::Int {

    @inlinable
    public init(_ difference: Difference) throws(Difference.Error) {
        switch difference.polarity {
        case nil:
            self = 0

        case .positive:
            guard let value = Int(exactly: UInt(difference.magnitude.value)) else {
                throw .unrepresentable
            }
            self = value

        case .negative:
            let magnitude = UInt(difference.magnitude.value)
            guard magnitude <= Int.min.magnitude else {
                throw .unrepresentable
            }
            self = Int(bitPattern: 0 &- magnitude)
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
    public init<D: Carrier.`Protocol`>(_ displacement: D) throws(Difference.Error)
    where D.Underlying == Difference {
        try self.init(displacement.difference)
    }

    @inlinable
    public init?<D: Carrier.`Protocol`>(exactly displacement: D)
    where D.Underlying == Difference {
        self.init(exactly: displacement.difference)
    }
}
