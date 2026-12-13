public import Addition
public import Cardinal
public import Magnitude
public import Polarity
public import Property

extension Property where Tag == Addition, Base == Difference {
    @inlinable
    public func exact(_ other: Base) throws(Difference.Error) -> Base {
        do {
            let result = try Addition.Signed.exact(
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
        let result = Addition.Signed.saturating(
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
