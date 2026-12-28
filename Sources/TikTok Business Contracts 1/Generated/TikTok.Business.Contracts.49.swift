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

extension TikTokBusinessContracts1.Tool {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bid: Bid.Interface, Sendable {
        public protocol Interface {
            func recommend(_ request: TikTokBusinessContracts1.Tool.Bid.Request.Recommend) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Bid.Reply.Recommend
        }
    }
}

extension TikTokBusinessContracts1.Tool.Bid: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.Bid.Recommend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/tool/bid/recommend"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Tool.Bid.Request.Recommend.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Bid.Reply.Recommend.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Bid.Reply.Recommend.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Bid {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.Bid.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommend: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var locationIds: [String]
        public var objectiveType: TikTokBusinessContracts1.Tool.Bid.Request.Recommend.ObjectiveType
        public var campaignId: String?
        public var externalAction: TikTokBusinessContracts1.Tool.Bid.Request.Recommend.ExternalAction?

        public init(
            advertiserId: String,
            locationIds: [String],
            objectiveType: TikTokBusinessContracts1.Tool.Bid.Request.Recommend.ObjectiveType,
            campaignId: String? = nil,
            externalAction: TikTokBusinessContracts1.Tool.Bid.Request.Recommend.ExternalAction? = nil
        ) {
            self.advertiserId = advertiserId
            self.locationIds = locationIds
            self.objectiveType = objectiveType
            self.campaignId = campaignId
            self.externalAction = externalAction
        }
    }
}

