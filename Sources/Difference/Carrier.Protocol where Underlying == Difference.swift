public import Addition
public import Carrier
public import Property
public import Subtraction

extension Carrier.`Protocol` where Underlying == Difference {

    @inlinable
    public var difference: Difference { underlying }

    @inlinable
    public static var zero: Self { Self(.zero) }

    @inlinable
    public static var one: Self { Self(.one) }

    @inlinable
    public static prefix func - (value: Self) -> Self { Self(-value.difference) }

    @inlinable
    public static func + (lhs: Self, rhs: Self) throws(Difference.Error) -> Self {
        Self(try lhs.difference + rhs.difference)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Self) throws(Difference.Error) -> Self {
        Self(try lhs.difference - rhs.difference)
    }

    @inlinable
    public static func += (lhs: inout Self, rhs: Self) throws(Difference.Error) { lhs = try lhs + rhs }

    @inlinable
    public static func -= (lhs: inout Self, rhs: Self) throws(Difference.Error) { lhs = try lhs - rhs }

    @inlinable
    public var add: Property<Addition, Self> { Property(self) }

    @inlinable
    public var subtract: Property<Subtraction, Self> { Property(self) }
}
