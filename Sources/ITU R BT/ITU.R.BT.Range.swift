extension ITU.R.BT {
    @frozen public enum Range: Hashable {
        case narrow
        case full
    }
}

extension ITU.R.BT.Range {
    func luma(_ depth: ITU.R.BT.Depth) -> (scale: Double, zero: Double) {
        switch self {
        case .narrow: (219 * depth.step, 16 * depth.step)
        case .full: (depth.top, 0)
        }
    }

    func chroma(_ depth: ITU.R.BT.Depth) -> (scale: Double, zero: Double) {
        switch self {
        case .narrow: (224 * depth.step, 128 * depth.step)
        case .full: (depth.top, 128 * depth.step)
        }
    }
}
