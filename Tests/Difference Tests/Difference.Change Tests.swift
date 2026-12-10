import Difference
import Foundation
import Testing

extension `Difference Tests` {
    @Suite
    struct `A change keeps its cases when encoded` {

        @Test
        func `a change round-trips through JSON`() throws {
            let change = Difference.Change<String, String>.modified(path: "a", old: "x", new: "y")
            let data = try JSONEncoder().encode(change)
            let decoded = try JSONDecoder().decode(Difference.Change<String, String>.self, from: data)
            #expect(decoded == change)
        }
    }
}
