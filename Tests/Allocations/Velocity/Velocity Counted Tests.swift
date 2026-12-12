#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Velocity

    extension Allocations {
        @Test
        func `Tagged.*(_:_:) of a velocity and a duration`() {
            let velocity = Velocity.amount(2.0)
            let duration = Time.Duration.seconds(3.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(velocity * duration)
            }
        }

        @Test
        func `Tagged./(_:_:) of a length and a duration`() {
            let length = Space.Measure<1, Space.Physical>.amount(6.0)
            let duration = Time.Duration.seconds(3.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) {
                Benchmark.consume(length / duration)
            }
        }
    }
#endif
