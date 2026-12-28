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

extension TikTokBusinessContracts2.Dmp.CustomAudience {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apply: Apply.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.CallAsFunction
            func log(
                _ query: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.LogQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.Log
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply: HTTP.Interface {}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/apply"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.CallAsFunction.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.CallAsFunction.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Log: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/dmp/custom_audience/apply/log"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.LogQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.Log.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.Log.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply {
    public enum RequestValues {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var actionMode: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.ActionMode
        public var adgroupIds: [String]
        public var advertiserId: String
        public var customAudienceId: String
        public var usageMode: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.UsageMode?

        public init(
            actionMode: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.ActionMode,
            adgroupIds: [String],
            advertiserId: String,
            customAudienceId: String,
            usageMode: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.UsageMode? = nil
        ) {
            self.actionMode = actionMode
            self.adgroupIds = adgroupIds
            self.advertiserId = advertiserId
            self.customAudienceId = customAudienceId
            self.usageMode = usageMode
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct LogQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var customAudienceIds: JSON.Text<[String]>
        public var page: Int32?
        public var pageSize: Int32?
        public var timezone: String?

        public init(advertiserId: String, customAudienceIds: JSON.Text<[String]>, page: Int32? = nil, pageSize: Int32? = nil, timezone: String? = nil) {
            self.advertiserId = advertiserId
            self.customAudienceIds = customAudienceIds
            self.page = page
            self.pageSize = pageSize
            self.timezone = timezone
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: JSON? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.Log.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.Log.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.ActionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Apply": .apply
            case "Disconnect": .disconnect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apply: "Apply"
        case .disconnect: "Disconnect"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.UsageMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Include": .include
            case "Exclude": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "Include"
        case .exclude: "Exclude"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction {
    public enum ActionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apply
        case disconnect
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction {
    public enum UsageMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.Log {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var list: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(advertiserId: JSON? = nil, list: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.advertiserId = advertiserId
            self.list = list
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}
