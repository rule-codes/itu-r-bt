extension ITU.R.BT {
    @frozen public enum Depth: Hashable {
        case eight
        case ten
    }
}

extension ITU.R.BT.Depth {
    var step: Double {
        switch self {
        case .eight: 1
        case .ten: 4
        }
    }

    var top: Double { 256 * step - 1 }
}
