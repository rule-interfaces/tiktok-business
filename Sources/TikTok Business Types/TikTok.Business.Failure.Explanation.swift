import Coder_Macros
public import JSON
public import JSON_Macros
public import TikTok

extension TikTok.Business.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: Int64
        public var message: String?
        public var requestId: String?
        public var data: JSON?

        public init(code: Int64, message: String? = nil, requestId: String? = nil, data: JSON? = nil) {
            self.code = code
            self.message = message
            self.requestId = requestId
            self.data = data
        }
    }
}
