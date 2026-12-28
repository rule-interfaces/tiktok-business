public import Form
public import Form_JSON
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts2.Audience {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insight: Insight.Interface, Sendable {
        public protocol Interface {
            func overlap(_ query: TikTokBusinessContracts2.Audience.Insight.Request.OverlapQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Audience.Insight.Reply.Overlap
        }
    }
}

extension TikTokBusinessContracts2.Audience.Insight: HTTP.Interface {}

extension TikTokBusinessContracts2.Audience.Insight.Overlap: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/audience/insight/overlap"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Audience.Insight.Request.OverlapQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Audience.Insight.Reply.Overlap.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Audience.Insight.Reply.Overlap.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Audience.Insight {
    public enum Request {}
}

extension TikTokBusinessContracts2.Audience.Insight.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OverlapQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var benchmarkCustomAudienceId: String
        public var comparisonCustomAudienceIds: JSON.Text<[String]>?

        public init(advertiserId: String, benchmarkCustomAudienceId: String, comparisonCustomAudienceIds: JSON.Text<[String]>? = nil) {
            self.advertiserId = advertiserId
            self.benchmarkCustomAudienceId = benchmarkCustomAudienceId
            self.comparisonCustomAudienceIds = comparisonCustomAudienceIds
        }
    }
}

extension TikTokBusinessContracts2.Audience.Insight {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Audience.Insight.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overlap: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Audience.Insight.Reply.Overlap.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Audience.Insight.Reply.Overlap.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Audience.Insight.Reply.Overlap {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var benchmarkAudience: JSON?
        public var comparisonAudiences: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(benchmarkAudience: JSON? = nil, comparisonAudiences: JSON? = nil, additional: [String: JSON] = [:]) {
            self.benchmarkAudience = benchmarkAudience
            self.comparisonAudiences = comparisonAudiences
            self.additional = additional
        }
    }
}
