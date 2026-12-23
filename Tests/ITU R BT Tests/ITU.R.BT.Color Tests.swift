import ITU_R_BT
import Testing

@Suite struct `ITU.R.BT.Color Tests` {
    enum Tenths: ITU.R.BT.System {
        static let weights = ITU.R.BT.Weights(red: 3, green: 6, blue: 1)
    }

    @Test func `the colour of a colour's signal is that colour`() {
        for red in 0...4 {
            for green in 0...4 {
                for blue in 0...4 {
                    let color = Tenths.Color(red: Double(red) / 4, green: Double(green) / 4, blue: Double(blue) / 4)
                    let back = Tenths.Color(Tenths.Signal(color))
                    #expect(abs(back.red - color.red) < 1e-12)
                    #expect(abs(back.green - color.green) < 1e-12)
                    #expect(abs(back.blue - color.blue) < 1e-12)
                }
            }
        }
    }

    @Test func `a signal without colour difference is grey`() {
        let grey = Tenths.Color(Tenths.Signal(luma: 0.5, blue: 0, red: 0))
        #expect(grey.red == 0.5 && grey.blue == 0.5)
        #expect(abs(grey.green - 0.5) < 1e-12)
    }
}
