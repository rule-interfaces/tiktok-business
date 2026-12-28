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
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            func detail(_ query: TikTokBusinessContracts2.Discovery.Request.DetailQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Discovery.Reply.Detail
            func trendingList(_ query: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Discovery.Reply.TrendingList
        }
    }
}

extension TikTokBusinessContracts2.Discovery: HTTP.Interface {}

extension TikTokBusinessContracts2.Discovery.Detail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/discovery/detail"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Discovery.Request.DetailQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Discovery.Reply.Detail.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Discovery.Reply.Detail.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Discovery.TrendingList: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/discovery/trending_list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Discovery.Reply.TrendingList.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Discovery.Reply.TrendingList.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Discovery {
    public enum Request {}
}

extension TikTokBusinessContracts2.Discovery.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DetailQuery: Hashable, Sendable, Form.Coded {
        public var hashtagId: String
        public let discoveryType: TikTokBusinessContracts2.Discovery.Request.DetailQuery.DiscoveryType
        public var countryCode: String
        public var dateRange: TikTokBusinessContracts2.Discovery.Request.DetailQuery.DateRange
        public var advertiserId: String

        public init(hashtagId: String, countryCode: String, dateRange: TikTokBusinessContracts2.Discovery.Request.DetailQuery.DateRange, advertiserId: String) {
            self.hashtagId = hashtagId
            self.countryCode = countryCode
            self.dateRange = dateRange
            self.advertiserId = advertiserId
            self.discoveryType = .hashtag
        }

