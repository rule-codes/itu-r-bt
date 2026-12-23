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
}