extension TikTokBusinessContracts1.Tool.Bid {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.Bid.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommend: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Bid.Reply.Recommend.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Bid.Reply.Recommend.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Bid.Request.Recommend.ExternalAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ACTIVE_PAY": .activePay
            case "ACTIVE_REGISTER": .activeRegister
            case "ADD_BOOKSHELF": .addBookshelf
            case "ADD_PAYMENT_INFO": .addPaymentInfo
            case "ADD_TO_WISHLIST": .addToWishlist
            case "ANCHOR_CLICK": .anchorClick
            case "APPLET_DEAL": .appletDeal
            case "APPOINTMENT_DOWNLOAD_BUTTON": .appointmentDownloadButton
            case "ASCRIPTION_PHONE": .ascriptionPhone
            case "AUTHORIZATION": .authorization
            case "BANKCARD_INFORMATION": .bankcardInformation
            case "BOOST": .boost
            case "BUTTON": .button
            case "CERTIFICATION_INFORMATION": .certificationInformation
            case "CLICK_CALL_DY": .clickCallDy
            case "CLICK_DOWNLOAD": .clickDownload
            case "CLICK_LANDING_PAGE": .clickLandingPage
            case "CLICK_SHOPWINDow": .clickShopwinDow
            case "CLICK_WEBSITE": .clickWebsite
            case "CLUE_CONFIRM": .clueConfirm
            case "CLUE_HIGH_INTENTION": .clueHighIntention
            case "CLUE_INTERFLOW": .clueInterflow
            case "CLUE_PAY_SUCCEED": .cluePaySucceed
            case "COMMENT_ACTION": .commentAction
            case "COMMODITY_CLICK": .commodityClick
            case "COMPLETE_TUTORIAL": .completeTutorial
            case "CONSULT": .consult
            case "CONSULT_CLUE": .consultClue
            case "CONSULT_EFFECTIVE": .consultEffective
            case "CONVERSION_LEADS": .conversionLeads
            case "COUPON": .coupon
            case "CREATE_GAMEROLE": .createGamerole
            case "CUSTOMER_EFFECTIVE": .customerEffective
            case "DEEP_PURCHASE": .deepPurchase
            case "DESTINATION_VISIT": .destinationVisit
            case "DIALBACK": .dialback
            case "DIALBACK_CONFIRM": .dialbackConfirm
            case "DIALBACK_CONNECT": .dialbackConnect
            case "DOWNLOAD_BUTTON": .downloadButton
            case "DOWNLOAD_DETAIL": .downloadDetail
            case "DOWNLOAD_FINISH": .downloadFinish
            case "DOWNLOAD_START": .downloadStart
            case "EC_CLICK_BUY": .ecClickBuy
            case "EC_CLICK_PRODUCT": .ecClickProduct
            case "EC_CONFRIM_DEAL": .ecConfrimDeal
            case "EC_LIVE_CART": .ecLiveCart
            case "EC_LIVE_CLICK_PRODUCT_ACTION": .ecLiveClickProductAction
            case "EC_LIVE_COMMENT_ACTION": .ecLiveCommentAction
            case "EC_LIVE_ENTER_ACTION": .ecLiveEnterAction
            case "EC_LIVE_FOLLOW_ACTION": .ecLiveFollowAction
            case "EC_LIVE_GIFT_ACTION": .ecLiveGiftAction
            case "EC_LIVE_NATIVE_ACTION": .ecLiveNativeAction
            case "EC_LIVE_ORDER": .ecLiveOrder
            case "EC_LIVE_REDIRECT_TO_STORE_ACTION": .ecLiveRedirectToStoreAction
            case "EC_LIVE_SLIDECART_CLICK_ACTION": .ecLiveSlidecartClickAction
            case "EC_SUBMIT_ORDER": .ecSubmitOrder
            case "EFFECTIVE_COPY": .effectiveCopy
            case "ENGAGED_VIEW": .engagedView
            case "ENGAGED_VIEW_FIFTEEN": .engagedViewFifteen
            case "ENTER_HOMEPAGE": .enterHomepage
            case "FEED_LIVE_HOMEPAGE": .feedLiveHomepage
            case "FOLLOW_ACTION": .followAction
            case "FOLLOW_LIVE_ENTER": .followLiveEnter
            case "FOLLOW_VIDEO_PLAY_FINISH": .followVideoPlayFinish
            case "FORM": .form
            case "FORM_ANSWER": .formAnswer
            case "FORM_BUTTON": .formButton
            case "FORM_CONNECT": .formConnect
            case "FORM_DEEP": .formDeep
            case "FORM_DETAIL": .formDetail
            case "GAME_ADDICTION": .gameAddiction
            case "HIGHVALUE_CLUE": .highvalueClue
            case "IDCARD_INFORMATION": .idcardInformation
            case "IMPRESSION_LEVEL_AD_REVENUE": .impressionLevelAdRevenue
            case "INITIATE_ORDER": .initiateOrder
            case "INSTALL_FINISH": .installFinish
            case "INTENTION_CLUE": .intentionClue
            case "INVALID_CLUE": .invalidClue
            case "IN_APP_AD_CLICK": .inAppAdClick
            case "IN_APP_AD_IMPR": .inAppAdImpr
            case "IN_APP_CART": .inAppCart
            case "IN_APP_DETAIL_UV": .inAppDetailUv
            case "IN_APP_ORDER": .inAppOrder
            case "IN_APP_PAY": .inAppPay
            case "IN_APP_UV": .inAppUv
            case "LANDING_PAGE_VIEW": .landingPageView
            case "LAUNCH_APP": .launchApp
            case "LIKE_ACTION": .likeAction
            case "LINK_ACTION": .linkAction
            case "LIVE_APPOINTMENT": .liveAppointment
            case "LIVE_CARD_CLICK": .liveCardClick
            case "LIVE_CLICK_PRODUCT_ACTION": .liveClickProductAction
            case "LIVE_COMMENT_ACTION": .liveCommentAction
            case "LIVE_ENTER_ACTION": .liveEnterAction
            case "LIVE_FOLLOW_ACTION": .liveFollowAction
            case "LIVE_GIFT_ACTION": .liveGiftAction
            case "LIVE_HOMEPAGE": .liveHomepage
            case "LIVE_JOIN_GROUP": .liveJoinGroup
            case "LIVE_NATIVE_ACTION": .liveNativeAction
            case "LIVE_REDIRECT_TO_STORE_ACTION": .liveRedirectToStoreAction
            case "LIVE_ROOM_ACTION": .liveRoomAction
            case "LIVE_SLIDECART_CLICK_ACTION": .liveSlidecartClickAction
            case "LIVE_STAY_TIME": .liveStayTime
            case "LIVE_SUCCESSORDER_ACTION": .liveSuccessorderAction
            case "LIVE_SUCESSORDER_PAY": .liveSucessorderPay
            case "LOAN": .loan
            case "LOAN_APPLY": .loanApply
            case "LOAN_COMPLETION": .loanCompletion
            case "LOAN_CREDIT": .loanCredit
            case "LOCATION_ACTION": .locationAction
            case "LOGIN": .login
            case "LOGIN_ACTION": .loginAction
            case "LONGTERM_CUSTOMER": .longtermCustomer
            case "LOTTERY": .lottery
            case "LT_ROI": .ltRoi
            case "MAP_SEARCH": .mapSearch
            case "MESSAGE": .message
            case "MESSAGE_ACTION": .messageAction
            case "MESSAGE_CLICK": .messageClick
            case "MESSAGE_JOIN_GROUP": .messageJoinGroup
            case "MESSAGE_SELF_SERVICE": .messageSelfService
            case "MESSAGE_SEND": .messageSend
            case "MULTIPLE": .multiple
            case "MULTI_NATIVE_ACTION": .multiNativeAction
            case "NATIVE_ACTION": .nativeAction
            case "NAV_BAR": .navBar
            case "NEW_FOLLOW_ACTION": .newFollowAction
            case "NEXT_DAY_OPEN": .nextDayOpen
            case "NOVEL_CHAPTER": .novelChapter
            case "ON_WEB_CART": .onWebCart
            case "ON_WEB_DETAIL": .onWebDetail
            case "ON_WEB_ORDER": .onWebOrder
            case "ON_WEB_REGISTER": .onWebRegister
            case "OTHER": .other
            case "OTO_PAY": .otoPay
            case "OTO_STAY_TIME": .otoStayTime
            case "PAGE_VIEW": .pageView
            case "PAGE_VISIT": .pageVisit
            case "PAID_CLUE": .paidClue
            case "PAY_ACTION": .payAction
            case "PAY_ROI": .payRoi
            case "PERSONAL_INFORMATION": .personalInformation
            case "PHONE": .phone
            case "PHONE_BUTTON": .phoneButton
            case "PHONE_CONFIRM": .phoneConfirm
            case "PHONE_CONNECT": .phoneConnect
            case "PHONE_DETAIL": .phoneDetail
            case "PHONE_EFFECTIVE": .phoneEffective
            case "PREFERRED_LEAD": .preferredLead
            case "PREMIUM_PAYMENT": .premiumPayment
            case "PRE_LOAN_CREDIT": .preLoanCredit
            case "PURCHASE_OF_GOODS": .purchaseOfGoods
            case "QQ": .qq
            case "RATE": .rate
            case "READING_TIME": .readingTime
            case "REDIRECT": .redirect
            case "REDIRECT_TO_SHOP": .redirectToShop
            case "REDIRECT_TO_STORE": .redirectToStore
            case "REGISTER_ACTION": .registerAction
            case "RESERVATION": .reservation
            case "RSS": .rss
            case "SALES_LEAD": .salesLead
            case "SEARCH": .search
            case "SEVEN_DAY_OPEN": .sevenDayOpen
            case "SHARE_ACTION": .shareAction
            case "SHOPPING": .shopping
            case "SHOPPING_ACTION": .shoppingAction
            case "SHOPPING_CART": .shoppingCart
            case "START_TRIAL": .startTrial
            case "STAY_TIME": .stayTime
            case "SUBSCRIBE": .subscribe
            case "SUCCESSORDER_ACTION": .successorderAction
            case "SUCCESSORDER_PAY": .successorderPay
            case "UG_EFFECTIVE_ACTION": .ugEffectiveAction
            case "UG_EFFECTIVE_DEAL": .ugEffectiveDeal
            case "UG_EFFECTIVE_SHARE": .ugEffectiveShare
            case "UG_EFFECTIVE_SPEECH": .ugEffectiveSpeech
            case "UG_ROI": .ugRoi
            case "UNLOCK_ACHIEVEMENT": .unlockAchievement
            case "UPDATE_LEVEL": .updateLevel
            case "VIEW": .view
            case "VOTE": .vote
            case "XPATH": .xpath
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .activePay: "ACTIVE_PAY"
        case .activeRegister: "ACTIVE_REGISTER"
        case .addBookshelf: "ADD_BOOKSHELF"
        case .addPaymentInfo: "ADD_PAYMENT_INFO"
        case .addToWishlist: "ADD_TO_WISHLIST"
        case .anchorClick: "ANCHOR_CLICK"
        case .appletDeal: "APPLET_DEAL"
        case .appointmentDownloadButton: "APPOINTMENT_DOWNLOAD_BUTTON"
        case .ascriptionPhone: "ASCRIPTION_PHONE"
        case .authorization: "AUTHORIZATION"
        case .bankcardInformation: "BANKCARD_INFORMATION"
        case .boost: "BOOST"
        case .button: "BUTTON"
        case .certificationInformation: "CERTIFICATION_INFORMATION"
        case .clickCallDy: "CLICK_CALL_DY"
        case .clickDownload: "CLICK_DOWNLOAD"
        case .clickLandingPage: "CLICK_LANDING_PAGE"
        case .clickShopwinDow: "CLICK_SHOPWINDow"
        case .clickWebsite: "CLICK_WEBSITE"
        case .clueConfirm: "CLUE_CONFIRM"
        case .clueHighIntention: "CLUE_HIGH_INTENTION"
        case .clueInterflow: "CLUE_INTERFLOW"
        case .cluePaySucceed: "CLUE_PAY_SUCCEED"
        case .commentAction: "COMMENT_ACTION"
        case .commodityClick: "COMMODITY_CLICK"
        case .completeTutorial: "COMPLETE_TUTORIAL"
        case .consult: "CONSULT"
        case .consultClue: "CONSULT_CLUE"
        case .consultEffective: "CONSULT_EFFECTIVE"
        case .conversionLeads: "CONVERSION_LEADS"
        case .coupon: "COUPON"
        case .createGamerole: "CREATE_GAMEROLE"
        case .customerEffective: "CUSTOMER_EFFECTIVE"
        case .deepPurchase: "DEEP_PURCHASE"
        case .destinationVisit: "DESTINATION_VISIT"
        case .dialback: "DIALBACK"
        case .dialbackConfirm: "DIALBACK_CONFIRM"
        case .dialbackConnect: "DIALBACK_CONNECT"
        case .downloadButton: "DOWNLOAD_BUTTON"
        case .downloadDetail: "DOWNLOAD_DETAIL"
        case .downloadFinish: "DOWNLOAD_FINISH"
        case .downloadStart: "DOWNLOAD_START"
        case .ecClickBuy: "EC_CLICK_BUY"
        case .ecClickProduct: "EC_CLICK_PRODUCT"
        case .ecConfrimDeal: "EC_CONFRIM_DEAL"
        case .ecLiveCart: "EC_LIVE_CART"
        case .ecLiveClickProductAction: "EC_LIVE_CLICK_PRODUCT_ACTION"
        case .ecLiveCommentAction: "EC_LIVE_COMMENT_ACTION"
        case .ecLiveEnterAction: "EC_LIVE_ENTER_ACTION"
        case .ecLiveFollowAction: "EC_LIVE_FOLLOW_ACTION"
        case .ecLiveGiftAction: "EC_LIVE_GIFT_ACTION"
        case .ecLiveNativeAction: "EC_LIVE_NATIVE_ACTION"
        case .ecLiveOrder: "EC_LIVE_ORDER"
        case .ecLiveRedirectToStoreAction: "EC_LIVE_REDIRECT_TO_STORE_ACTION"
        case .ecLiveSlidecartClickAction: "EC_LIVE_SLIDECART_CLICK_ACTION"
        case .ecSubmitOrder: "EC_SUBMIT_ORDER"
        case .effectiveCopy: "EFFECTIVE_COPY"
        case .engagedView: "ENGAGED_VIEW"
        case .engagedViewFifteen: "ENGAGED_VIEW_FIFTEEN"
        case .enterHomepage: "ENTER_HOMEPAGE"
        case .feedLiveHomepage: "FEED_LIVE_HOMEPAGE"
        case .followAction: "FOLLOW_ACTION"
        case .followLiveEnter: "FOLLOW_LIVE_ENTER"
        case .followVideoPlayFinish: "FOLLOW_VIDEO_PLAY_FINISH"
        case .form: "FORM"
        case .formAnswer: "FORM_ANSWER"
        case .formButton: "FORM_BUTTON"
        case .formConnect: "FORM_CONNECT"
        case .formDeep: "FORM_DEEP"
        case .formDetail: "FORM_DETAIL"
        case .gameAddiction: "GAME_ADDICTION"
        case .highvalueClue: "HIGHVALUE_CLUE"
        case .idcardInformation: "IDCARD_INFORMATION"
        case .impressionLevelAdRevenue: "IMPRESSION_LEVEL_AD_REVENUE"
        case .initiateOrder: "INITIATE_ORDER"
        case .installFinish: "INSTALL_FINISH"
        case .intentionClue: "INTENTION_CLUE"
        case .invalidClue: "INVALID_CLUE"
        case .inAppAdClick: "IN_APP_AD_CLICK"
        case .inAppAdImpr: "IN_APP_AD_IMPR"
        case .inAppCart: "IN_APP_CART"
        case .inAppDetailUv: "IN_APP_DETAIL_UV"
        case .inAppOrder: "IN_APP_ORDER"
        case .inAppPay: "IN_APP_PAY"
        case .inAppUv: "IN_APP_UV"
        case .landingPageView: "LANDING_PAGE_VIEW"
        case .launchApp: "LAUNCH_APP"
        case .likeAction: "LIKE_ACTION"
        case .linkAction: "LINK_ACTION"
        case .liveAppointment: "LIVE_APPOINTMENT"
        case .liveCardClick: "LIVE_CARD_CLICK"
        case .liveClickProductAction: "LIVE_CLICK_PRODUCT_ACTION"
        case .liveCommentAction: "LIVE_COMMENT_ACTION"
        case .liveEnterAction: "LIVE_ENTER_ACTION"
        case .liveFollowAction: "LIVE_FOLLOW_ACTION"
        case .liveGiftAction: "LIVE_GIFT_ACTION"
        case .liveHomepage: "LIVE_HOMEPAGE"
        case .liveJoinGroup: "LIVE_JOIN_GROUP"
        case .liveNativeAction: "LIVE_NATIVE_ACTION"
        case .liveRedirectToStoreAction: "LIVE_REDIRECT_TO_STORE_ACTION"
        case .liveRoomAction: "LIVE_ROOM_ACTION"
        case .liveSlidecartClickAction: "LIVE_SLIDECART_CLICK_ACTION"
        case .liveStayTime: "LIVE_STAY_TIME"
        case .liveSuccessorderAction: "LIVE_SUCCESSORDER_ACTION"
        case .liveSucessorderPay: "LIVE_SUCESSORDER_PAY"
        case .loan: "LOAN"
        case .loanApply: "LOAN_APPLY"
        case .loanCompletion: "LOAN_COMPLETION"
        case .loanCredit: "LOAN_CREDIT"
        case .locationAction: "LOCATION_ACTION"
        case .login: "LOGIN"
        case .loginAction: "LOGIN_ACTION"
        case .longtermCustomer: "LONGTERM_CUSTOMER"
        case .lottery: "LOTTERY"
        case .ltRoi: "LT_ROI"
        case .mapSearch: "MAP_SEARCH"
        case .message: "MESSAGE"
        case .messageAction: "MESSAGE_ACTION"
        case .messageClick: "MESSAGE_CLICK"
        case .messageJoinGroup: "MESSAGE_JOIN_GROUP"
        case .messageSelfService: "MESSAGE_SELF_SERVICE"
        case .messageSend: "MESSAGE_SEND"
        case .multiple: "MULTIPLE"
        case .multiNativeAction: "MULTI_NATIVE_ACTION"
        case .nativeAction: "NATIVE_ACTION"
        case .navBar: "NAV_BAR"
        case .newFollowAction: "NEW_FOLLOW_ACTION"
        case .nextDayOpen: "NEXT_DAY_OPEN"
        case .novelChapter: "NOVEL_CHAPTER"
        case .onWebCart: "ON_WEB_CART"
        case .onWebDetail: "ON_WEB_DETAIL"
        case .onWebOrder: "ON_WEB_ORDER"
        case .onWebRegister: "ON_WEB_REGISTER"
        case .other: "OTHER"
        case .otoPay: "OTO_PAY"
        case .otoStayTime: "OTO_STAY_TIME"
        case .pageView: "PAGE_VIEW"
        case .pageVisit: "PAGE_VISIT"
        case .paidClue: "PAID_CLUE"
        case .payAction: "PAY_ACTION"
        case .payRoi: "PAY_ROI"
        case .personalInformation: "PERSONAL_INFORMATION"
        case .phone: "PHONE"
        case .phoneButton: "PHONE_BUTTON"
        case .phoneConfirm: "PHONE_CONFIRM"
        case .phoneConnect: "PHONE_CONNECT"
        case .phoneDetail: "PHONE_DETAIL"
        case .phoneEffective: "PHONE_EFFECTIVE"
        case .preferredLead: "PREFERRED_LEAD"
        case .premiumPayment: "PREMIUM_PAYMENT"
        case .preLoanCredit: "PRE_LOAN_CREDIT"
        case .purchaseOfGoods: "PURCHASE_OF_GOODS"
        case .qq: "QQ"
        case .rate: "RATE"
        case .readingTime: "READING_TIME"
        case .redirect: "REDIRECT"
        case .redirectToShop: "REDIRECT_TO_SHOP"
        case .redirectToStore: "REDIRECT_TO_STORE"
        case .registerAction: "REGISTER_ACTION"
        case .reservation: "RESERVATION"
        case .rss: "RSS"
        case .salesLead: "SALES_LEAD"
        case .search: "SEARCH"
        case .sevenDayOpen: "SEVEN_DAY_OPEN"
        case .shareAction: "SHARE_ACTION"
        case .shopping: "SHOPPING"
        case .shoppingAction: "SHOPPING_ACTION"
        case .shoppingCart: "SHOPPING_CART"
        case .startTrial: "START_TRIAL"
        case .stayTime: "STAY_TIME"
        case .subscribe: "SUBSCRIBE"
        case .successorderAction: "SUCCESSORDER_ACTION"
        case .successorderPay: "SUCCESSORDER_PAY"
        case .ugEffectiveAction: "UG_EFFECTIVE_ACTION"
        case .ugEffectiveDeal: "UG_EFFECTIVE_DEAL"
        case .ugEffectiveShare: "UG_EFFECTIVE_SHARE"
        case .ugEffectiveSpeech: "UG_EFFECTIVE_SPEECH"
        case .ugRoi: "UG_ROI"
        case .unlockAchievement: "UNLOCK_ACHIEVEMENT"
        case .updateLevel: "UPDATE_LEVEL"
        case .view: "VIEW"
        case .vote: "VOTE"
        case .xpath: "XPATH"
        case .otherValue(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Bid.Request.Recommend.ObjectiveType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_PROMOTION": .appPromotion
            case "ENGAGEMENT": .engagement
            case "LEAD_GENERATION": .leadGeneration
            case "PRODUCT_SALES": .productSales
            case "REACH": .reach
            case "RF_REACH": .rfReach
            case "TRAFFIC": .traffic
            case "VIDEO_VIEWS": .videoViews
            case "WEB_CONVERSIONS": .webConversions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appPromotion: "APP_PROMOTION"
        case .engagement: "ENGAGEMENT"
        case .leadGeneration: "LEAD_GENERATION"
        case .productSales: "PRODUCT_SALES"
        case .reach: "REACH"
        case .rfReach: "RF_REACH"
        case .traffic: "TRAFFIC"
        case .videoViews: "VIDEO_VIEWS"
        case .webConversions: "WEB_CONVERSIONS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Bid.Request.Recommend {
    public enum ExternalAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case activePay
        case activeRegister
        case addBookshelf
        case addPaymentInfo
        case addToWishlist
        case anchorClick
        case appletDeal
        case appointmentDownloadButton
        case ascriptionPhone
        case authorization
        case bankcardInformation
        case boost
        case button
        case certificationInformation
        case clickCallDy
        case clickDownload
        case clickLandingPage
        case clickShopwinDow
        case clickWebsite
        case clueConfirm
        case clueHighIntention
        case clueInterflow
        case cluePaySucceed
        case commentAction
        case commodityClick
        case completeTutorial
        case consult
        case consultClue
        case consultEffective
        case conversionLeads
        case coupon
        case createGamerole
        case customerEffective
        case deepPurchase
        case destinationVisit
        case dialback
        case dialbackConfirm
        case dialbackConnect
        case downloadButton
        case downloadDetail
        case downloadFinish
        case downloadStart
        case ecClickBuy
        case ecClickProduct
        case ecConfrimDeal
        case ecLiveCart
        case ecLiveClickProductAction
        case ecLiveCommentAction
        case ecLiveEnterAction
        case ecLiveFollowAction
        case ecLiveGiftAction
        case ecLiveNativeAction
        case ecLiveOrder
        case ecLiveRedirectToStoreAction
        case ecLiveSlidecartClickAction
        case ecSubmitOrder
        case effectiveCopy
        case engagedView
        case engagedViewFifteen
        case enterHomepage
        case feedLiveHomepage
        case followAction
        case followLiveEnter
        case followVideoPlayFinish
        case form
        case formAnswer
        case formButton
        case formConnect
        case formDeep
        case formDetail
        case gameAddiction
        case highvalueClue
        case idcardInformation
        case impressionLevelAdRevenue
        case initiateOrder
        case installFinish
        case intentionClue
        case invalidClue
        case inAppAdClick
        case inAppAdImpr
        case inAppCart
        case inAppDetailUv
        case inAppOrder
        case inAppPay
        case inAppUv
        case landingPageView
        case launchApp
        case likeAction
        case linkAction
        case liveAppointment
        case liveCardClick
        case liveClickProductAction
        case liveCommentAction
        case liveEnterAction
        case liveFollowAction
        case liveGiftAction
        case liveHomepage
        case liveJoinGroup
        case liveNativeAction
        case liveRedirectToStoreAction
        case liveRoomAction
        case liveSlidecartClickAction
        case liveStayTime
        case liveSuccessorderAction
        case liveSucessorderPay
        case loan
        case loanApply
        case loanCompletion
        case loanCredit
        case locationAction
        case login
        case loginAction
        case longtermCustomer
        case lottery
        case ltRoi
        case mapSearch
        case message
        case messageAction
        case messageClick
        case messageJoinGroup
        case messageSelfService
        case messageSend
        case multiple
        case multiNativeAction
        case nativeAction
        case navBar
        case newFollowAction
        case nextDayOpen
        case novelChapter
        case onWebCart
        case onWebDetail
        case onWebOrder
        case onWebRegister
        case other
        case otoPay
        case otoStayTime
        case pageView
        case pageVisit
        case paidClue
        case payAction
        case payRoi
        case personalInformation
        case phone
        case phoneButton
        case phoneConfirm
        case phoneConnect
        case phoneDetail
        case phoneEffective
        case preferredLead
        case premiumPayment
        case preLoanCredit
        case purchaseOfGoods
        case qq
        case rate
        case readingTime
        case redirect
        case redirectToShop
        case redirectToStore
        case registerAction
        case reservation
        case rss
        case salesLead
        case search
        case sevenDayOpen
        case shareAction
        case shopping
        case shoppingAction
        case shoppingCart
        case startTrial
        case stayTime
        case subscribe
        case successorderAction
        case successorderPay
        case ugEffectiveAction
        case ugEffectiveDeal
        case ugEffectiveShare
        case ugEffectiveSpeech
        case ugRoi
        case unlockAchievement
        case updateLevel
        case view
        case vote
        case xpath
        case otherValue(String)
    }
}

extension TikTokBusinessContracts1.Tool.Bid.Request.Recommend {
    public enum ObjectiveType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appPromotion
        case engagement
        case leadGeneration
        case productSales
        case reach
        case rfReach
        case traffic
        case videoViews
        case webConversions
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Bid.Reply.Recommend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var bid: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(bid: JSON? = nil, additional: [String: JSON] = [:]) {
            self.bid = bid
            self.additional = additional
        }
    }
}
