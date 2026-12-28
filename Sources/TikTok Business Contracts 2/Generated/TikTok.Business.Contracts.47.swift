public import Form
import Form_Decimal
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
public import JSON_Decimal
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts2.Optimizer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rule: Rule.Interface, Sendable {
        public protocol Interface {
            var result: TikTokBusinessContracts2.Optimizer.Rule.Result { get }
            func batchBind(_ request: TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.BatchBind
            func create(_ request: TikTokBusinessContracts2.Optimizer.Rule.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.Create
            func get(_ query: TikTokBusinessContracts2.Optimizer.Rule.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.Get
            func list(_ query: TikTokBusinessContracts2.Optimizer.Rule.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.List
            func update(_ request: TikTokBusinessContracts2.Optimizer.Rule.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule: HTTP.Interface {}

extension TikTokBusinessContracts2.Optimizer.Rule.BatchBind: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/optimizer/rule/batch_bind"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Optimizer.Rule.Reply.BatchBind.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Optimizer.Rule.Reply.BatchBind.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/optimizer/rule/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Optimizer.Rule.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Optimizer.Rule.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Optimizer.Rule.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/optimizer/rule/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Optimizer.Rule.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Optimizer.Rule.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Optimizer.Rule.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/optimizer/rule/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Optimizer.Rule.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Optimizer.Rule.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Optimizer.Rule.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/optimizer/rule/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Optimizer.Rule.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Optimizer.Rule.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Optimizer.Rule.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule {
    public enum Request {}
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchBind: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var bindInfo: [TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo]
        public var lang: String?

        public init(advertiserId: String, bindInfo: [TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo], lang: String? = nil) {
            self.advertiserId = advertiserId
            self.bindInfo = bindInfo
            self.lang = lang
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var rules: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules]
        public var lang: String?

        public init(advertiserId: String, rules: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules], lang: String? = nil) {
            self.advertiserId = advertiserId
            self.rules = rules
            self.lang = lang
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var ruleIds: JSON.Text<[String]>

        public init(advertiserId: String, ruleIds: JSON.Text<[String]>) {
            self.advertiserId = advertiserId
            self.ruleIds = ruleIds
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts2.Optimizer.Rule.Request.ListQuery.Filtering>?
        public var tzone: String?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            filtering: JSON.Text<TikTokBusinessContracts2.Optimizer.Rule.Request.ListQuery.Filtering>? = nil,
            tzone: String? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.tzone = tzone
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var rules: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules]
        public var lang: String?

        public init(advertiserId: String, rules: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules], lang: String? = nil) {
            self.advertiserId = advertiserId
            self.rules = rules
            self.lang = lang
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Optimizer.Rule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchBind: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Optimizer.Rule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Optimizer.Rule.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Optimizer.Rule.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Optimizer.Rule.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Optimizer.Rule.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Optimizer.Rule.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Optimizer.Rule.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Optimizer.Rule.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Optimizer.Rule.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo.BindType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIND": .bind
            case "UNBIND": .unbind
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bind: "BIND"
        case .unbind: "UNBIND"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo.Dimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD": .ad
            case "ADGROUP": .adgroup
            case "CAMPAIGN": .campaign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ad: "AD"
        case .adgroup: "ADGROUP"
        case .campaign: "CAMPAIGN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo {
    public enum BindType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bind
        case unbind
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ad
        case adgroup
        case campaign
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BindInfo: Hashable, Sendable, JSON.Coded {
        public var bindType: TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo.BindType
        public var dimension: TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo.Dimension
        public var dimensionIds: [String]
        public var ruleId: String

        public init(
            bindType: TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo.BindType,
            dimension: TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo.Dimension,
            dimensionIds: [String],
            ruleId: String
        ) {
            self.bindType = bindType
            self.dimension = dimension
            self.dimensionIds = dimensionIds
            self.ruleId = ruleId
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADJUST_TO": .adjustTo
            case "DECREASE": .decrease
            case "DEFAULT": .`default`
            case "INCREASE": .increase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustTo: "ADJUST_TO"
        case .decrease: "DECREASE"
        case .`default`: "DEFAULT"
        case .increase: "INCREASE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo.CustomFrequencyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "N_DAY_Y_TIMES": .nDayYTimes
            case "N_HOUR_Y_TIMES": .nHourYTimes
            case "N_MINTUE_Y_TIMES": .nMintueYTimes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nDayYTimes: "N_DAY_Y_TIMES"
        case .nHourYTimes: "N_HOUR_Y_TIMES"
        case .nMintueYTimes: "N_MINTUE_Y_TIMES"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "ONCE_IN_1_W": .onceIn1W
            case "ONCE_IN_24_H": .onceIn24H
            case "ONCE_IN_48_H": .onceIn48H
            case "ONLY_ONCE": .onlyOnce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .onceIn1W: "ONCE_IN_1_W"
        case .onceIn24H: "ONCE_IN_24_H"
        case .onceIn48H: "ONCE_IN_48_H"
        case .onlyOnce: "ONLY_ONCE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo {
    public enum CustomFrequencyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nDayYTimes
        case nHourYTimes
        case nMintueYTimes
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case onceIn1W
        case onceIn24H
        case onceIn48H
        case onlyOnce
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BID": .bid
            case "DAILY_BUDGET": .dailyBudget
            case "LIFETIME_BUDGET": .lifetimeBudget
            case "MESSAGE": .message
            case "TURN_OFF": .turnOff
            case "TURN_ON": .turnOn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bid: "BID"
        case .dailyBudget: "DAILY_BUDGET"
        case .lifetimeBudget: "LIFETIME_BUDGET"
        case .message: "MESSAGE"
        case .turnOff: "TURN_OFF"
        case .turnOn: "TURN_ON"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXACT": .exact
            case "PERCENT": .percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "EXACT"
        case .percent: "PERCENT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustTo
        case decrease
        case `default`
        case increase
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrequencyInfo: Hashable, Sendable, JSON.Coded {
        public var type: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo.TypeValue
        public var count: Int64?
        public var customFrequencyType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo.CustomFrequencyType?
        public var time: Int64?

        public init(
            type: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo.TypeValue,
            count: Int64? = nil,
            customFrequencyType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo.CustomFrequencyType? = nil,
            time: Int64? = nil
        ) {
            self.type = type
            self.count = count
            self.customFrequencyType = customFrequencyType
            self.time = time
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bid
        case dailyBudget
        case lifetimeBudget
        case message
        case turnOff
        case turnOn
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var limit: JSON.Decimal?
        public var useLimit: Bool?
        public var value: JSON.Decimal?

        public init(limit: JSON.Decimal? = nil, useLimit: Bool? = nil, value: JSON.Decimal? = nil) {
            self.limit = limit
            self.useLimit = useLimit
            self.value = value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case percent
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.BindType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIND": .bind
            case "UNBIND": .unbind
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bind: "BIND"
        case .unbind: "UNBIND"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.Dimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD": .ad
            case "ADGROUP": .adgroup
            case "CAMPAIGN": .campaign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ad: "AD"
        case .adgroup: "ADGROUP"
        case .campaign: "CAMPAIGN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.PreConditionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_ACTIVE_AD": .allActiveAd
            case "ALL_ACTIVE_AD_GROUP": .allActiveAdGroup
            case "ALL_ACTIVE_AD_GROUP_UNDER_SELECTED": .allActiveAdGroupUnderSelected
            case "ALL_ACTIVE_AD_UNDER_SELECTED": .allActiveAdUnderSelected
            case "ALL_ACTIVE_CAMPAIGN": .allActiveCampaign
            case "ALL_INACTIVE_AD": .allInactiveAd
            case "ALL_INACTIVE_AD_GROUP": .allInactiveAdGroup
            case "ALL_INACTIVE_AD_GROUP_UNDER_SELECTED": .allInactiveAdGroupUnderSelected
            case "ALL_INACTIVE_AD_UNDER_SELECTED": .allInactiveAdUnderSelected
            case "ALL_INACTIVE_CAMPAIGN": .allInactiveCampaign
            case "SELECTED": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allActiveAd: "ALL_ACTIVE_AD"
        case .allActiveAdGroup: "ALL_ACTIVE_AD_GROUP"
        case .allActiveAdGroupUnderSelected: "ALL_ACTIVE_AD_GROUP_UNDER_SELECTED"
        case .allActiveAdUnderSelected: "ALL_ACTIVE_AD_UNDER_SELECTED"
        case .allActiveCampaign: "ALL_ACTIVE_CAMPAIGN"
        case .allInactiveAd: "ALL_INACTIVE_AD"
        case .allInactiveAdGroup: "ALL_INACTIVE_AD_GROUP"
        case .allInactiveAdGroupUnderSelected: "ALL_INACTIVE_AD_GROUP_UNDER_SELECTED"
        case .allInactiveAdUnderSelected: "ALL_INACTIVE_AD_UNDER_SELECTED"
        case .allInactiveCampaign: "ALL_INACTIVE_CAMPAIGN"
        case .selected: "SELECTED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects {
    public enum BindType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bind
        case unbind
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ad
        case adgroup
        case campaign
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects {
    public enum PreConditionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allActiveAd
        case allActiveAdGroup
        case allActiveAdGroupUnderSelected
        case allActiveAdUnderSelected
        case allActiveCampaign
        case allInactiveAd
        case allInactiveAdGroup
        case allInactiveAdGroupUnderSelected
        case allInactiveAdUnderSelected
        case allInactiveCampaign
        case selected
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_OBJECTS": .allObjects
            case "DEFAULT": .`default`
            case "OF_EACH_OBJECT": .ofEachObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allObjects: "ALL_OBJECTS"
        case .`default`: "DEFAULT"
        case .ofEachObject: "OF_EACH_OBJECT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BETWEEN": .between
            case "CONTAINS": .contains
            case "DEFAULT": .`default`
            case "END_WITH": .endWith
            case "GT": .gt
            case "LT": .lt
            case "MATCH": .match
            case "NOT_CONTAINS": .notContains
            case "START_WITH": .startWith
            case "STRING_EQUAL": .stringEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .between: "BETWEEN"
        case .contains: "CONTAINS"
        case .`default`: "DEFAULT"
        case .endWith: "END_WITH"
        case .gt: "GT"
        case .lt: "LT"
        case .match: "MATCH"
        case .notContains: "NOT_CONTAINS"
        case .startWith: "START_WITH"
        case .stringEqual: "STRING_EQUAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.RangeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "LAST_HOUR": .lastHour
            case "LIFETIME": .lifetime
            case "PAST_FIVE_DAYS": .pastFiveDays
            case "PAST_SEVEN_DAYS": .pastSevenDays
            case "PAST_THREE_DAYS": .pastThreeDays
            case "TODAY": .today
            case "YESTERDAY": .yesterday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .lastHour: "LAST_HOUR"
        case .lifetime: "LIFETIME"
        case .pastFiveDays: "PAST_FIVE_DAYS"
        case .pastSevenDays: "PAST_SEVEN_DAYS"
        case .pastThreeDays: "PAST_THREE_DAYS"
        case .today: "TODAY"
        case .yesterday: "YESTERDAY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BID_STRATEGY": .bidStrategy
            case "CLICK": .click
            case "CONVERSION": .conversion
            case "CONVERSION_SKAN": .conversionSkan
            case "COST": .cost
            case "COST_PER_RESULT": .costPerResult
            case "CPA": .cpa
            case "CPC": .cpc
            case "CPM": .cpm
            case "CTR": .ctr
            case "CVR": .cvr
            case "CVR_IMPRESSION": .cvrImpression
            case "CVR_SKAN": .cvrSkan
            case "DAILY_BUDGET_SPENDING_RATE": .dailyBudgetSpendingRate
            case "DAYS_SINCE_CREATION": .daysSinceCreation
            case "IMPRESSION": .impression
            case "LIFETIME_BUDGET_SPENDING_RATE": .lifetimeBudgetSpendingRate
            case "NAME": .name
            case "NOT_REAL_TIME_CONVERSION": .notRealTimeConversion
            case "NOT_REAL_TIME_CPA": .notRealTimeCpa
            case "NOT_REAL_TIME_CVR": .notRealTimeCvr
            case "NO_CONDITION": .noCondition
            case "OBJECTIVE": .objective
            case "OPTIMIZATION_GOAL": .optimizationGoal
            case "REAL_TIME_CVR_IMPRESSION": .realTimeCvrImpression
            case "RESULT": .result
            case "RESULT_RATE": .resultRate
            case "ROAS_COMPLETE_PAYMENT": .roasCompletePayment
            case "ROAS_IMPRESSION_ADS": .roasImpressionAds
            case "ROAS_PURCHASE": .roasPurchase
            case "ROAS_PURCHASES_ONSITE": .roasPurchasesOnsite
            case "ROAS_PURCHASE_SKAN": .roasPurchaseSkan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bidStrategy: "BID_STRATEGY"
        case .click: "CLICK"
        case .conversion: "CONVERSION"
        case .conversionSkan: "CONVERSION_SKAN"
        case .cost: "COST"
        case .costPerResult: "COST_PER_RESULT"
        case .cpa: "CPA"
        case .cpc: "CPC"
        case .cpm: "CPM"
        case .ctr: "CTR"
        case .cvr: "CVR"
        case .cvrImpression: "CVR_IMPRESSION"
        case .cvrSkan: "CVR_SKAN"
        case .dailyBudgetSpendingRate: "DAILY_BUDGET_SPENDING_RATE"
        case .daysSinceCreation: "DAYS_SINCE_CREATION"
        case .impression: "IMPRESSION"
        case .lifetimeBudgetSpendingRate: "LIFETIME_BUDGET_SPENDING_RATE"
        case .name: "NAME"
        case .notRealTimeConversion: "NOT_REAL_TIME_CONVERSION"
        case .notRealTimeCpa: "NOT_REAL_TIME_CPA"
        case .notRealTimeCvr: "NOT_REAL_TIME_CVR"
        case .noCondition: "NO_CONDITION"
        case .objective: "OBJECTIVE"
        case .optimizationGoal: "OPTIMIZATION_GOAL"
        case .realTimeCvrImpression: "REAL_TIME_CVR_IMPRESSION"
        case .result: "RESULT"
        case .resultRate: "RESULT_RATE"
        case .roasCompletePayment: "ROAS_COMPLETE_PAYMENT"
        case .roasImpressionAds: "ROAS_IMPRESSION_ADS"
        case .roasPurchase: "ROAS_PURCHASE"
        case .roasPurchasesOnsite: "ROAS_PURCHASES_ONSITE"
        case .roasPurchaseSkan: "ROAS_PURCHASE_SKAN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allObjects
        case `default`
        case ofEachObject
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case between
        case contains
        case `default`
        case endWith
        case gt
        case lt
        case match
        case notContains
        case startWith
        case stringEqual
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions {
    public enum RangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case lastHour
        case lifetime
        case pastFiveDays
        case pastSevenDays
        case pastThreeDays
        case today
        case yesterday
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bidStrategy
        case click
        case conversion
        case conversionSkan
        case cost
        case costPerResult
        case cpa
        case cpc
        case cpm
        case ctr
        case cvr
        case cvrImpression
        case cvrSkan
        case dailyBudgetSpendingRate
        case daysSinceCreation
        case impression
        case lifetimeBudgetSpendingRate
        case name
        case notRealTimeConversion
        case notRealTimeCpa
        case notRealTimeCvr
        case noCondition
        case objective
        case optimizationGoal
        case realTimeCvrImpression
        case result
        case resultRate
        case roasCompletePayment
        case roasImpressionAds
        case roasPurchase
        case roasPurchasesOnsite
        case roasPurchaseSkan
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting.MuteOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MUTE": .mute
            case "UNMUTE": .unmute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mute: "MUTE"
        case .unmute: "UNMUTE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting.NotificationPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVERY_TIME": .everyTime
            case "TIME_SCHEDULE": .timeSchedule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .everyTime: "EVERY_TIME"
        case .timeSchedule: "TIME_SCHEDULE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting {
    public enum MuteOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mute
        case unmute
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting {
    public enum NotificationPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case everyTime
        case timeSchedule
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.NotificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY_CHANGES": .anyChanges
            case "NOT_NOTIFICATION": .notNotification
            case "TASK_FINISH": .taskFinish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyChanges: "ANY_CHANGES"
        case .notNotification: "NOT_NOTIFICATION"
        case .taskFinish: "TASK_FINISH"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSetting: Hashable, Sendable, JSON.Coded {
        public var emailExecTime: [String]?
        public var muteOption: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting.MuteOption?
        public var noResultNotification: Bool?
        public var notificationPeriod: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting.NotificationPeriod?

        public init(
            emailExecTime: [String]? = nil,
            muteOption: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting.MuteOption? = nil,
            noResultNotification: Bool? = nil,
            notificationPeriod: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting.NotificationPeriod? = nil
        ) {
            self.emailExecTime = emailExecTime
            self.muteOption = muteOption
            self.noResultNotification = noResultNotification
            self.notificationPeriod = notificationPeriod
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification {
    public enum NotificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyChanges
        case notNotification
        case taskFinish
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.ExecTimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "HALF_HOUR_IN_SPECIFIC_TIME_PERIOD": .halfHourInSpecificTimePeriod
            case "PER_HALF_HOUR": .perHalfHour
            case "SPECIFIC_TIME_ACCURATE_ONCE": .specificTimeAccurateOnce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .halfHourInSpecificTimePeriod: "HALF_HOUR_IN_SPECIFIC_TIME_PERIOD"
        case .perHalfHour: "PER_HALF_HOUR"
        case .specificTimeAccurateOnce: "SPECIFIC_TIME_ACCURATE_ONCE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.TimePeriodInfo.DateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "MONTH": .month
            case "WEEK": .week
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .month: "MONTH"
        case .week: "WEEK"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.TimePeriodInfo {
    public enum DateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case week
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo {
    public enum ExecTimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case halfHourInSpecificTimePeriod
        case perHalfHour
        case specificTimeAccurateOnce
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimePeriodInfo: Hashable, Sendable, JSON.Coded {
        public var dateType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.TimePeriodInfo.DateType
        public var endTime: String
        public var num: [Int64]
        public var startTime: String

        public init(dateType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.TimePeriodInfo.DateType, endTime: String, num: [Int64], startTime: String) {
            self.dateType = dateType
            self.endTime = endTime
            self.num = num
            self.startTime = startTime
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var subjectType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.SubjectType
        public var actionType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.ActionType?
        public var frequencyInfo: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo?
        public var value: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.Value?
        public var valueType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.ValueType?

        public init(
            subjectType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.SubjectType,
            actionType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.ActionType? = nil,
            frequencyInfo: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.FrequencyInfo? = nil,
            value: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.Value? = nil,
            valueType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions.ValueType? = nil
        ) {
            self.subjectType = subjectType
            self.actionType = actionType
            self.frequencyInfo = frequencyInfo
            self.value = value
            self.valueType = valueType
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyObjects: Hashable, Sendable, JSON.Coded {
        public var dimension: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.Dimension
        public var preConditionType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.PreConditionType
        public var bindType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.BindType?
        public var dimensionIds: [String]?

        public init(
            dimension: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.Dimension,
            preConditionType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.PreConditionType,
            bindType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects.BindType? = nil,
            dimensionIds: [String]? = nil
        ) {
            self.dimension = dimension
            self.preConditionType = preConditionType
            self.bindType = bindType
            self.dimensionIds = dimensionIds
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var subjectType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.SubjectType
        public var calculationType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.CalculationType?
        public var matchType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.MatchType?
        public var rangeType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.RangeType?
        public var values: [String]?

        public init(
            subjectType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.SubjectType,
            calculationType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.CalculationType? = nil,
            matchType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.MatchType? = nil,
            rangeType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions.RangeType? = nil,
            values: [String]? = nil
        ) {
            self.subjectType = subjectType
            self.calculationType = calculationType
            self.matchType = matchType
            self.rangeType = rangeType
            self.values = values
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var notificationType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.NotificationType
        public var emailSetting: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting?

        public init(
            notificationType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.NotificationType,
            emailSetting: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification.EmailSetting? = nil
        ) {
            self.notificationType = notificationType
            self.emailSetting = emailSetting
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleExecInfo: Hashable, Sendable, JSON.Coded {
        public var execTimeType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.ExecTimeType
        public var execTime: String?
        public var timePeriodInfo: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.TimePeriodInfo]?

        public init(
            execTimeType: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.ExecTimeType,
            execTime: String? = nil,
            timePeriodInfo: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo.TimePeriodInfo]? = nil
        ) {
            self.execTimeType = execTimeType
            self.execTime = execTime
            self.timePeriodInfo = timePeriodInfo
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var actions: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions]
        public var applyObjects: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects]
        public var conditions: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions]
        public var name: String
        public var notification: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification
        public var ruleExecInfo: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo
        public var tzone: String?

        public init(
            actions: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Actions],
            applyObjects: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.ApplyObjects],
            conditions: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Conditions],
            name: String,
            notification: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.Notification,
            ruleExecInfo: TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules.RuleExecInfo,
            tzone: String? = nil
        ) {
            self.actions = actions
            self.applyObjects = applyObjects
            self.conditions = conditions
            self.name = name
            self.notification = notification
            self.ruleExecInfo = ruleExecInfo
            self.tzone = tzone
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var ruleIds: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(ruleIds: JSON? = nil, additional: [String: JSON] = [:]) {
            self.ruleIds = ruleIds
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Reply.Get {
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

extension TikTokBusinessContracts2.Optimizer.Rule.Request.ListQuery {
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

extension TikTokBusinessContracts2.Optimizer.Rule.Reply.List {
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

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADJUST_TO": .adjustTo
            case "DECREASE": .decrease
            case "DEFAULT": .`default`
            case "INCREASE": .increase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustTo: "ADJUST_TO"
        case .decrease: "DECREASE"
        case .`default`: "DEFAULT"
        case .increase: "INCREASE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo.CustomFrequencyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "N_DAY_Y_TIMES": .nDayYTimes
            case "N_HOUR_Y_TIMES": .nHourYTimes
            case "N_MINTUE_Y_TIMES": .nMintueYTimes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nDayYTimes: "N_DAY_Y_TIMES"
        case .nHourYTimes: "N_HOUR_Y_TIMES"
        case .nMintueYTimes: "N_MINTUE_Y_TIMES"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "ONCE_IN_1_W": .onceIn1W
            case "ONCE_IN_24_H": .onceIn24H
            case "ONCE_IN_48_H": .onceIn48H
            case "ONLY_ONCE": .onlyOnce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .onceIn1W: "ONCE_IN_1_W"
        case .onceIn24H: "ONCE_IN_24_H"
        case .onceIn48H: "ONCE_IN_48_H"
        case .onlyOnce: "ONLY_ONCE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo {
    public enum CustomFrequencyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nDayYTimes
        case nHourYTimes
        case nMintueYTimes
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case onceIn1W
        case onceIn24H
        case onceIn48H
        case onlyOnce
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BID": .bid
            case "DAILY_BUDGET": .dailyBudget
            case "LIFETIME_BUDGET": .lifetimeBudget
            case "MESSAGE": .message
            case "TURN_OFF": .turnOff
            case "TURN_ON": .turnOn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bid: "BID"
        case .dailyBudget: "DAILY_BUDGET"
        case .lifetimeBudget: "LIFETIME_BUDGET"
        case .message: "MESSAGE"
        case .turnOff: "TURN_OFF"
        case .turnOn: "TURN_ON"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXACT": .exact
            case "PERCENT": .percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "EXACT"
        case .percent: "PERCENT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustTo
        case decrease
        case `default`
        case increase
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrequencyInfo: Hashable, Sendable, JSON.Coded {
        public var type: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo.TypeValue
        public var count: Int64?
        public var customFrequencyType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo.CustomFrequencyType?
        public var time: Int64?

        public init(
            type: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo.TypeValue,
            count: Int64? = nil,
            customFrequencyType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo.CustomFrequencyType? = nil,
            time: Int64? = nil
        ) {
            self.type = type
            self.count = count
            self.customFrequencyType = customFrequencyType
            self.time = time
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bid
        case dailyBudget
        case lifetimeBudget
        case message
        case turnOff
        case turnOn
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var limit: JSON.Decimal?
        public var useLimit: Bool?
        public var value: JSON.Decimal?

        public init(limit: JSON.Decimal? = nil, useLimit: Bool? = nil, value: JSON.Decimal? = nil) {
            self.limit = limit
            self.useLimit = useLimit
            self.value = value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case percent
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.BindType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIND": .bind
            case "UNBIND": .unbind
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bind: "BIND"
        case .unbind: "UNBIND"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.Dimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD": .ad
            case "ADGROUP": .adgroup
            case "CAMPAIGN": .campaign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ad: "AD"
        case .adgroup: "ADGROUP"
        case .campaign: "CAMPAIGN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.PreConditionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_ACTIVE_AD": .allActiveAd
            case "ALL_ACTIVE_AD_GROUP": .allActiveAdGroup
            case "ALL_ACTIVE_AD_GROUP_UNDER_SELECTED": .allActiveAdGroupUnderSelected
            case "ALL_ACTIVE_AD_UNDER_SELECTED": .allActiveAdUnderSelected
            case "ALL_ACTIVE_CAMPAIGN": .allActiveCampaign
            case "ALL_INACTIVE_AD": .allInactiveAd
            case "ALL_INACTIVE_AD_GROUP": .allInactiveAdGroup
            case "ALL_INACTIVE_AD_GROUP_UNDER_SELECTED": .allInactiveAdGroupUnderSelected
            case "ALL_INACTIVE_AD_UNDER_SELECTED": .allInactiveAdUnderSelected
            case "ALL_INACTIVE_CAMPAIGN": .allInactiveCampaign
            case "SELECTED": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allActiveAd: "ALL_ACTIVE_AD"
        case .allActiveAdGroup: "ALL_ACTIVE_AD_GROUP"
        case .allActiveAdGroupUnderSelected: "ALL_ACTIVE_AD_GROUP_UNDER_SELECTED"
        case .allActiveAdUnderSelected: "ALL_ACTIVE_AD_UNDER_SELECTED"
        case .allActiveCampaign: "ALL_ACTIVE_CAMPAIGN"
        case .allInactiveAd: "ALL_INACTIVE_AD"
        case .allInactiveAdGroup: "ALL_INACTIVE_AD_GROUP"
        case .allInactiveAdGroupUnderSelected: "ALL_INACTIVE_AD_GROUP_UNDER_SELECTED"
        case .allInactiveAdUnderSelected: "ALL_INACTIVE_AD_UNDER_SELECTED"
        case .allInactiveCampaign: "ALL_INACTIVE_CAMPAIGN"
        case .selected: "SELECTED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects {
    public enum BindType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bind
        case unbind
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ad
        case adgroup
        case campaign
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects {
    public enum PreConditionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allActiveAd
        case allActiveAdGroup
        case allActiveAdGroupUnderSelected
        case allActiveAdUnderSelected
        case allActiveCampaign
        case allInactiveAd
        case allInactiveAdGroup
        case allInactiveAdGroupUnderSelected
        case allInactiveAdUnderSelected
        case allInactiveCampaign
        case selected
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_OBJECTS": .allObjects
            case "DEFAULT": .`default`
            case "OF_EACH_OBJECT": .ofEachObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allObjects: "ALL_OBJECTS"
        case .`default`: "DEFAULT"
        case .ofEachObject: "OF_EACH_OBJECT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BETWEEN": .between
            case "CONTAINS": .contains
            case "DEFAULT": .`default`
            case "END_WITH": .endWith
            case "GT": .gt
            case "LT": .lt
            case "MATCH": .match
            case "NOT_CONTAINS": .notContains
            case "START_WITH": .startWith
            case "STRING_EQUAL": .stringEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .between: "BETWEEN"
        case .contains: "CONTAINS"
        case .`default`: "DEFAULT"
        case .endWith: "END_WITH"
        case .gt: "GT"
        case .lt: "LT"
        case .match: "MATCH"
        case .notContains: "NOT_CONTAINS"
        case .startWith: "START_WITH"
        case .stringEqual: "STRING_EQUAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.RangeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "LAST_HOUR": .lastHour
            case "LIFETIME": .lifetime
            case "PAST_FIVE_DAYS": .pastFiveDays
            case "PAST_SEVEN_DAYS": .pastSevenDays
            case "PAST_THREE_DAYS": .pastThreeDays
            case "TODAY": .today
            case "YESTERDAY": .yesterday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .lastHour: "LAST_HOUR"
        case .lifetime: "LIFETIME"
        case .pastFiveDays: "PAST_FIVE_DAYS"
        case .pastSevenDays: "PAST_SEVEN_DAYS"
        case .pastThreeDays: "PAST_THREE_DAYS"
        case .today: "TODAY"
        case .yesterday: "YESTERDAY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BID_STRATEGY": .bidStrategy
            case "CLICK": .click
            case "CONVERSION": .conversion
            case "CONVERSION_SKAN": .conversionSkan
            case "COST": .cost
            case "COST_PER_RESULT": .costPerResult
            case "CPA": .cpa
            case "CPC": .cpc
            case "CPM": .cpm
            case "CTR": .ctr
            case "CVR": .cvr
            case "CVR_IMPRESSION": .cvrImpression
            case "CVR_SKAN": .cvrSkan
            case "DAILY_BUDGET_SPENDING_RATE": .dailyBudgetSpendingRate
            case "DAYS_SINCE_CREATION": .daysSinceCreation
            case "IMPRESSION": .impression
            case "LIFETIME_BUDGET_SPENDING_RATE": .lifetimeBudgetSpendingRate
            case "NAME": .name
            case "NOT_REAL_TIME_CONVERSION": .notRealTimeConversion
            case "NOT_REAL_TIME_CPA": .notRealTimeCpa
            case "NOT_REAL_TIME_CVR": .notRealTimeCvr
            case "NO_CONDITION": .noCondition
            case "OBJECTIVE": .objective
            case "OPTIMIZATION_GOAL": .optimizationGoal
            case "REAL_TIME_CVR_IMPRESSION": .realTimeCvrImpression
            case "RESULT": .result
            case "RESULT_RATE": .resultRate
            case "ROAS_COMPLETE_PAYMENT": .roasCompletePayment
            case "ROAS_IMPRESSION_ADS": .roasImpressionAds
            case "ROAS_PURCHASE": .roasPurchase
            case "ROAS_PURCHASES_ONSITE": .roasPurchasesOnsite
            case "ROAS_PURCHASE_SKAN": .roasPurchaseSkan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bidStrategy: "BID_STRATEGY"
        case .click: "CLICK"
        case .conversion: "CONVERSION"
        case .conversionSkan: "CONVERSION_SKAN"
        case .cost: "COST"
        case .costPerResult: "COST_PER_RESULT"
        case .cpa: "CPA"
        case .cpc: "CPC"
        case .cpm: "CPM"
        case .ctr: "CTR"
        case .cvr: "CVR"
        case .cvrImpression: "CVR_IMPRESSION"
        case .cvrSkan: "CVR_SKAN"
        case .dailyBudgetSpendingRate: "DAILY_BUDGET_SPENDING_RATE"
        case .daysSinceCreation: "DAYS_SINCE_CREATION"
        case .impression: "IMPRESSION"
        case .lifetimeBudgetSpendingRate: "LIFETIME_BUDGET_SPENDING_RATE"
        case .name: "NAME"
        case .notRealTimeConversion: "NOT_REAL_TIME_CONVERSION"
        case .notRealTimeCpa: "NOT_REAL_TIME_CPA"
        case .notRealTimeCvr: "NOT_REAL_TIME_CVR"
        case .noCondition: "NO_CONDITION"
        case .objective: "OBJECTIVE"
        case .optimizationGoal: "OPTIMIZATION_GOAL"
        case .realTimeCvrImpression: "REAL_TIME_CVR_IMPRESSION"
        case .result: "RESULT"
        case .resultRate: "RESULT_RATE"
        case .roasCompletePayment: "ROAS_COMPLETE_PAYMENT"
        case .roasImpressionAds: "ROAS_IMPRESSION_ADS"
        case .roasPurchase: "ROAS_PURCHASE"
        case .roasPurchasesOnsite: "ROAS_PURCHASES_ONSITE"
        case .roasPurchaseSkan: "ROAS_PURCHASE_SKAN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allObjects
        case `default`
        case ofEachObject
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case between
        case contains
        case `default`
        case endWith
        case gt
        case lt
        case match
        case notContains
        case startWith
        case stringEqual
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions {
    public enum RangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case lastHour
        case lifetime
        case pastFiveDays
        case pastSevenDays
        case pastThreeDays
        case today
        case yesterday
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bidStrategy
        case click
        case conversion
        case conversionSkan
        case cost
        case costPerResult
        case cpa
        case cpc
        case cpm
        case ctr
        case cvr
        case cvrImpression
        case cvrSkan
        case dailyBudgetSpendingRate
        case daysSinceCreation
        case impression
        case lifetimeBudgetSpendingRate
        case name
        case notRealTimeConversion
        case notRealTimeCpa
        case notRealTimeCvr
        case noCondition
        case objective
        case optimizationGoal
        case realTimeCvrImpression
        case result
        case resultRate
        case roasCompletePayment
        case roasImpressionAds
        case roasPurchase
        case roasPurchasesOnsite
        case roasPurchaseSkan
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting.MuteOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MUTE": .mute
            case "UNMUTE": .unmute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mute: "MUTE"
        case .unmute: "UNMUTE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting.NotificationPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVERY_TIME": .everyTime
            case "TIME_SCHEDULE": .timeSchedule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .everyTime: "EVERY_TIME"
        case .timeSchedule: "TIME_SCHEDULE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting {
    public enum MuteOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mute
        case unmute
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting {
    public enum NotificationPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case everyTime
        case timeSchedule
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.NotificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY_CHANGES": .anyChanges
            case "NOT_NOTIFICATION": .notNotification
            case "TASK_FINISH": .taskFinish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyChanges: "ANY_CHANGES"
        case .notNotification: "NOT_NOTIFICATION"
        case .taskFinish: "TASK_FINISH"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSetting: Hashable, Sendable, JSON.Coded {
        public var emailExecTime: [String]?
        public var muteOption: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting.MuteOption?
        public var noResultNotification: Bool?
        public var notificationPeriod: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting.NotificationPeriod?

        public init(
            emailExecTime: [String]? = nil,
            muteOption: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting.MuteOption? = nil,
            noResultNotification: Bool? = nil,
            notificationPeriod: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting.NotificationPeriod? = nil
        ) {
            self.emailExecTime = emailExecTime
            self.muteOption = muteOption
            self.noResultNotification = noResultNotification
            self.notificationPeriod = notificationPeriod
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification {
    public enum NotificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyChanges
        case notNotification
        case taskFinish
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.ExecTimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "HALF_HOUR_IN_SPECIFIC_TIME_PERIOD": .halfHourInSpecificTimePeriod
            case "PER_HALF_HOUR": .perHalfHour
            case "SPECIFIC_TIME_ACCURATE_ONCE": .specificTimeAccurateOnce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .halfHourInSpecificTimePeriod: "HALF_HOUR_IN_SPECIFIC_TIME_PERIOD"
        case .perHalfHour: "PER_HALF_HOUR"
        case .specificTimeAccurateOnce: "SPECIFIC_TIME_ACCURATE_ONCE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.TimePeriodInfo.DateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "MONTH": .month
            case "WEEK": .week
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .month: "MONTH"
        case .week: "WEEK"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.TimePeriodInfo {
    public enum DateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case week
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo {
    public enum ExecTimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case halfHourInSpecificTimePeriod
        case perHalfHour
        case specificTimeAccurateOnce
        case other(String)
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimePeriodInfo: Hashable, Sendable, JSON.Coded {
        public var dateType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.TimePeriodInfo.DateType
        public var endTime: String
        public var num: [Int64]
        public var startTime: String

        public init(dateType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.TimePeriodInfo.DateType, endTime: String, num: [Int64], startTime: String) {
            self.dateType = dateType
            self.endTime = endTime
            self.num = num
            self.startTime = startTime
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var subjectType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.SubjectType
        public var actionType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.ActionType?
        public var frequencyInfo: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo?
        public var value: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.Value?
        public var valueType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.ValueType?

        public init(
            subjectType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.SubjectType,
            actionType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.ActionType? = nil,
            frequencyInfo: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.FrequencyInfo? = nil,
            value: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.Value? = nil,
            valueType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions.ValueType? = nil
        ) {
            self.subjectType = subjectType
            self.actionType = actionType
            self.frequencyInfo = frequencyInfo
            self.value = value
            self.valueType = valueType
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyObjects: Hashable, Sendable, JSON.Coded {
        public var dimension: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.Dimension
        public var preConditionType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.PreConditionType
        public var bindType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.BindType?
        public var dimensionIds: [String]?

        public init(
            dimension: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.Dimension,
            preConditionType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.PreConditionType,
            bindType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects.BindType? = nil,
            dimensionIds: [String]? = nil
        ) {
            self.dimension = dimension
            self.preConditionType = preConditionType
            self.bindType = bindType
            self.dimensionIds = dimensionIds
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var subjectType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.SubjectType
        public var calculationType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.CalculationType?
        public var matchType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.MatchType?
        public var rangeType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.RangeType?
        public var values: [String]?

        public init(
            subjectType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.SubjectType,
            calculationType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.CalculationType? = nil,
            matchType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.MatchType? = nil,
            rangeType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions.RangeType? = nil,
            values: [String]? = nil
        ) {
            self.subjectType = subjectType
            self.calculationType = calculationType
            self.matchType = matchType
            self.rangeType = rangeType
            self.values = values
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var notificationType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.NotificationType
        public var emailSetting: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting?

        public init(
            notificationType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.NotificationType,
            emailSetting: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification.EmailSetting? = nil
        ) {
            self.notificationType = notificationType
            self.emailSetting = emailSetting
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleExecInfo: Hashable, Sendable, JSON.Coded {
        public var execTimeType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.ExecTimeType
        public var execTime: String?
        public var timePeriodInfo: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.TimePeriodInfo]?

        public init(
            execTimeType: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.ExecTimeType,
            execTime: String? = nil,
            timePeriodInfo: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo.TimePeriodInfo]? = nil
        ) {
            self.execTimeType = execTimeType
            self.execTime = execTime
            self.timePeriodInfo = timePeriodInfo
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var actions: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions]
        public var applyObjects: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects]
        public var conditions: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions]
        public var name: String
        public var notification: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification
        public var ruleExecInfo: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo
        public var ruleId: String
        public var tzone: String?

        public init(
            actions: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Actions],
            applyObjects: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.ApplyObjects],
            conditions: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Conditions],
            name: String,
            notification: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.Notification,
            ruleExecInfo: TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules.RuleExecInfo,
            ruleId: String,
            tzone: String? = nil
        ) {
            self.actions = actions
            self.applyObjects = applyObjects
            self.conditions = conditions
            self.name = name
            self.notification = notification
            self.ruleExecInfo = ruleExecInfo
            self.ruleId = ruleId
            self.tzone = tzone
        }
    }
}

extension TikTokBusinessContracts2.Optimizer.Rule.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var ruleIds: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(ruleIds: JSON? = nil, additional: [String: JSON] = [:]) {
            self.ruleIds = ruleIds
            self.additional = additional
        }
    }
}
