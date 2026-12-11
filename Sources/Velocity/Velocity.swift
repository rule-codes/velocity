public enum Velocity {}

extension Velocity: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 1, time: -1) }
}

extension Velocity {
    public typealias Value<Scalar> = Tagged<Velocity, Scalar>
}
