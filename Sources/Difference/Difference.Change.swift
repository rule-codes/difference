extension Difference {

    @frozen
    public enum Change<Path, Value> {

        case added(path: Path, value: Value)

        case modified(path: Path, old: Value, new: Value)

        case removed(path: Path, value: Value)
    }
}

extension Difference.Change: Sendable where Path: Sendable, Value: Sendable {}

extension Difference.Change: Equatable where Path: Equatable, Value: Equatable {}

extension Difference.Change: Hashable where Path: Hashable, Value: Hashable {}

#if !hasFeature(Embedded)
    extension Difference.Change: Swift::Codable where Path: Swift::Codable, Value: Swift::Codable {}
#endif
