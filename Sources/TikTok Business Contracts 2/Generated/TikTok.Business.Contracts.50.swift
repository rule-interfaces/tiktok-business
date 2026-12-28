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

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PangleBlockList: PangleBlockList.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts2.PangleBlockList.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.PangleBlockList.Reply.Get
            func update(_ request: TikTokBusinessContracts2.PangleBlockList.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.PangleBlockList.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.PangleBlockList: HTTP.Interface {}

extension TikTokBusinessContracts2.PangleBlockList.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/pangle_block_list/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.PangleBlockList.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.PangleBlockList.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.PangleBlockList.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.PangleBlockList.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/pangle_block_list/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.PangleBlockList.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.PangleBlockList.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.PangleBlockList.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.PangleBlockList {
    public enum Request {}
}

extension TikTokBusinessContracts2.PangleBlockList.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts2.PangleBlockList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var addAppList: [String]?
        public var clearOldApp: Bool?
        public var deleteAppList: [String]?

        public init(advertiserId: String, addAppList: [String]? = nil, clearOldApp: Bool? = nil, deleteAppList: [String]? = nil) {
            self.advertiserId = advertiserId
            self.addAppList = addAppList
            self.clearOldApp = clearOldApp
            self.deleteAppList = deleteAppList
        }
    }
}

extension TikTokBusinessContracts2.PangleBlockList {
    public enum Reply {}
}

extension TikTokBusinessContracts2.PangleBlockList.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.PangleBlockList.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.PangleBlockList.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.PangleBlockList.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.PangleBlockList.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.PangleBlockList.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.PangleBlockList.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var appList: JSON?
        public var appPackageId: JSON?
        public var modifyTime: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(appList: JSON? = nil, appPackageId: JSON? = nil, modifyTime: JSON? = nil, additional: [String: JSON] = [:]) {
            self.appList = appList
            self.appPackageId = appPackageId
            self.modifyTime = modifyTime
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.PangleBlockList.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var successCount: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(successCount: JSON? = nil, additional: [String: JSON] = [:]) {
            self.successCount = successCount
            self.additional = additional
        }
    }
}
