extension Difference {

    @frozen public enum Error: Swift::Error, Hashable {
        case overflow
        case unrepresentable
    }
}
