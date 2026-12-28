public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts3.SmartPlus.Ad {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaterialStatus: MaterialStatus.Interface, Sendable {
        public protocol Interface {
            func update(
                _ request: TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request.Update
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Reply.Update
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus: HTTP.Interface {}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/ad/material_status/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus {
    public enum Request {}
}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var adMaterialIds: [String]
        public var advertiserId: String
        public var operationStatus: TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request.Update.OperationStatus
        public var smartPlusAdId: String

        public init(adMaterialIds: [String], advertiserId: String, operationStatus: TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request.Update.OperationStatus, smartPlusAdId: String) {
            self.adMaterialIds = adMaterialIds
            self.advertiserId = advertiserId
            self.operationStatus = operationStatus
            self.smartPlusAdId = smartPlusAdId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus {
    public enum Reply {}
}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request.Update.OperationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENABLE": .enable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enable: "ENABLE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request.Update {
    public enum OperationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enable
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var adMaterialIds: JSON?
        public var operationStatus: JSON?
        public var smartPlusAdId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(adMaterialIds: JSON? = nil, operationStatus: JSON? = nil, smartPlusAdId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.adMaterialIds = adMaterialIds
            self.operationStatus = operationStatus
            self.smartPlusAdId = smartPlusAdId
            self.additional = additional
        }
    }
}
