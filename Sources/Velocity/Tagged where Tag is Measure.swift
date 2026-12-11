public import Quantity

extension Tagged::Tagged where Tag == Space::Space.Measure<1, Space.Physical>, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Time.Duration.Value<Underlying>) -> Velocity.Value<Underlying> {
        Velocity.amount(lhs.underlying / rhs.underlying)
    }
}
