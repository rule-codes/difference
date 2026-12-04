public import Cardinal
public import Magnitude

extension Difference: Magnitude::Representable {
    public typealias Magnitude = Magnitude::Magnitude<Cardinal>
}