        private init(
            hashtagId: String,
            discoveryType: TikTokBusinessContracts2.Discovery.Request.DetailQuery.DiscoveryType,
            countryCode: String,
            dateRange: TikTokBusinessContracts2.Discovery.Request.DetailQuery.DateRange,
            advertiserId: String
        ) {
            self.hashtagId = hashtagId
            self.discoveryType = discoveryType
            self.countryCode = countryCode
            self.dateRange = dateRange
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts2.Discovery.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TrendingListQuery: Hashable, Sendable, Form.Coded {
        public let discoveryType: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.DiscoveryType
        public var advertiserId: String
        public var countryCode: String?
        public var categoryName: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.CategoryName?
        public var dateRange: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.DateRange?

        public init(
            advertiserId: String,
            countryCode: String? = nil,
            categoryName: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.CategoryName? = nil,
            dateRange: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.DateRange? = nil
        ) {
            self.advertiserId = advertiserId
            self.countryCode = countryCode
            self.categoryName = categoryName
            self.dateRange = dateRange
            self.discoveryType = .hashtag
        }

        private init(
            discoveryType: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.DiscoveryType,
            advertiserId: String,
            countryCode: String?,
            categoryName: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.CategoryName?,
            dateRange: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.DateRange?
        ) {
            self.discoveryType = discoveryType
            self.advertiserId = advertiserId
            self.countryCode = countryCode
            self.categoryName = categoryName
            self.dateRange = dateRange
        }
    }
}

extension TikTokBusinessContracts2.Discovery {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Discovery.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Detail: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Discovery.Reply.Detail.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Discovery.Reply.Detail.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Discovery.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrendingList: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Discovery.Reply.TrendingList.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Discovery.Reply.TrendingList.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Discovery.Request.DetailQuery.DiscoveryType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Discovery.Request.DetailQuery.DateRange {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Discovery.Request.DetailQuery {
    public enum DiscoveryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hashtag = "HASHTAG"
    }
}

extension TikTokBusinessContracts2.Discovery.Request.DetailQuery {
    public enum DateRange: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _120Day = "120DAY"
        case _1Day = "1DAY"
        case _30Day = "30DAY"
        case _7Day = "7DAY"
    }
}

extension TikTokBusinessContracts2.Discovery.Reply.Detail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var audienceInsights: JSON?
        public var hashtagId: JSON?
        public var hashtagName: JSON?
        public var hashtagStatus: JSON?
        public var posts: JSON?
        public var postsGlobalLifetime: JSON?
        public var topCountryList: JSON?
        public var trendingHistory: JSON?
        public var views: JSON?
        public var viewsGlobalLifetime: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            audienceInsights: JSON? = nil,
            hashtagId: JSON? = nil,
            hashtagName: JSON? = nil,
            hashtagStatus: JSON? = nil,
            posts: JSON? = nil,
            postsGlobalLifetime: JSON? = nil,
            topCountryList: JSON? = nil,
            trendingHistory: JSON? = nil,
            views: JSON? = nil,
            viewsGlobalLifetime: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.audienceInsights = audienceInsights
            self.hashtagId = hashtagId
            self.hashtagName = hashtagName
            self.hashtagStatus = hashtagStatus
            self.posts = posts
            self.postsGlobalLifetime = postsGlobalLifetime
            self.topCountryList = topCountryList
            self.trendingHistory = trendingHistory
            self.views = views
            self.viewsGlobalLifetime = viewsGlobalLifetime
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.DiscoveryType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.CategoryName {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.DateRange {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Discovery.Request.TrendingListQuery {
    public enum DiscoveryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hashtag = "HASHTAG"
    }
}

extension TikTokBusinessContracts2.Discovery.Request.TrendingListQuery {
    public enum CategoryName: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case academicResources = "ACADEMIC_RESOURCES"
        case all = "ALL"
        case animationAndComics = "ANIMATION_AND_COMICS"
        case apparelAndAccessories = "APPAREL_AND_ACCESSORIES"
        case art = "ART"
        case automotive = "AUTOMOTIVE"
        case babyCare = "BABY_CARE"
        case babyKidsAndMaternity = "BABY_KIDS_AND_MATERNITY"
        case beauty = "BEAUTY"
        case beautyAndPersonalCare = "BEAUTY_AND_PERSONAL_CARE"
        case beautyServices = "BEAUTY_SERVICES"
        case businessAndFinance = "BUSINESS_AND_FINANCE"
        case businessServices = "BUSINESS_SERVICES"
        case cardAndBoardGames = "CARD_AND_BOARD_GAMES"
        case careerAndProfessionalGrowth = "CAREER_AND_PROFESSIONAL_GROWTH"
        case college = "COLLEGE"
        case comedy = "COMEDY"
        case communityUpdatesAndIssues = "COMMUNITY_UPDATES_AND_ISSUES"
        case conventionalAndMainstreamSports = "CONVENTIONAL_AND_MAINSTREAM_SPORTS"
        case cooking = "COOKING"
        case craftingAndCreations = "CRAFTING_AND_CREATIONS"
        case culture = "CULTURE"
        case dance = "DANCE"
        case diaryAndVlog = "DIARY_AND_VLOG"
        case drinks = "DRINKS"
        case eatingExperiences = "EATING_EXPERIENCES"
        case education = "EDUCATION"
        case entertainmentAndSportsNews = "ENTERTAINMENT_AND_SPORTS_NEWS"
        case environment = "ENVIRONMENT"
        case exerciseAndFitness = "EXERCISE_AND_FITNESS"
        case extremeAndAdventureSports = "EXTREME_AND_ADVENTURE_SPORTS"
        case family = "FAMILY"
        case financialServices = "FINANCIAL_SERVICES"
        case food = "FOOD"
        case foodAndBeverage = "FOOD_AND_BEVERAGE"
        case foodRecommendations = "FOOD_RECOMMENDATIONS"
        case gadgetsAndInnovation = "GADGETS_AND_INNOVATION"
        case games = "GAMES"
        case generalTravel = "GENERAL_TRAVEL"
        case hairCare = "HAIR_CARE"
        case health = "HEALTH"
        case healthAndWellness = "HEALTH_AND_WELLNESS"
        case historyAndLiterature = "HISTORY_AND_LITERATURE"
        case homeAndGarden = "HOME_AND_GARDEN"
        case homeImprovement = "HOME_IMPROVEMENT"
        case householdProducts = "HOUSEHOLD_PRODUCTS"
        case learningAndDevelopment = "LEARNING_AND_DEVELOPMENT"
        case leisureAndRecreationFacilities = "LEISURE_AND_RECREATION_FACILITIES"
        case lifeServices = "LIFE_SERVICES"
        case livestockAndFarming = "LIVESTOCK_AND_FARMING"
        case miscellaneousPerformances = "MISCELLANEOUS_PERFORMANCES"
        case moviesAndTv = "MOVIES_AND_TV"
        case music = "MUSIC"
        case newsAndEntertainment = "NEWS_AND_ENTERTAINMENT"
        case otherBeauty = "OTHER_BEAUTY"
        case otherFashion = "OTHER_FASHION"
        case otherTransportation = "OTHER_TRANSPORTATION"
        case outdoorRecreation = "OUTDOOR_RECREATION"
        case outfits = "OUTFITS"
        case performingArts = "PERFORMING_ARTS"
        case personalPhotography = "PERSONAL_PHOTOGRAPHY"
        case pets = "PETS"
        case petCareAndAccessories = "PET_CARE_AND_ACCESSORIES"
        case photography = "PHOTOGRAPHY"
        case productivityAndEfficiency = "PRODUCTIVITY_AND_EFFICIENCY"
        case romance = "ROMANCE"
        case science = "SCIENCE"
        case sensoryExperiences = "SENSORY_EXPERIENCES"
        case showsFestivalsAndExhibitions = "SHOWS_FESTIVALS_AND_EXHIBITIONS"
        case softwareAndApps = "SOFTWARE_AND_APPS"
        case specialEffects = "SPECIAL_EFFECTS"
        case sports = "SPORTS"
        case sportsAndOutdoor = "SPORTS_AND_OUTDOOR"
        case supernaturalAndHorror = "SUPERNATURAL_AND_HORROR"
        case technology = "TECHNOLOGY"
        case toysCollectiblesAndMemorabilia = "TOYS_COLLECTIBLES_AND_MEMORABILIA"
        case travel = "TRAVEL"
        case vehicleAndTransportation = "VEHICLE_AND_TRANSPORTATION"
        case videoGames = "VIDEO_GAMES"
        case wildlifeAndExoticPets = "WILDLIFE_AND_EXOTIC_PETS"
    }
}

extension TikTokBusinessContracts2.Discovery.Request.TrendingListQuery {
    public enum DateRange: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _120Day = "120DAY"
        case _1Day = "1DAY"
        case _30Day = "30DAY"
        case _7Day = "7DAY"
    }
}

extension TikTokBusinessContracts2.Discovery.Reply.TrendingList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var filterInfo: JSON?
        public var list: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(filterInfo: JSON? = nil, list: JSON? = nil, additional: [String: JSON] = [:]) {
            self.filterInfo = filterInfo
            self.list = list
            self.additional = additional
        }
    }
}
