public import Addition
public import Carrier
public import Property
public import Subtraction

extension Property where Tag == Addition, Base: Carrier.`Protocol`, Base.Underlying == Difference {

    @inlinable
    public func exact(_ other: Base) throws(Difference.Error) -> Base {
        try Base(base.difference.add.exact(other.difference))
    }

    @inlinable
    public func saturating(_ other: Base) -> Base {
        Base(base.difference.add.saturating(other.difference))
    }
}

extension Property
where Tag == Subtraction, Base: Carrier.`Protocol`, Base.Underlying == Difference {

    @inlinable
    public func exact(_ other: Base) throws(Difference.Error) -> Base {
        try Base(base.difference.subtract.exact(other.difference))
    }

    @inlinable
    public func saturating(_ other: Base) -> Base {
        Base(base.difference.subtract.saturating(other.difference))
    }
}
