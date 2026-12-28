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

extension TikTokBusinessContracts2.Dmp.CustomAudience {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rule: Rule.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Reply.Create
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule: HTTP.Interface {}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/rule/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule {
    public enum Request {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var audienceType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.AudienceType
        public var customAudienceName: String
        public var ruleSpec: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec
        public var audienceEnhancement: Bool?
        public var audienceSubType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.AudienceSubType?
        public var identityAuthorizedBcId: String?
        public var identityId: String?
        public var identityType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.IdentityType?
        public var isAutoRefresh: Bool?
        public var retentionInDays: Int32?

        public init(
            advertiserId: String,
            audienceType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.AudienceType,
            customAudienceName: String,
            ruleSpec: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec,
            audienceEnhancement: Bool? = nil,
            audienceSubType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.AudienceSubType? = nil,
            identityAuthorizedBcId: String? = nil,
            identityId: String? = nil,
            identityType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.IdentityType? = nil,
            isAutoRefresh: Bool? = nil,
            retentionInDays: Int32? = nil
        ) {
            self.advertiserId = advertiserId
            self.audienceType = audienceType
            self.customAudienceName = customAudienceName
            self.ruleSpec = ruleSpec
            self.audienceEnhancement = audienceEnhancement
            self.audienceSubType = audienceSubType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.isAutoRefresh = isAutoRefresh
            self.retentionInDays = retentionInDays
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.AudienceSubType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NORMAL": .normal
            case "REACH_FREQUENCY": .reachFrequency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "NORMAL"
        case .reachFrequency: "REACH_FREQUENCY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.AudienceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP": .app
            case "BUSINESS_ACCOUNT": .businessAccount
            case "ENGAGEMENT": .engagement
            case "ENGAGEMENT_LIVE_VIDEO": .engagementLiveVideo
            case "ENGAGEMENT_ORGANIC_VIDEO": .engagementOrganicVideo
            case "LEAD_GENERATION": .leadGeneration
            case "OFFLINE": .offline
            case "PIXEL": .pixel
            case "TIKTOK_SHOP": .tiktokShop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "APP"
        case .businessAccount: "BUSINESS_ACCOUNT"
        case .engagement: "ENGAGEMENT"
        case .engagementLiveVideo: "ENGAGEMENT_LIVE_VIDEO"
        case .engagementOrganicVideo: "ENGAGEMENT_ORGANIC_VIDEO"
        case .leadGeneration: "LEAD_GENERATION"
        case .offline: "OFFLINE"
        case .pixel: "PIXEL"
        case .tiktokShop: "TIKTOK_SHOP"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "BC_SELF_TT": .bcSelfTt
            case "CUSTOMIZED_USER": .customizedUser
            case "TT_USER": .ttUser
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .bcSelfTt: "BC_SELF_TT"
        case .customizedUser: "CUSTOMIZED_USER"
        case .ttUser: "TT_USER"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Operator {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.Operator {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTAINS": .contains
            case "DOES_NOT_CONTAIN": .doesNotContain
            case "EQ": .eq
            case "IS_GREATER_THAN": .isGreaterThan
            case "IS_GREATER_THAN_OR_EQUAL_TO": .isGreaterThanOrEqualTo
            case "IS_LESS_THAN": .isLessThan
            case "IS_LESS_THAN_OR_EQUAL_TO": .isLessThanOrEqualTo
            case "NOT_EQUAL": .notEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "CONTAINS"
        case .doesNotContain: "DOES_NOT_CONTAIN"
        case .eq: "EQ"
        case .isGreaterThan: "IS_GREATER_THAN"
        case .isGreaterThanOrEqualTo: "IS_GREATER_THAN_OR_EQUAL_TO"
        case .isLessThan: "IS_LESS_THAN"
        case .isLessThanOrEqualTo: "IS_LESS_THAN_OR_EQUAL_TO"
        case .notEqual: "NOT_EQUAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case doesNotContain
        case eq
        case isGreaterThan
        case isGreaterThanOrEqualTo
        case isLessThan
        case isLessThanOrEqualTo
        case notEqual
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eq = "EQ"
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterFilters: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var `operator`: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Operator
        public var values: [String]

        public init(
            field: String,
            operator: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Operator,
            values: [String]
        ) {
            self.field = field
            self.`operator` = `operator`
            self.values = values
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var field: String
        public let `operator`: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.Operator
        public var value: String
        public var parameterFilters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters]?

        public init(
            field: String,
            value: String,
            parameterFilters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters]? = nil
        ) {
            self.field = field
            self.value = value
            self.parameterFilters = parameterFilters
            self.`operator` = .eq
        }

        private init(
            field: String,
            operator: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.Operator,
            value: String,
            parameterFilters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters]?
        ) {
            self.field = field
            self.`operator` = `operator`
            self.value = value
            self.parameterFilters = parameterFilters
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterSet: Hashable, Sendable, JSON.Coded {
        public var filters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters]
        public var `operator`: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Operator

        public init(
            filters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Filters],
            operator: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet.Operator
        ) {
            self.filters = filters
            self.`operator` = `operator`
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case or = "OR"
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var retentionDays: Int32
        public var eventSourceIds: [String]?
        public var filterSet: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet?

        public init(
            retentionDays: Int32,
            eventSourceIds: [String]? = nil,
            filterSet: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules.FilterSet? = nil
        ) {
            self.retentionDays = retentionDays
            self.eventSourceIds = eventSourceIds
            self.filterSet = filterSet
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Operator {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.Operator {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "URL": .url
            case "CONTENT_TYPE": .contentType
            case "PRICE": .price
            case "VALUE": .value
            case "CONTENT_ID": .contentId
            case "CONTENT_CATEGORY": .contentCategory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "URL"
        case .contentType: "CONTENT_TYPE"
        case .price: "PRICE"
        case .value: "VALUE"
        case .contentId: "CONTENT_ID"
        case .contentCategory: "CONTENT_CATEGORY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTAINS": .contains
            case "DOES_NOT_CONTAIN": .doesNotContain
            case "EQ": .eq
            case "IS_GREATER_THAN": .isGreaterThan
            case "IS_GREATER_THAN_OR_EQUAL_TO": .isGreaterThanOrEqualTo
            case "IS_LESS_THAN": .isLessThan
            case "IS_LESS_THAN_OR_EQUAL_TO": .isLessThanOrEqualTo
            case "NOT_EQUAL": .notEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "CONTAINS"
        case .doesNotContain: "DOES_NOT_CONTAIN"
        case .eq: "EQ"
        case .isGreaterThan: "IS_GREATER_THAN"
        case .isGreaterThanOrEqualTo: "IS_GREATER_THAN_OR_EQUAL_TO"
        case .isLessThan: "IS_LESS_THAN"
        case .isLessThanOrEqualTo: "IS_LESS_THAN_OR_EQUAL_TO"
        case .notEqual: "NOT_EQUAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case contentType
        case price
        case value
        case contentId
        case contentCategory
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case doesNotContain
        case eq
        case isGreaterThan
        case isGreaterThanOrEqualTo
        case isLessThan
        case isLessThanOrEqualTo
        case notEqual
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eq = "EQ"
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterFilters: Hashable, Sendable, JSON.Coded {
        public var field: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Field
        public var `operator`: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Operator
        public var values: [String]

        public init(
            field: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Field,
            operator: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters.Operator,
            values: [String]
        ) {
            self.field = field
            self.`operator` = `operator`
            self.values = values
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var field: String
        public let `operator`: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.Operator
        public var value: String
        public var parameterFilters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters]?

        public init(
            field: String,
            value: String,
            parameterFilters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters]? = nil
        ) {
            self.field = field
            self.value = value
            self.parameterFilters = parameterFilters
            self.`operator` = .eq
        }

        private init(
            field: String,
            operator: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.Operator,
            value: String,
            parameterFilters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters.ParameterFilters]?
        ) {
            self.field = field
            self.`operator` = `operator`
            self.value = value
            self.parameterFilters = parameterFilters
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterSet: Hashable, Sendable, JSON.Coded {
        public var filters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters]
        public var `operator`: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Operator

        public init(
            filters: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Filters],
            operator: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet.Operator
        ) {
            self.filters = filters
            self.`operator` = `operator`
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case or = "OR"
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var retentionDays: Int32
        public var eventSourceIds: [String]?
        public var filterSet: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet?

        public init(
            retentionDays: Int32,
            eventSourceIds: [String]? = nil,
            filterSet: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules.FilterSet? = nil
        ) {
            self.retentionDays = retentionDays
            self.eventSourceIds = eventSourceIds
            self.filterSet = filterSet
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExclusionRuleSet: Hashable, Sendable, JSON.Coded {
        public let `operator`: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Operator
        public var rules: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules]

        public init(rules: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules]) {
            self.rules = rules
            self.`operator` = .or
        }

        private init(
            operator: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Operator,
            rules: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet.Rules]
        ) {
            self.`operator` = `operator`
            self.rules = rules
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InclusionRuleSet: Hashable, Sendable, JSON.Coded {
        public let `operator`: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Operator
        public var rules: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules]

        public init(rules: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules]) {
            self.rules = rules
            self.`operator` = .or
        }

        private init(
            operator: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Operator,
            rules: [TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet.Rules]
        ) {
            self.`operator` = `operator`
            self.rules = rules
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create {
    public enum AudienceSubType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case reachFrequency
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create {
    public enum AudienceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case businessAccount
        case engagement
        case engagementLiveVideo
        case engagementOrganicVideo
        case leadGeneration
        case offline
        case pixel
        case tiktokShop
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case bcSelfTt
        case customizedUser
        case ttUser
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleSpec: Hashable, Sendable, JSON.Coded {
        public var inclusionRuleSet: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet
        public var exclusionRuleSet: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet?

        public init(
            inclusionRuleSet: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.InclusionRuleSet,
            exclusionRuleSet: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec.ExclusionRuleSet? = nil
        ) {
            self.inclusionRuleSet = inclusionRuleSet
            self.exclusionRuleSet = exclusionRuleSet
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var customAudienceId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(customAudienceId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.customAudienceId = customAudienceId
            self.additional = additional
        }
    }
}
