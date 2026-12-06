import ITU_R_BT
import Testing

extension ITU.R.BT {
    @Suite
    struct Namespace {
        @Test
        func exists() {
            #expect(ITU.R.BT.self == ITU.R.BT.self)
        }
    }
}
