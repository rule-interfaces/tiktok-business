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

extension TikTokBusinessContracts2.Optimizer.Rule {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Result: Result.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.Get
            func list(_ query: TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.List
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result: HTTP.Interface {}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/optimizer/rule/result/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/optimizer/rule/result/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result {
    public enum Request {}
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var resultDetail: JSON.Text<[TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.ResultDetail]>
        public var lang: TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.Lang?

        public init(
            advertiserId: String,
            resultDetail: JSON.Text<[TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.ResultDetail]>,
            lang: TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.Lang? = nil
        ) {
            self.advertiserId = advertiserId
            self.resultDetail = resultDetail
            self.lang = lang
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery.Filtering>?
        public var lang: TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery.Lang?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            filtering: JSON.Text<TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery.Filtering>? = nil,
            lang: TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery.Lang? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.lang = lang
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.Lang {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultDetail: Hashable, Sendable, JSON.Coded {
        public var execId: String
        public var ruleId: String

        public init(execId: String, ruleId: String) {
            self.execId = execId
            self.ruleId = ruleId
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery {
    public enum Lang: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case en = "EN"
        case zh = "ZH"
        case ja = "JA"
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var resultDetails: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(resultDetails: JSON? = nil, additional: [String: JSON] = [:]) {
            self.resultDetails = resultDetails
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery.Lang {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var dataDimension: String?
        public var ruleInfo: [String]?
        public var status: String?
        public var time: [String]?

        public init(action: String? = nil, dataDimension: String? = nil, ruleInfo: [String]? = nil, status: String? = nil, time: [String]? = nil) {
            self.action = action
            self.dataDimension = dataDimension
            self.ruleInfo = ruleInfo
            self.status = status
            self.time = time
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery {
    public enum Lang: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case en = "EN"
        case zh = "ZH"
        case ja = "JA"
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var pageInfo: JSON?
        public var rules: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(pageInfo: JSON? = nil, rules: JSON? = nil, additional: [String: JSON] = [:]) {
            self.pageInfo = pageInfo
            self.rules = rules
            self.additional = additional
        }
    }
}
