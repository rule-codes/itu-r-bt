import ITU_R_BT
import Testing

@Suite struct `ITU.R.BT Tests` {
    @Test func `ITU.R.BT has no cases, so no value of it can be made`() {
        func absurd(_ value: ITU.R.BT) -> Never {}
        _ = absurd
        #expect(MemoryLayout<ITU.R.BT>.size == 0)
    }

    @Test func `importing ITU-R BT also imports ITU-R`() {
        #expect("\(ITU.R.self)" == "R")
    }
}
