import ITU_R_BT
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
}
