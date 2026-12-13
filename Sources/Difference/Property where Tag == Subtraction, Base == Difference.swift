public import Cardinal
public import Magnitude
public import Polarity
public import Property
public import Subtraction

extension Property where Tag == Subtraction, Base == Difference {
    @inlinable
    public func exact(_ other: Base) throws(Difference.Error) -> Base {
        do {
            let result = try Subtraction.Signed.exact(
                lhsMagnitude: UInt(base.magnitude.value),
                lhsPolarity: base.polarity ?? .positive,
                rhsMagnitude: UInt(other.magnitude.value),
                rhsPolarity: other.polarity ?? .positive
            )
            return Difference(
                polarity: result.polarity,
                magnitude: Difference.Magnitude(Cardinal(result.magnitude))
            )
        } catch { throw .overflow }
    }

    @inlinable
    public func saturating(_ other: Base) -> Base {
        let result = Subtraction.Signed.saturating(
            lhsMagnitude: UInt(base.magnitude.value),
            lhsPolarity: base.polarity ?? .positive,
            rhsMagnitude: UInt(other.magnitude.value),
            rhsPolarity: other.polarity ?? .positive
        )
        return Difference(
            polarity: result.polarity,
            magnitude: Difference.Magnitude(Cardinal(result.magnitude))
        )
    }
}
