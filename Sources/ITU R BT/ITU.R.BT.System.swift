extension ITU.R.BT {
    public protocol System {
        static var weights: Weights { get }
    }
}

extension ITU.R.BT.System {
    public typealias Code = ITU.R.BT.Code<Self>
    public typealias Color = ITU.R.BT.Color<Self>
    public typealias Depth = ITU.R.BT.Depth
    public typealias Range = ITU.R.BT.Range
    public typealias Signal = ITU.R.BT.Signal<Self>

    public static var kr: Double { Double(weights.red) / Double(weights.total) }

    public static var kb: Double { Double(weights.blue) / Double(weights.total) }
}
