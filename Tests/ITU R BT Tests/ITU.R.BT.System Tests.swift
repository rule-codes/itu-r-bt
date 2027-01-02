import ITU_R_BT_Test_Support
import Testing

@Suite struct `ITU.R.BT.System Tests` {
    enum Eighths: ITU.R.BT.System {
        static let weights = ITU.R.BT.Weights(red: 2, green: 5, blue: 1)
    }

    @Test func `a system's weights give its kr and kb as shares of their total`() {
        #expect(Eighths.weights == .init(red: 2, green: 5, blue: 1))
        #expect(Eighths.weights.total == 8)
        #expect(Eighths.kr == 0.25)
        #expect(Eighths.kb == 0.125)
    }

    enum Largest: ITU.R.BT.System {
        static let weights = ITU.R.BT.Weights(red: .max, green: .max, blue: .max)
    }

    @Test func `the largest weights have a total, and each is a third of it`() {
        #expect(Largest.weights.total == 3 * UInt64(UInt32.max))
        #expect(Largest.kr == 1.0 / 3)
        #expect(Largest.kb == 1.0 / 3)
    }

    @Test func `a system keeps the laws of ITU R BT, whatever its weights`() {
        #expect(ITU.R.BT.Laws.luma(leavesGreenAShare: Eighths.self))
        #expect(ITU.R.BT.Laws.luma(leavesGreenAShare: Largest.self))
        for (red, green, blue) in [(0.0, 0.0, 0.0), (1, 0, 0), (0, 1, 0), (0, 0, 1), (0.25, 0.5, 0.75), (1, 1, 1)] {
            #expect(ITU.R.BT.Laws.signal(returns: ITU.R.BT.Color<Eighths>(red: red, green: green, blue: blue)))
            #expect(ITU.R.BT.Laws.signal(returns: ITU.R.BT.Color<Largest>(red: red, green: green, blue: blue)))
        }
    }
}
