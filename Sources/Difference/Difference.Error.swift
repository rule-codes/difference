extension Difference {

    @frozen public enum Error: Swift::Error, Hashable, Sendable {
        case overflow
        case unrepresentable
    }
}
