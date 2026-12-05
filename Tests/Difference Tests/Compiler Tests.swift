#if os(macOS)
    import Diagnostic_Test_Support
    import Foundation
    import Testing

    enum `Compiler Tests` {}

    extension `Compiler Tests` {
        @Suite struct `Count conversion requires the same domain` {
            @Test(arguments: [false, true])
            func `the compiler enforces the count domain`(mismatched: Bool) throws {
                let products = try Compiler.Products(holding: "Difference", above: Bundle.module)
                let source = try #require(Bundle.module.resourceURL)
                    .appendingPathComponent("Fixtures/Count domain.swift")
                let run = try Compiler.run(
                    [
                        "-typecheck", "-swift-version", "6",
                        "-enable-experimental-feature", "Lifetimes",
                        "-module-name", "Client",
                    ] + products.search + [source.path] + (mismatched ? ["-D", "MISMATCH_DOMAIN"] : []),
                    timeout: .seconds(60)
                )
                #expect(run.rejected == mismatched && !run.signalled, "\(run.output)")
                if mismatched {
                    #expect(run.output.contains("First") && run.output.contains("Second"))
                }
                #expect(run.resolved, "\(run.output)")
            }
        }
    }
#endif
