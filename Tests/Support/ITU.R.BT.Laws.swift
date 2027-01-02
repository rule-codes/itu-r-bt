public import ITU_R_BT

extension ITU.R.BT {

    public enum Laws {}
}

extension ITU.R.BT.Laws {

    public static func luma(leavesGreenAShare system: (some ITU.R.BT.System).Type) -> Bool {
        system.weights.green > 0
    }

    public static func signal<System: ITU.R.BT.System>(returns color: ITU.R.BT.Color<System>) -> Bool {
        let back = ITU.R.BT.Color(ITU.R.BT.Signal(color))
        let bound = 1e-6 * max(1, abs(color.red), abs(color.green), abs(color.blue))
        return abs(back.red - color.red) <= bound
            && abs(back.green - color.green) <= bound
            && abs(back.blue - color.blue) <= bound
    }
}
