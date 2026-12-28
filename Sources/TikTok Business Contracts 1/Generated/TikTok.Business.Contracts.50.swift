public import Form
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

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func status(
                _ query: TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Request.StatusQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Reply.Status
        }
    }
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Status: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/brand_safety/partner/authorize/status"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Request.StatusQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Reply.Status.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Reply.Status.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StatusQuery: Hashable, Sendable, Form.Coded {
        public let partner: TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Request.StatusQuery.Partner
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
            self.partner = .zefr
        }

        private init(partner: TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Request.StatusQuery.Partner, advertiserId: String) {
            self.partner = partner
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Reply.Status.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Reply.Status.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Request.StatusQuery.Partner {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Request.StatusQuery {
    public enum Partner: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case zefr = "Zefr"
    }
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Reply.Status {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var status: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(status: JSON? = nil, additional: [String: JSON] = [:]) {
            self.status = status
            self.additional = additional
        }
    }
}
