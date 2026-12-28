import Coder_Macros
import JSON
import JSON_Macros
import TikTok

extension TikTok.Business.Failure {
    @Coded(nulls: .omitted)
    struct Outcome: JSON.Coded, Hashable, Sendable {
        var code: Int64?
    }
}
