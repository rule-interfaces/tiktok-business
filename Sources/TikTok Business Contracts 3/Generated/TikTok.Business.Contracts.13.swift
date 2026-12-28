public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_JSON
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts3.SmartPlus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaterialReport: MaterialReport.Interface, Sendable {
        public protocol Interface {
            func breakdown(
                _ query: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Breakdown
            func overview(
                _ query: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Overview
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport: HTTP.Interface {}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Breakdown: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/smart_plus/material_report/breakdown"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.self).minimum(1, "dimensions") { $0.dimensions.value.count }.minimum(1, "metrics") {
            $0.metrics?.value.count
        }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Breakdown.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Breakdown.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Overview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/smart_plus/material_report/overview"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.self).minimum(2, "dimensions") { $0.dimensions.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Overview.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Overview.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport {
    public enum Request {}
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BreakdownQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Dimensions]>
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var metrics: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Metrics]>?
        public var filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Filtering>?
        public var sortField: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.SortField?
        public var sortType: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.SortType?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Dimensions]>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            metrics: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Metrics]>? = nil,
            filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Filtering>? = nil,
            sortField: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.SortField? = nil,
            sortType: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.SortType? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.dimensions = dimensions
            self.startDate = startDate
            self.endDate = endDate
            self.metrics = metrics
            self.filtering = filtering
            self.sortField = sortField
            self.sortType = sortType
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OverviewQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Dimensions]>
        public var metrics: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Metrics]>?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var queryLifetime: Bool?
        public var filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Filtering>?
        public var sortField: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.SortField?
        public var sortType: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.SortType?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Dimensions]>,
            metrics: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Metrics]>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            queryLifetime: Bool? = nil,
            filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Filtering>? = nil,
            sortField: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.SortField? = nil,
            sortType: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.SortType? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.dimensions = dimensions
            self.metrics = metrics
            self.startDate = startDate
            self.endDate = endDate
            self.queryLifetime = queryLifetime
            self.filtering = filtering
            self.sortField = sortField
            self.sortType = sortType
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport {
    public enum Reply {}
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Breakdown: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Breakdown.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Breakdown.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overview: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Overview.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Overview.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Dimensions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ad_text_entity_id": .adTextEntityId
            case "call_to_action_entity_id": .callToActionEntityId
            case "interactive_add_on_entity_id": .interactiveAddOnEntityId
            case "main_material_id": .mainMaterialId
            case "stat_time_day": .statTimeDay
            case "stat_time_hour": .statTimeHour
            case "stat_time_month": .statTimeMonth
            case "stat_time_week": .statTimeWeek
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adTextEntityId: "ad_text_entity_id"
        case .callToActionEntityId: "call_to_action_entity_id"
        case .interactiveAddOnEntityId: "interactive_add_on_entity_id"
        case .mainMaterialId: "main_material_id"
        case .statTimeDay: "stat_time_day"
        case .statTimeHour: "stat_time_hour"
        case .statTimeMonth: "stat_time_month"
        case .statTimeWeek: "stat_time_week"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Metrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "achieve_level": .achieveLevel
            case "achieve_level_rate": .achieveLevelRate
            case "ad_impression_ad_revenue_day0": .adImpressionAdRevenueDay0
            case "ad_impression_ad_revenue_day2": .adImpressionAdRevenueDay2
            case "ad_impression_ad_revenue_roas_day0": .adImpressionAdRevenueRoasDay0
            case "ad_impression_ad_revenue_roas_day2": .adImpressionAdRevenueRoasDay2
            case "ad_impression_ad_revenue_roas_day6": .adImpressionAdRevenueRoasDay6
            case "add_billing": .addBilling
            case "add_billing_rate": .addBillingRate
            case "add_payment_info": .addPaymentInfo
            case "add_payment_info_rate": .addPaymentInfoRate
            case "add_to_wishlist": .addToWishlist
            case "add_to_wishlist_rate": .addToWishlistRate
            case "ads_impression_events": .adsImpressionEvents
            case "anchor_click_rate": .anchorClickRate
            case "anchor_clicks": .anchorClicks
            case "app_event_add_to_cart": .appEventAddToCart
            case "app_event_add_to_cart_rate": .appEventAddToCartRate
            case "app_install": .appInstall
            case "average_video_play": .averageVideoPlay
            case "avg_value_per_pageview": .avgValuePerPageview
            case "button_click": .buttonClick
            case "button_click_rate": .buttonClickRate
            case "checkout": .checkout
            case "checkout_rate": .checkoutRate
            case "clicks": .clicks
            case "clicks_on_hashtag_challenge": .clicksOnHashtagChallenge
            case "clicks_on_music_disc": .clicksOnMusicDisc
            case "comments": .comments
            case "complete_payment": .completePayment
            case "complete_payment_rate": .completePaymentRate
            case "complete_payment_roas": .completePaymentRoas
            case "complete_tutorial": .completeTutorial
            case "complete_tutorial_rate": .completeTutorialRate
            case "conversion": .conversion
            case "conversion_rate_v2": .conversionRateV2
            case "cost_per_achieve_level": .costPerAchieveLevel
            case "cost_per_add_billing": .costPerAddBilling
            case "cost_per_add_payment_info": .costPerAddPaymentInfo
            case "cost_per_add_to_wishlist": .costPerAddToWishlist
            case "cost_per_app_event_add_to_cart": .costPerAppEventAddToCart
            case "cost_per_app_install": .costPerAppInstall
            case "cost_per_button_click": .costPerButtonClick
            case "cost_per_checkout": .costPerCheckout
            case "cost_per_complete_payment": .costPerCompletePayment
            case "cost_per_complete_tutorial": .costPerCompleteTutorial
            case "cost_per_conversion": .costPerConversion
            case "cost_per_create_gamerole": .costPerCreateGamerole
            case "cost_per_create_group": .costPerCreateGroup
            case "cost_per_cta_app_install": .costPerCtaAppInstall
            case "cost_per_cta_conversion": .costPerCtaConversion
            case "cost_per_cta_purchase": .costPerCtaPurchase
            case "cost_per_cta_registration": .costPerCtaRegistration
            case "cost_per_custom_app_event": .costPerCustomAppEvent
            case "cost_per_custom_page_event": .costPerCustomPageEvent
            case "cost_per_day7_retention": .costPerDay7Retention
            case "cost_per_download_start": .costPerDownloadStart
            case "cost_per_engaged_view_through_conversion": .costPerEngagedViewThroughConversion
            case "cost_per_evta_app_install": .costPerEvtaAppInstall
            case "cost_per_evta_payments_completed": .costPerEvtaPaymentsCompleted
            case "cost_per_evta_purchase": .costPerEvtaPurchase
            case "cost_per_evta_registration": .costPerEvtaRegistration
            case "cost_per_form": .costPerForm
            case "cost_per_in_app_ad_click": .costPerInAppAdClick
            case "cost_per_in_app_ad_impr": .costPerInAppAdImpr
            case "cost_per_initiate_checkout": .costPerInitiateCheckout
            case "cost_per_ix_button_click_count": .costPerIxButtonClickCount
            case "cost_per_ix_page_view_count": .costPerIxPageViewCount
            case "cost_per_ix_product_click_count": .costPerIxProductClickCount
            case "cost_per_join_group": .costPerJoinGroup
            case "cost_per_landing_page_view": .costPerLandingPageView
            case "cost_per_launch_app": .costPerLaunchApp
            case "cost_per_loan_apply": .costPerLoanApply
            case "cost_per_loan_credit": .costPerLoanCredit
            case "cost_per_loan_disbursement": .costPerLoanDisbursement
            case "cost_per_login": .costPerLogin
            case "cost_per_next_day_open": .costPerNextDayOpen
            case "cost_per_offline_add_payment_info_event": .costPerOfflineAddPaymentInfoEvent
            case "cost_per_offline_add_to_cart_event": .costPerOfflineAddToCartEvent
            case "cost_per_offline_add_to_wishlist_event": .costPerOfflineAddToWishlistEvent
            case "cost_per_offline_click_button_event": .costPerOfflineClickButtonEvent
            case "cost_per_offline_complete_registration_event": .costPerOfflineCompleteRegistrationEvent
            case "cost_per_offline_contact_event": .costPerOfflineContactEvent
            case "cost_per_offline_download_event": .costPerOfflineDownloadEvent
            case "cost_per_offline_form_event": .costPerOfflineFormEvent
            case "cost_per_offline_initiate_checkout_event": .costPerOfflineInitiateCheckoutEvent
            case "cost_per_offline_place_order_event": .costPerOfflinePlaceOrderEvent
            case "cost_per_offline_search_event": .costPerOfflineSearchEvent
            case "cost_per_offline_shopping_event": .costPerOfflineShoppingEvent
            case "cost_per_offline_subscribe_event": .costPerOfflineSubscribeEvent
            case "cost_per_offline_view_content_event": .costPerOfflineViewContentEvent
            case "cost_per_on_web_add_to_wishlist": .costPerOnWebAddToWishlist
            case "cost_per_on_web_order": .costPerOnWebOrder
            case "cost_per_on_web_subscribe": .costPerOnWebSubscribe
            case "cost_per_online_consult": .costPerOnlineConsult
            case "cost_per_onsite_add_billing": .costPerOnsiteAddBilling
            case "cost_per_onsite_add_to_wishlist": .costPerOnsiteAddToWishlist
            case "cost_per_onsite_destination_visit": .costPerOnsiteDestinationVisit
            case "cost_per_onsite_download_start": .costPerOnsiteDownloadStart
            case "cost_per_onsite_form": .costPerOnsiteForm
            case "cost_per_onsite_initiate_checkout_count": .costPerOnsiteInitiateCheckoutCount
            case "cost_per_onsite_on_web_cart": .costPerOnsiteOnWebCart
            case "cost_per_onsite_on_web_detail": .costPerOnsiteOnWebDetail
            case "cost_per_onsite_shopping": .costPerOnsiteShopping
            case "cost_per_page_content_view_event": .costPerPageContentViewEvent
            case "cost_per_page_event_search": .costPerPageEventSearch
            case "cost_per_pageview": .costPerPageview
            case "cost_per_purchase": .costPerPurchase
            case "cost_per_ratings": .costPerRatings
            case "cost_per_registration": .costPerRegistration
            case "cost_per_sales_lead": .costPerSalesLead
            case "cost_per_search": .costPerSearch
            case "cost_per_spend_credits": .costPerSpendCredits
            case "cost_per_start_trial": .costPerStartTrial
            case "cost_per_subscribe": .costPerSubscribe
            case "cost_per_total_achieve_level": .costPerTotalAchieveLevel
            case "cost_per_total_add_to_wishlist": .costPerTotalAddToWishlist
            case "cost_per_total_app_event_add_to_cart": .costPerTotalAppEventAddToCart
            case "cost_per_total_checkout": .costPerTotalCheckout
            case "cost_per_total_complete_tutorial": .costPerTotalCompleteTutorial
            case "cost_per_total_create_gamerole": .costPerTotalCreateGamerole
            case "cost_per_total_create_group": .costPerTotalCreateGroup
            case "cost_per_total_day7_retention": .costPerTotalDay7Retention
            case "cost_per_total_in_app_ad_click": .costPerTotalInAppAdClick
            case "cost_per_total_in_app_ad_impr": .costPerTotalInAppAdImpr
            case "cost_per_total_join_group": .costPerTotalJoinGroup
            case "cost_per_total_launch_app": .costPerTotalLaunchApp
            case "cost_per_total_loan_apply": .costPerTotalLoanApply
            case "cost_per_total_loan_credit": .costPerTotalLoanCredit
            case "cost_per_total_loan_disbursement": .costPerTotalLoanDisbursement
            case "cost_per_total_login": .costPerTotalLogin
            case "cost_per_total_next_day_open": .costPerTotalNextDayOpen
            case "cost_per_total_purchase": .costPerTotalPurchase
            case "cost_per_total_ratings": .costPerTotalRatings
            case "cost_per_total_registration": .costPerTotalRegistration
            case "cost_per_total_sales_lead": .costPerTotalSalesLead
            case "cost_per_total_search": .costPerTotalSearch
            case "cost_per_total_spend_credits": .costPerTotalSpendCredits
            case "cost_per_total_start_trial": .costPerTotalStartTrial
            case "cost_per_total_subscribe": .costPerTotalSubscribe
            case "cost_per_total_unlock_achievement": .costPerTotalUnlockAchievement
            case "cost_per_total_view_content": .costPerTotalViewContent
            case "cost_per_unique_ad_impression_event": .costPerUniqueAdImpressionEvent
            case "cost_per_unique_custom_app_event": .costPerUniqueCustomAppEvent
            case "cost_per_unlock_achievement": .costPerUnlockAchievement
            case "cost_per_user_registration": .costPerUserRegistration
            case "cost_per_view_content": .costPerViewContent
            case "cost_per_vta_app_install": .costPerVtaAppInstall
            case "cost_per_vta_conversion": .costPerVtaConversion
            case "cost_per_vta_payments_completed": .costPerVtaPaymentsCompleted
            case "cost_per_vta_purchase": .costPerVtaPurchase
            case "cost_per_vta_registration": .costPerVtaRegistration
            case "cost_per_web_event_add_to_cart": .costPerWebEventAddToCart
            case "cost_pre_ad_impression_event": .costPreAdImpressionEvent
            case "cost_total_add_payment_info": .costTotalAddPaymentInfo
            case "countdown_sticker_recall_clicks": .countdownStickerRecallClicks
            case "cpc": .cpc
            case "cpm": .cpm
            case "create_gamerole": .createGamerole
            case "create_gamerole_rate": .createGameroleRate
            case "create_group": .createGroup
            case "create_group_rate": .createGroupRate
            case "cta_app_install": .ctaAppInstall
            case "cta_conversion": .ctaConversion
            case "cta_purchase": .ctaPurchase
            case "cta_registration": .ctaRegistration
            case "ctr": .ctr
            case "custom_app_event_rate": .customAppEventRate
            case "custom_app_events": .customAppEvents
            case "custom_app_events_value": .customAppEventsValue
            case "custom_page_event_rate": .customPageEventRate
            case "custom_page_events": .customPageEvents
            case "custom_page_events_value": .customPageEventsValue
            case "customized_ad_impression_event_rate": .customizedAdImpressionEventRate
            case "day7_retention": .day7Retention
            case "day7_retention_rate": .day7RetentionRate
            case "download_start": .downloadStart
            case "download_start_rate": .downloadStartRate
            case "duet_clicks": .duetClicks
            case "engaged_view": .engagedView
            case "engaged_view_15s": .engagedView15S
            case "engaged_view_through_conversions": .engagedViewThroughConversions
            case "engagement_rate": .engagementRate
            case "engagements": .engagements
            case "evta_app_install": .evtaAppInstall
            case "evta_payments_completed": .evtaPaymentsCompleted
            case "evta_purchase": .evtaPurchase
            case "evta_registration": .evtaRegistration
            case "follows": .follows
            case "form": .form
            case "form_rate": .formRate
            case "gross_impressions": .grossImpressions
            case "impressions": .impressions
            case "in_app_ad_click": .inAppAdClick
            case "in_app_ad_click_rate": .inAppAdClickRate
            case "in_app_ad_impr": .inAppAdImpr
            case "in_app_ad_impr_rate": .inAppAdImprRate
            case "initiate_checkout": .initiateCheckout
            case "initiate_checkout_rate": .initiateCheckoutRate
            case "interactive_add_on_activity_clicks": .interactiveAddOnActivityClicks
            case "interactive_add_on_destination_clicks": .interactiveAddOnDestinationClicks
            case "interactive_add_on_impressions": .interactiveAddOnImpressions
            case "interactive_add_on_option_a_clicks": .interactiveAddOnOptionAClicks
            case "interactive_add_on_option_b_clicks": .interactiveAddOnOptionBClicks
            case "ix_average_video_play": .ixAverageVideoPlay
            case "ix_button_click_count": .ixButtonClickCount
            case "ix_button_click_count_rate": .ixButtonClickCountRate
            case "ix_page_duration_avg": .ixPageDurationAvg
            case "ix_page_view_count": .ixPageViewCount
            case "ix_page_view_count_rate": .ixPageViewCountRate
            case "ix_page_viewrate_avg": .ixPageViewrateAvg
            case "ix_product_click_count": .ixProductClickCount
            case "ix_product_click_count_rate": .ixProductClickCountRate
            case "ix_video_views": .ixVideoViews
            case "ix_video_views_p100": .ixVideoViewsP100
            case "ix_video_views_p25": .ixVideoViewsP25
            case "ix_video_views_p50": .ixVideoViewsP50
            case "ix_video_views_p75": .ixVideoViewsP75
            case "join_group": .joinGroup
            case "join_group_rate": .joinGroupRate
            case "landing_page_view_rate": .landingPageViewRate
            case "launch_app": .launchApp
            case "launch_app_rate": .launchAppRate
            case "likes": .likes
            case "live_effective_views": .liveEffectiveViews
            case "live_product_clicks": .liveProductClicks
            case "live_views": .liveViews
            case "loan_apply": .loanApply
            case "loan_apply_rate": .loanApplyRate
            case "loan_credit": .loanCredit
            case "loan_credit_rate": .loanCreditRate
            case "loan_disbursement": .loanDisbursement
            case "loan_disbursement_rate": .loanDisbursementRate
            case "login": .login
            case "login_rate": .loginRate
            case "messaging_conversation_rate_instant_messaging_app": .messagingConversationRateInstantMessagingApp
            case "messaging_conversation_rate_tiktok_direct_message": .messagingConversationRateTiktokDirectMessage
            case "messaging_cost_per_conversation_instant_messaging_app": .messagingCostPerConversationInstantMessagingApp
            case "messaging_cost_per_conversation_tiktok_direct_message": .messagingCostPerConversationTiktokDirectMessage
            case "messaging_total_conversation_instant_messaging_app": .messagingTotalConversationInstantMessagingApp
            case "messaging_total_conversation_tiktok_direct_message": .messagingTotalConversationTiktokDirectMessage
            case "next_day_open": .nextDayOpen
            case "next_day_open_rate": .nextDayOpenRate
            case "offline_add_payment_info_event_rate": .offlineAddPaymentInfoEventRate
            case "offline_add_payment_info_events": .offlineAddPaymentInfoEvents
            case "offline_add_payment_info_events_value": .offlineAddPaymentInfoEventsValue
            case "offline_add_to_cart_event_rate": .offlineAddToCartEventRate
            case "offline_add_to_cart_events": .offlineAddToCartEvents
            case "offline_add_to_cart_events_value": .offlineAddToCartEventsValue
            case "offline_add_to_wishlist_event_rate": .offlineAddToWishlistEventRate
            case "offline_add_to_wishlist_events": .offlineAddToWishlistEvents
            case "offline_add_to_wishlist_events_value": .offlineAddToWishlistEventsValue
            case "offline_application_approval": .offlineApplicationApproval
            case "offline_application_approval_rate": .offlineApplicationApprovalRate
            case "offline_click_button_event_rate": .offlineClickButtonEventRate
            case "offline_click_button_events": .offlineClickButtonEvents
            case "offline_click_button_events_value": .offlineClickButtonEventsValue
            case "offline_complete_registration_event_rate": .offlineCompleteRegistrationEventRate
            case "offline_complete_registration_events": .offlineCompleteRegistrationEvents
            case "offline_complete_registration_events_value": .offlineCompleteRegistrationEventsValue
            case "offline_contact_event_rate": .offlineContactEventRate
            case "offline_contact_events": .offlineContactEvents
            case "offline_contact_events_value": .offlineContactEventsValue
            case "offline_cost_per_application_approval": .offlineCostPerApplicationApproval
            case "offline_cost_per_crm_event": .offlineCostPerCrmEvent
            case "offline_cost_per_custom_event": .offlineCostPerCustomEvent
            case "offline_cost_per_customize_product": .offlineCostPerCustomizeProduct
            case "offline_cost_per_find_location": .offlineCostPerFindLocation
            case "offline_cost_per_preferred_lead": .offlineCostPerPreferredLead
            case "offline_cost_per_schedule": .offlineCostPerSchedule
            case "offline_cost_per_start_trial": .offlineCostPerStartTrial
            case "offline_cost_per_submit_application": .offlineCostPerSubmitApplication
            case "offline_crm_event_rate": .offlineCrmEventRate
            case "offline_crm_event_value": .offlineCrmEventValue
            case "offline_custom_event_rate": .offlineCustomEventRate
            case "offline_customize_product_rate": .offlineCustomizeProductRate
            case "offline_download_event_rate": .offlineDownloadEventRate
            case "offline_download_events": .offlineDownloadEvents
            case "offline_download_events_value": .offlineDownloadEventsValue
            case "offline_find_location_rate": .offlineFindLocationRate
            case "offline_form_event_rate": .offlineFormEventRate
            case "offline_form_events": .offlineFormEvents
            case "offline_form_events_value": .offlineFormEventsValue
            case "offline_initiate_checkout_event_rate": .offlineInitiateCheckoutEventRate
            case "offline_initiate_checkout_events": .offlineInitiateCheckoutEvents
            case "offline_initiate_checkout_events_value": .offlineInitiateCheckoutEventsValue
            case "offline_place_order_event_rate": .offlinePlaceOrderEventRate
            case "offline_place_order_events": .offlinePlaceOrderEvents
            case "offline_place_order_events_value": .offlinePlaceOrderEventsValue
            case "offline_preferred_lead_rate": .offlinePreferredLeadRate
            case "offline_preferred_leads": .offlinePreferredLeads
            case "offline_schedule_rate": .offlineScheduleRate
            case "offline_search_event_rate": .offlineSearchEventRate
            case "offline_search_events": .offlineSearchEvents
            case "offline_search_events_value": .offlineSearchEventsValue
            case "offline_shopping_event_rate": .offlineShoppingEventRate
            case "offline_shopping_events": .offlineShoppingEvents
            case "offline_shopping_events_roas": .offlineShoppingEventsRoas
            case "offline_shopping_events_value": .offlineShoppingEventsValue
            case "offline_start_trial_rate": .offlineStartTrialRate
            case "offline_submit_application_rate": .offlineSubmitApplicationRate
            case "offline_subscribe_event_rate": .offlineSubscribeEventRate
            case "offline_subscribe_events": .offlineSubscribeEvents
            case "offline_subscribe_events_value": .offlineSubscribeEventsValue
            case "offline_total_application_approval_value": .offlineTotalApplicationApprovalValue
            case "offline_total_crm_events": .offlineTotalCrmEvents
            case "offline_total_custom_event_value": .offlineTotalCustomEventValue
            case "offline_total_custom_events": .offlineTotalCustomEvents
            case "offline_total_customize_product": .offlineTotalCustomizeProduct
            case "offline_total_customize_product_value": .offlineTotalCustomizeProductValue
            case "offline_total_find_location": .offlineTotalFindLocation
            case "offline_total_find_location_value": .offlineTotalFindLocationValue
            case "offline_total_schedule": .offlineTotalSchedule
            case "offline_total_schedule_value": .offlineTotalScheduleValue
            case "offline_total_start_trial": .offlineTotalStartTrial
            case "offline_total_start_trial_value": .offlineTotalStartTrialValue
            case "offline_total_submit_application": .offlineTotalSubmitApplication
            case "offline_total_submit_application_value": .offlineTotalSubmitApplicationValue
            case "offline_value_per_application_approval": .offlineValuePerApplicationApproval
            case "offline_value_per_crm_event": .offlineValuePerCrmEvent
            case "offline_value_per_custom_event": .offlineValuePerCustomEvent
            case "offline_value_per_customize_product": .offlineValuePerCustomizeProduct
            case "offline_value_per_find_location": .offlineValuePerFindLocation
            case "offline_value_per_schedule": .offlineValuePerSchedule
            case "offline_value_per_start_trial": .offlineValuePerStartTrial
            case "offline_value_per_submit_application": .offlineValuePerSubmitApplication
            case "offline_view_content_event_rate": .offlineViewContentEventRate
            case "offline_view_content_events": .offlineViewContentEvents
            case "offline_view_content_events_value": .offlineViewContentEventsValue
            case "on_web_add_to_wishlist": .onWebAddToWishlist
            case "on_web_add_to_wishlist_per_click": .onWebAddToWishlistPerClick
            case "on_web_order": .onWebOrder
            case "on_web_order_rate": .onWebOrderRate
            case "on_web_subscribe": .onWebSubscribe
            case "on_web_subscribe_per_click": .onWebSubscribePerClick
            case "online_consult": .onlineConsult
            case "online_consult_rate": .onlineConsultRate
            case "onsite_active_by_conversion_time": .onsiteActiveByConversionTime
            case "onsite_ad_impression_ad_revenue_calendar_day0": .onsiteAdImpressionAdRevenueCalendarDay0
            case "onsite_ad_impression_ad_revenue_calendar_day13": .onsiteAdImpressionAdRevenueCalendarDay13
            case "onsite_ad_impression_ad_revenue_calendar_day6": .onsiteAdImpressionAdRevenueCalendarDay6
            case "onsite_ad_impression_ad_revenue_day0": .onsiteAdImpressionAdRevenueDay0
            case "onsite_ad_impression_ad_revenue_day13": .onsiteAdImpressionAdRevenueDay13
            case "onsite_ad_impression_ad_revenue_day6": .onsiteAdImpressionAdRevenueDay6
            case "onsite_ad_impression_ad_revenue_roas_calendar_day0": .onsiteAdImpressionAdRevenueRoasCalendarDay0
            case "onsite_ad_impression_ad_revenue_roas_calendar_day13": .onsiteAdImpressionAdRevenueRoasCalendarDay13
            case "onsite_ad_impression_ad_revenue_roas_calendar_day6": .onsiteAdImpressionAdRevenueRoasCalendarDay6
            case "onsite_ad_impression_ad_revenue_roas_day0": .onsiteAdImpressionAdRevenueRoasDay0
            case "onsite_ad_impression_ad_revenue_roas_day13": .onsiteAdImpressionAdRevenueRoasDay13
            case "onsite_ad_impression_ad_revenue_roas_day6": .onsiteAdImpressionAdRevenueRoasDay6
            case "onsite_ad_impression_rate": .onsiteAdImpressionRate
            case "onsite_add_billing": .onsiteAddBilling
            case "onsite_add_billing_rate": .onsiteAddBillingRate
            case "onsite_add_to_cart_rate": .onsiteAddToCartRate
            case "onsite_add_to_wishlist": .onsiteAddToWishlist
            case "onsite_add_to_wishlist_rate": .onsiteAddToWishlistRate
            case "onsite_checkout_initiation_rate": .onsiteCheckoutInitiationRate
            case "onsite_cost_per_active": .onsiteCostPerActive
            case "onsite_cost_per_active_by_conversion_time": .onsiteCostPerActiveByConversionTime
            case "onsite_cost_per_add_to_cart": .onsiteCostPerAddToCart
            case "onsite_cost_per_checkout_initiation": .onsiteCostPerCheckoutInitiation
            case "onsite_cost_per_product_details_page_view": .onsiteCostPerProductDetailsPageView
            case "onsite_cost_per_purchase": .onsiteCostPerPurchase
            case "onsite_cost_per_total_ad_impression": .onsiteCostPerTotalAdImpression
            case "onsite_cost_per_total_launch": .onsiteCostPerTotalLaunch
            case "onsite_cost_per_total_registration": .onsiteCostPerTotalRegistration
            case "onsite_cost_per_unique_ad_impression": .onsiteCostPerUniqueAdImpression
            case "onsite_cost_per_unique_launch": .onsiteCostPerUniqueLaunch
            case "onsite_cost_per_unique_purchase": .onsiteCostPerUniquePurchase
            case "onsite_cost_per_unique_registration": .onsiteCostPerUniqueRegistration
            case "onsite_destination_visit_rate": .onsiteDestinationVisitRate
            case "onsite_destination_visits": .onsiteDestinationVisits
            case "onsite_download_start": .onsiteDownloadStart
            case "onsite_download_start_rate": .onsiteDownloadStartRate
            case "onsite_form": .onsiteForm
            case "onsite_form_rate": .onsiteFormRate
            case "onsite_initiate_checkout_count": .onsiteInitiateCheckoutCount
            case "onsite_initiate_checkout_count_rate": .onsiteInitiateCheckoutCountRate
            case "onsite_launch_rate": .onsiteLaunchRate
            case "onsite_on_web_cart": .onsiteOnWebCart
            case "onsite_on_web_cart_rate": .onsiteOnWebCartRate
            case "onsite_on_web_detail": .onsiteOnWebDetail
            case "onsite_on_web_detail_rate": .onsiteOnWebDetailRate
            case "onsite_product_details_page_view_rate": .onsiteProductDetailsPageViewRate
            case "onsite_purchase_rate": .onsitePurchaseRate
            case "onsite_purchase_roas_calendar_day0": .onsitePurchaseRoasCalendarDay0
            case "onsite_purchase_roas_calendar_day13": .onsitePurchaseRoasCalendarDay13
            case "onsite_purchase_roas_calendar_day6": .onsitePurchaseRoasCalendarDay6
            case "onsite_purchase_roas_day0": .onsitePurchaseRoasDay0
            case "onsite_purchase_roas_day13": .onsitePurchaseRoasDay13
            case "onsite_purchase_roas_day6": .onsitePurchaseRoasDay6
            case "onsite_purchase_value_calendar_day0": .onsitePurchaseValueCalendarDay0
            case "onsite_purchase_value_calendar_day13": .onsitePurchaseValueCalendarDay13
            case "onsite_purchase_value_calendar_day6": .onsitePurchaseValueCalendarDay6
            case "onsite_purchase_value_day0": .onsitePurchaseValueDay0
            case "onsite_purchase_value_day13": .onsitePurchaseValueDay13
            case "onsite_purchase_value_day6": .onsitePurchaseValueDay6
            case "onsite_purchases_roas": .onsitePurchasesRoas
            case "onsite_registration_rate": .onsiteRegistrationRate
            case "onsite_shopping": .onsiteShopping
            case "onsite_shopping_rate": .onsiteShoppingRate
            case "onsite_shopping_roas": .onsiteShoppingRoas
            case "onsite_total_active": .onsiteTotalActive
            case "onsite_total_ad_impression": .onsiteTotalAdImpression
            case "onsite_total_ad_impression_value": .onsiteTotalAdImpressionValue
            case "onsite_total_add_to_cart": .onsiteTotalAddToCart
            case "onsite_total_add_to_cart_value": .onsiteTotalAddToCartValue
            case "onsite_total_checkout_initiation": .onsiteTotalCheckoutInitiation
            case "onsite_total_checkout_initiation_value": .onsiteTotalCheckoutInitiationValue
            case "onsite_total_filtered_out_form_submission": .onsiteTotalFilteredOutFormSubmission
            case "onsite_total_launch": .onsiteTotalLaunch
            case "onsite_total_product_details_page_view": .onsiteTotalProductDetailsPageView
            case "onsite_total_product_details_page_view_value": .onsiteTotalProductDetailsPageViewValue
            case "onsite_total_purchase": .onsiteTotalPurchase
            case "onsite_total_purchase_value": .onsiteTotalPurchaseValue
            case "onsite_total_registration": .onsiteTotalRegistration
            case "onsite_unique_ad_impression": .onsiteUniqueAdImpression
            case "onsite_unique_launch": .onsiteUniqueLaunch
            case "onsite_unique_purchase": .onsiteUniquePurchase
            case "onsite_unique_registration": .onsiteUniqueRegistration
            case "onsite_value_per_ad_impression_value": .onsiteValuePerAdImpressionValue
            case "onsite_value_per_add_to_cart": .onsiteValuePerAddToCart
            case "onsite_value_per_checkout_initiation": .onsiteValuePerCheckoutInitiation
            case "onsite_value_per_product_details_page_view": .onsiteValuePerProductDetailsPageView
            case "onsite_value_per_purchase": .onsiteValuePerPurchase
            case "page_content_view_event_rate": .pageContentViewEventRate
            case "page_content_view_events": .pageContentViewEvents
            case "page_event_search": .pageEventSearch
            case "page_event_search_rate": .pageEventSearchRate
            case "pageview_rate": .pageviewRate
            case "paid_engaged_view": .paidEngagedView
            case "paid_engaged_view_15s": .paidEngagedView15S
            case "paid_engagement_engaged_view": .paidEngagementEngagedView
            case "paid_engagement_engaged_view_15s": .paidEngagementEngagedView15S
            case "playable_download_button_click_count": .playableDownloadButtonClickCount
            case "playable_first_scene_view_count": .playableFirstSceneViewCount
            case "playable_page_view_count": .playablePageViewCount
            case "playable_second_scene_view_count": .playableSecondSceneViewCount
            case "playable_third_scene_view_count": .playableThirdSceneViewCount
            case "product_clicks": .productClicks
            case "product_cta": .productCta
            case "product_impressions": .productImpressions
            case "profile_visits": .profileVisits
            case "profile_visits_rate": .profileVisitsRate
            case "purchase": .purchase
            case "purchase_rate": .purchaseRate
            case "ratings": .ratings
            case "ratings_rate": .ratingsRate
            case "real_time_app_install": .realTimeAppInstall
            case "real_time_app_install_cost": .realTimeAppInstallCost
            case "real_time_conversion": .realTimeConversion
            case "real_time_conversion_rate_v2": .realTimeConversionRateV2
            case "real_time_cost_per_conversion": .realTimeCostPerConversion
            case "registration": .registration
            case "registration_rate": .registrationRate
            case "sales_lead": .salesLead
            case "sales_lead_rate": .salesLeadRate
            case "search": .search
            case "search_rate": .searchRate
            case "shares": .shares
            case "shop_gross_revenue_by_order_submission": .shopGrossRevenueByOrderSubmission
            case "shop_total_items_purchased": .shopTotalItemsPurchased
            case "shop_total_purchase_by_order_submission": .shopTotalPurchaseByOrderSubmission
            case "single_image_ctr": .singleImageCtr
            case "single_image_impression_rate": .singleImageImpressionRate
            case "single_image_impressions": .singleImageImpressions
            case "skan_achieve_level": .skanAchieveLevel
            case "skan_achieve_level_rate": .skanAchieveLevelRate
            case "skan_add_payment_info": .skanAddPaymentInfo
            case "skan_add_payment_info_rate": .skanAddPaymentInfoRate
            case "skan_add_to_cart": .skanAddToCart
            case "skan_add_to_cart_rate": .skanAddToCartRate
            case "skan_add_to_wishlist": .skanAddToWishlist
            case "skan_add_to_wishlist_rate": .skanAddToWishlistRate
            case "skan_app_install": .skanAppInstall
            case "skan_app_install_withheld": .skanAppInstallWithheld
            case "skan_checkout": .skanCheckout
            case "skan_checkout_rate": .skanCheckoutRate
            case "skan_complete_tutorial": .skanCompleteTutorial
            case "skan_complete_tutorial_rate": .skanCompleteTutorialRate
            case "skan_conversion": .skanConversion
            case "skan_conversion_rate_v2": .skanConversionRateV2
            case "skan_cost_per_achieve_level": .skanCostPerAchieveLevel
            case "skan_cost_per_add_payment_info": .skanCostPerAddPaymentInfo
            case "skan_cost_per_add_to_cart": .skanCostPerAddToCart
            case "skan_cost_per_add_to_wishlist": .skanCostPerAddToWishlist
            case "skan_cost_per_app_install": .skanCostPerAppInstall
            case "skan_cost_per_checkout": .skanCostPerCheckout
            case "skan_cost_per_complete_tutorial": .skanCostPerCompleteTutorial
            case "skan_cost_per_conversion": .skanCostPerConversion
            case "skan_cost_per_create_gamerole": .skanCostPerCreateGamerole
            case "skan_cost_per_create_group": .skanCostPerCreateGroup
            case "skan_cost_per_cta_app_install": .skanCostPerCtaAppInstall
            case "skan_cost_per_cta_conversion": .skanCostPerCtaConversion
            case "skan_cost_per_cta_purchase": .skanCostPerCtaPurchase
            case "skan_cost_per_cta_registration": .skanCostPerCtaRegistration
            case "skan_cost_per_in_app_ad_click": .skanCostPerInAppAdClick
            case "skan_cost_per_in_app_ad_impr": .skanCostPerInAppAdImpr
            case "skan_cost_per_join_group": .skanCostPerJoinGroup
            case "skan_cost_per_launch_app": .skanCostPerLaunchApp
            case "skan_cost_per_loan_apply": .skanCostPerLoanApply
            case "skan_cost_per_loan_credit": .skanCostPerLoanCredit
            case "skan_cost_per_loan_disbursement": .skanCostPerLoanDisbursement
            case "skan_cost_per_login": .skanCostPerLogin
            case "skan_cost_per_purchase": .skanCostPerPurchase
            case "skan_cost_per_ratings": .skanCostPerRatings
            case "skan_cost_per_registration": .skanCostPerRegistration
            case "skan_cost_per_result": .skanCostPerResult
            case "skan_cost_per_sales_lead": .skanCostPerSalesLead
            case "skan_cost_per_search": .skanCostPerSearch
            case "skan_cost_per_spend_credits": .skanCostPerSpendCredits
            case "skan_cost_per_start_trial": .skanCostPerStartTrial
            case "skan_cost_per_subscribe": .skanCostPerSubscribe
            case "skan_cost_per_total_achieve_level": .skanCostPerTotalAchieveLevel
            case "skan_cost_per_total_add_to_cart": .skanCostPerTotalAddToCart
            case "skan_cost_per_total_add_to_wishlist": .skanCostPerTotalAddToWishlist
            case "skan_cost_per_total_checkout": .skanCostPerTotalCheckout
            case "skan_cost_per_total_complete_tutorial": .skanCostPerTotalCompleteTutorial
            case "skan_cost_per_total_create_gamerole": .skanCostPerTotalCreateGamerole
            case "skan_cost_per_total_create_group": .skanCostPerTotalCreateGroup
            case "skan_cost_per_total_in_app_ad_click": .skanCostPerTotalInAppAdClick
            case "skan_cost_per_total_in_app_ad_impr": .skanCostPerTotalInAppAdImpr
            case "skan_cost_per_total_join_group": .skanCostPerTotalJoinGroup
            case "skan_cost_per_total_launch_app": .skanCostPerTotalLaunchApp
            case "skan_cost_per_total_loan_apply": .skanCostPerTotalLoanApply
            case "skan_cost_per_total_loan_credit": .skanCostPerTotalLoanCredit
            case "skan_cost_per_total_loan_disbursement": .skanCostPerTotalLoanDisbursement
            case "skan_cost_per_total_login": .skanCostPerTotalLogin
            case "skan_cost_per_total_purchase": .skanCostPerTotalPurchase
            case "skan_cost_per_total_ratings": .skanCostPerTotalRatings
            case "skan_cost_per_total_registration": .skanCostPerTotalRegistration
            case "skan_cost_per_total_sales_lead": .skanCostPerTotalSalesLead
            case "skan_cost_per_total_search": .skanCostPerTotalSearch
            case "skan_cost_per_total_spend_credits": .skanCostPerTotalSpendCredits
            case "skan_cost_per_total_start_trial": .skanCostPerTotalStartTrial
            case "skan_cost_per_total_subscribe": .skanCostPerTotalSubscribe
            case "skan_cost_per_total_unlock_achievement": .skanCostPerTotalUnlockAchievement
            case "skan_cost_per_total_view_content": .skanCostPerTotalViewContent
            case "skan_cost_per_unlock_achievement": .skanCostPerUnlockAchievement
            case "skan_cost_per_view_content": .skanCostPerViewContent
            case "skan_cost_per_vta_app_install": .skanCostPerVtaAppInstall
            case "skan_cost_per_vta_conversion": .skanCostPerVtaConversion
            case "skan_cost_per_vta_purchase": .skanCostPerVtaPurchase
            case "skan_cost_per_vta_registration": .skanCostPerVtaRegistration
            case "skan_cost_total_add_payment_info": .skanCostTotalAddPaymentInfo
            case "skan_create_gamerole": .skanCreateGamerole
            case "skan_create_gamerole_rate": .skanCreateGameroleRate
            case "skan_create_group": .skanCreateGroup
            case "skan_create_group_rate": .skanCreateGroupRate
            case "skan_cta_app_install": .skanCtaAppInstall
            case "skan_cta_conversion": .skanCtaConversion
            case "skan_cta_purchase": .skanCtaPurchase
            case "skan_cta_registration": .skanCtaRegistration
            case "skan_in_app_ad_click": .skanInAppAdClick
            case "skan_in_app_ad_click_rate": .skanInAppAdClickRate
            case "skan_in_app_ad_impr": .skanInAppAdImpr
            case "skan_in_app_ad_impr_rate": .skanInAppAdImprRate
            case "skan_join_group": .skanJoinGroup
            case "skan_join_group_rate": .skanJoinGroupRate
            case "skan_launch_app": .skanLaunchApp
            case "skan_launch_app_rate": .skanLaunchAppRate
            case "skan_loan_apply": .skanLoanApply
            case "skan_loan_apply_rate": .skanLoanApplyRate
            case "skan_loan_credit": .skanLoanCredit
            case "skan_loan_credit_rate": .skanLoanCreditRate
            case "skan_loan_disbursement": .skanLoanDisbursement
            case "skan_loan_disbursement_rate": .skanLoanDisbursementRate
            case "skan_login": .skanLogin
            case "skan_login_rate": .skanLoginRate
            case "skan_purchase": .skanPurchase
            case "skan_purchase_rate": .skanPurchaseRate
            case "skan_ratings": .skanRatings
            case "skan_ratings_rate": .skanRatingsRate
            case "skan_registration": .skanRegistration
            case "skan_registration_rate": .skanRegistrationRate
            case "skan_result": .skanResult
            case "skan_result_rate": .skanResultRate
            case "skan_sales_lead": .skanSalesLead
            case "skan_sales_lead_rate": .skanSalesLeadRate
            case "skan_search": .skanSearch
            case "skan_search_rate": .skanSearchRate
            case "skan_spend_credits": .skanSpendCredits
            case "skan_spend_credits_rate": .skanSpendCreditsRate
            case "skan_start_trial": .skanStartTrial
            case "skan_start_trial_rate": .skanStartTrialRate
            case "skan_subscribe": .skanSubscribe
            case "skan_subscribe_rate": .skanSubscribeRate
            case "skan_total_achieve_level": .skanTotalAchieveLevel
            case "skan_total_achieve_level_value": .skanTotalAchieveLevelValue
            case "skan_total_add_payment_info": .skanTotalAddPaymentInfo
            case "skan_total_add_to_cart": .skanTotalAddToCart
            case "skan_total_add_to_cart_value": .skanTotalAddToCartValue
            case "skan_total_add_to_wishlist": .skanTotalAddToWishlist
            case "skan_total_add_to_wishlist_value": .skanTotalAddToWishlistValue
            case "skan_total_checkout": .skanTotalCheckout
            case "skan_total_checkout_value": .skanTotalCheckoutValue
            case "skan_total_complete_tutorial": .skanTotalCompleteTutorial
            case "skan_total_complete_tutorial_value": .skanTotalCompleteTutorialValue
            case "skan_total_create_gamerole": .skanTotalCreateGamerole
            case "skan_total_create_gamerole_value": .skanTotalCreateGameroleValue
            case "skan_total_create_group": .skanTotalCreateGroup
            case "skan_total_create_group_value": .skanTotalCreateGroupValue
            case "skan_total_in_app_ad_click": .skanTotalInAppAdClick
            case "skan_total_in_app_ad_click_value": .skanTotalInAppAdClickValue
            case "skan_total_in_app_ad_impr": .skanTotalInAppAdImpr
            case "skan_total_in_app_ad_impr_value": .skanTotalInAppAdImprValue
            case "skan_total_join_group": .skanTotalJoinGroup
            case "skan_total_join_group_value": .skanTotalJoinGroupValue
            case "skan_total_launch_app": .skanTotalLaunchApp
            case "skan_total_loan_apply": .skanTotalLoanApply
            case "skan_total_loan_credit": .skanTotalLoanCredit
            case "skan_total_loan_disbursement": .skanTotalLoanDisbursement
            case "skan_total_login": .skanTotalLogin
            case "skan_total_purchase": .skanTotalPurchase
            case "skan_total_purchase_value": .skanTotalPurchaseValue
            case "skan_total_ratings": .skanTotalRatings
            case "skan_total_ratings_value": .skanTotalRatingsValue
            case "skan_total_registration": .skanTotalRegistration
            case "skan_total_repetitive_active_pay_roas": .skanTotalRepetitiveActivePayRoas
            case "skan_total_sales_lead": .skanTotalSalesLead
            case "skan_total_sales_lead_value": .skanTotalSalesLeadValue
            case "skan_total_search": .skanTotalSearch
            case "skan_total_spend_credits": .skanTotalSpendCredits
            case "skan_total_spend_credits_value": .skanTotalSpendCreditsValue
            case "skan_total_start_trial": .skanTotalStartTrial
            case "skan_total_subscribe": .skanTotalSubscribe
            case "skan_total_subscribe_value": .skanTotalSubscribeValue
            case "skan_total_unlock_achievement": .skanTotalUnlockAchievement
            case "skan_total_unlock_achievement_value": .skanTotalUnlockAchievementValue
            case "skan_total_view_content": .skanTotalViewContent
            case "skan_total_view_content_value": .skanTotalViewContentValue
            case "skan_unlock_achievement": .skanUnlockAchievement
            case "skan_unlock_achievement_rate": .skanUnlockAchievementRate
            case "skan_view_content": .skanViewContent
            case "skan_view_content_rate": .skanViewContentRate
            case "skan_vta_app_install": .skanVtaAppInstall
            case "skan_vta_conversion": .skanVtaConversion
            case "skan_vta_purchase": .skanVtaPurchase
            case "skan_vta_registration": .skanVtaRegistration
            case "sound_usage_clicks": .soundUsageClicks
            case "spend": .spend
            case "spend_credits": .spendCredits
            case "spend_credits_rate": .spendCreditsRate
            case "start_trial": .startTrial
            case "start_trial_rate": .startTrialRate
            case "stitch_clicks": .stitchClicks
            case "subscribe": .subscribe
            case "subscribe_rate": .subscribeRate
            case "total_achieve_level": .totalAchieveLevel
            case "total_achieve_level_value": .totalAchieveLevelValue
            case "total_active_pay_roas": .totalActivePayRoas
            case "total_ad_impression_events_value": .totalAdImpressionEventsValue
            case "total_ad_impression_roas": .totalAdImpressionRoas
            case "total_add_billing_value": .totalAddBillingValue
            case "total_add_payment_info": .totalAddPaymentInfo
            case "total_add_to_wishlist": .totalAddToWishlist
            case "total_add_to_wishlist_value": .totalAddToWishlistValue
            case "total_app_event_add_to_cart": .totalAppEventAddToCart
            case "total_app_event_add_to_cart_value": .totalAppEventAddToCartValue
            case "total_button_click_value": .totalButtonClickValue
            case "total_checkout": .totalCheckout
            case "total_checkout_value": .totalCheckoutValue
            case "total_complete_payment_rate": .totalCompletePaymentRate
            case "total_complete_tutorial": .totalCompleteTutorial
            case "total_complete_tutorial_value": .totalCompleteTutorialValue
            case "total_create_gamerole": .totalCreateGamerole
            case "total_create_gamerole_value": .totalCreateGameroleValue
            case "total_create_group": .totalCreateGroup
            case "total_create_group_value": .totalCreateGroupValue
            case "total_day7_retention": .totalDay7Retention
            case "total_day7_retention_value": .totalDay7RetentionValue
            case "total_download_start_value": .totalDownloadStartValue
            case "total_form_value": .totalFormValue
            case "total_in_app_ad_click": .totalInAppAdClick
            case "total_in_app_ad_click_value": .totalInAppAdClickValue
            case "total_in_app_ad_impr": .totalInAppAdImpr
            case "total_in_app_ad_impr_value": .totalInAppAdImprValue
            case "total_initiate_checkout_value": .totalInitiateCheckoutValue
            case "total_join_group": .totalJoinGroup
            case "total_join_group_value": .totalJoinGroupValue
            case "total_landing_page_view": .totalLandingPageView
            case "total_launch_app": .totalLaunchApp
            case "total_loan_apply": .totalLoanApply
            case "total_loan_credit": .totalLoanCredit
            case "total_loan_disbursement": .totalLoanDisbursement
            case "total_login": .totalLogin
            case "total_next_day_open": .totalNextDayOpen
            case "total_on_web_add_to_wishlist_value": .totalOnWebAddToWishlistValue
            case "total_on_web_order_value": .totalOnWebOrderValue
            case "total_on_web_subscribe_value": .totalOnWebSubscribeValue
            case "total_online_consult_value": .totalOnlineConsultValue
            case "total_onsite_add_billing_value": .totalOnsiteAddBillingValue
            case "total_onsite_add_to_wishlist_value": .totalOnsiteAddToWishlistValue
            case "total_onsite_form_value": .totalOnsiteFormValue
            case "total_onsite_initiate_checkout_count_value": .totalOnsiteInitiateCheckoutCountValue
            case "total_onsite_on_web_cart_value": .totalOnsiteOnWebCartValue
            case "total_onsite_on_web_detail_value": .totalOnsiteOnWebDetailValue
            case "total_onsite_shopping_value": .totalOnsiteShoppingValue
            case "total_page_event_search_value": .totalPageEventSearchValue
            case "total_page_view_content_events_value": .totalPageViewContentEventsValue
            case "total_pageview": .totalPageview
            case "total_purchase": .totalPurchase
            case "total_purchase_roas_day0": .totalPurchaseRoasDay0
            case "total_purchase_roas_day2": .totalPurchaseRoasDay2
            case "total_purchase_roas_day6": .totalPurchaseRoasDay6
            case "total_purchase_value": .totalPurchaseValue
            case "total_purchase_value_day0": .totalPurchaseValueDay0
            case "total_purchase_value_day2": .totalPurchaseValueDay2
            case "total_purchase_value_day6": .totalPurchaseValueDay6
            case "total_ratings": .totalRatings
            case "total_ratings_value": .totalRatingsValue
            case "total_registration": .totalRegistration
            case "total_sales_lead": .totalSalesLead
            case "total_sales_lead_value": .totalSalesLeadValue
            case "total_search": .totalSearch
            case "total_spend_credits": .totalSpendCredits
            case "total_spend_credits_value": .totalSpendCreditsValue
            case "total_start_trial": .totalStartTrial
            case "total_subscribe": .totalSubscribe
            case "total_subscribe_value": .totalSubscribeValue
            case "total_unlock_achievement": .totalUnlockAchievement
            case "total_unlock_achievement_value": .totalUnlockAchievementValue
            case "total_user_registration_value": .totalUserRegistrationValue
            case "total_value_per_pageview": .totalValuePerPageview
            case "total_view_content": .totalViewContent
            case "total_view_content_value": .totalViewContentValue
            case "total_web_event_add_to_cart_value": .totalWebEventAddToCartValue
            case "tt_playlist_visit": .ttPlaylistVisit
            case "tt_playlist_visit_rate": .ttPlaylistVisitRate
            case "unique_ad_impression_events": .uniqueAdImpressionEvents
            case "unique_custom_app_events": .uniqueCustomAppEvents
            case "unlock_achievement": .unlockAchievement
            case "unlock_achievement_rate": .unlockAchievementRate
            case "user_registration": .userRegistration
            case "user_registration_rate": .userRegistrationRate
            case "value_per_ad_impression_event": .valuePerAdImpressionEvent
            case "value_per_add_billing": .valuePerAddBilling
            case "value_per_button_click": .valuePerButtonClick
            case "value_per_checkout": .valuePerCheckout
            case "value_per_complete_payment": .valuePerCompletePayment
            case "value_per_custom_app_event": .valuePerCustomAppEvent
            case "value_per_custom_page_event": .valuePerCustomPageEvent
            case "value_per_download_start": .valuePerDownloadStart
            case "value_per_form": .valuePerForm
            case "value_per_initiate_checkout": .valuePerInitiateCheckout
            case "value_per_offline_add_payment_info_event": .valuePerOfflineAddPaymentInfoEvent
            case "value_per_offline_add_to_cart_event": .valuePerOfflineAddToCartEvent
            case "value_per_offline_add_to_wishlist_event": .valuePerOfflineAddToWishlistEvent
            case "value_per_offline_click_button_event": .valuePerOfflineClickButtonEvent
            case "value_per_offline_complete_registration_event": .valuePerOfflineCompleteRegistrationEvent
            case "value_per_offline_contact_event": .valuePerOfflineContactEvent
            case "value_per_offline_download_event": .valuePerOfflineDownloadEvent
            case "value_per_offline_form_event": .valuePerOfflineFormEvent
            case "value_per_offline_initiate_checkout_event": .valuePerOfflineInitiateCheckoutEvent
            case "value_per_offline_place_order_event": .valuePerOfflinePlaceOrderEvent
            case "value_per_offline_search_event": .valuePerOfflineSearchEvent
            case "value_per_offline_shopping_event": .valuePerOfflineShoppingEvent
            case "value_per_offline_subscribe_event": .valuePerOfflineSubscribeEvent
            case "value_per_offline_view_content_event": .valuePerOfflineViewContentEvent
            case "value_per_on_web_add_to_wishlist": .valuePerOnWebAddToWishlist
            case "value_per_on_web_order": .valuePerOnWebOrder
            case "value_per_on_web_subscribe": .valuePerOnWebSubscribe
            case "value_per_online_consult": .valuePerOnlineConsult
            case "value_per_onsite_add_billing": .valuePerOnsiteAddBilling
            case "value_per_onsite_add_to_wishlist": .valuePerOnsiteAddToWishlist
            case "value_per_onsite_form": .valuePerOnsiteForm
            case "value_per_onsite_initiate_checkout_count": .valuePerOnsiteInitiateCheckoutCount
            case "value_per_onsite_on_web_cart": .valuePerOnsiteOnWebCart
            case "value_per_onsite_on_web_detail": .valuePerOnsiteOnWebDetail
            case "value_per_onsite_shopping": .valuePerOnsiteShopping
            case "value_per_page_content_view_event": .valuePerPageContentViewEvent
            case "value_per_page_event_search": .valuePerPageEventSearch
            case "value_per_total_achieve_level": .valuePerTotalAchieveLevel
            case "value_per_total_add_to_wishlist": .valuePerTotalAddToWishlist
            case "value_per_total_app_event_add_to_cart": .valuePerTotalAppEventAddToCart
            case "value_per_total_complete_tutorial": .valuePerTotalCompleteTutorial
            case "value_per_total_create_gamerole": .valuePerTotalCreateGamerole
            case "value_per_total_create_group": .valuePerTotalCreateGroup
            case "value_per_total_day7_retention": .valuePerTotalDay7Retention
            case "value_per_total_in_app_ad_click": .valuePerTotalInAppAdClick
            case "value_per_total_in_app_ad_impr": .valuePerTotalInAppAdImpr
            case "value_per_total_join_group": .valuePerTotalJoinGroup
            case "value_per_total_purchase": .valuePerTotalPurchase
            case "value_per_total_ratings": .valuePerTotalRatings
            case "value_per_total_sales_lead": .valuePerTotalSalesLead
            case "value_per_total_spend_credits": .valuePerTotalSpendCredits
            case "value_per_total_subscribe": .valuePerTotalSubscribe
            case "value_per_total_unlock_achievement": .valuePerTotalUnlockAchievement
            case "value_per_total_view_content": .valuePerTotalViewContent
            case "value_per_user_registration": .valuePerUserRegistration
            case "value_per_web_event_add_to_cart": .valuePerWebEventAddToCart
            case "video_play_actions": .videoPlayActions
            case "video_views_p100": .videoViewsP100
            case "video_views_p25": .videoViewsP25
            case "video_views_p50": .videoViewsP50
            case "video_views_p75": .videoViewsP75
            case "video_watched_2s": .videoWatched2S
            case "video_watched_6s": .videoWatched6S
            case "view_content": .viewContent
            case "view_content_rate": .viewContentRate
            case "vta_app_install": .vtaAppInstall
            case "vta_complete_payment": .vtaCompletePayment
            case "vta_complete_payment_roas": .vtaCompletePaymentRoas
            case "vta_complete_payment_value": .vtaCompletePaymentValue
            case "vta_conversion": .vtaConversion
            case "vta_purchase": .vtaPurchase
            case "vta_registration": .vtaRegistration
            case "web_event_add_to_cart": .webEventAddToCart
            case "web_event_add_to_cart_rate": .webEventAddToCartRate
            case "website_application_approval": .websiteApplicationApproval
            case "website_application_approval_rate": .websiteApplicationApprovalRate
            case "website_cost_per_application_approval": .websiteCostPerApplicationApproval
            case "website_cost_per_cta_purchase": .websiteCostPerCtaPurchase
            case "website_cost_per_customize_product": .websiteCostPerCustomizeProduct
            case "website_cost_per_engaged_session": .websiteCostPerEngagedSession
            case "website_cost_per_find_location": .websiteCostPerFindLocation
            case "website_cost_per_schedule": .websiteCostPerSchedule
            case "website_cost_per_start_trial": .websiteCostPerStartTrial
            case "website_cost_per_submit_application": .websiteCostPerSubmitApplication
            case "website_cta_purchase": .websiteCtaPurchase
            case "website_cta_purchase_roas": .websiteCtaPurchaseRoas
            case "website_cta_purchase_value": .websiteCtaPurchaseValue
            case "website_customize_product_rate": .websiteCustomizeProductRate
            case "website_engaged_session_rate": .websiteEngagedSessionRate
            case "website_find_location_rate": .websiteFindLocationRate
            case "website_schedule_rate": .websiteScheduleRate
            case "website_start_trial_rate": .websiteStartTrialRate
            case "website_submit_application_rate": .websiteSubmitApplicationRate
            case "website_total_application_approval_value": .websiteTotalApplicationApprovalValue
            case "website_total_customize_product": .websiteTotalCustomizeProduct
            case "website_total_customize_product_value": .websiteTotalCustomizeProductValue
            case "website_total_engaged_session": .websiteTotalEngagedSession
            case "website_total_find_location": .websiteTotalFindLocation
            case "website_total_find_location_value": .websiteTotalFindLocationValue
            case "website_total_schedule": .websiteTotalSchedule
            case "website_total_schedule_value": .websiteTotalScheduleValue
            case "website_total_start_trial": .websiteTotalStartTrial
            case "website_total_start_trial_value": .websiteTotalStartTrialValue
            case "website_total_submit_application": .websiteTotalSubmitApplication
            case "website_total_submit_application_value": .websiteTotalSubmitApplicationValue
            case "website_value_per_application_approval": .websiteValuePerApplicationApproval
            case "website_value_per_customize_product": .websiteValuePerCustomizeProduct
            case "website_value_per_find_location": .websiteValuePerFindLocation
            case "website_value_per_schedule": .websiteValuePerSchedule
            case "website_value_per_start_trial": .websiteValuePerStartTrial
            case "website_value_per_submit_application": .websiteValuePerSubmitApplication
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achieveLevel: "achieve_level"
        case .achieveLevelRate: "achieve_level_rate"
        case .adImpressionAdRevenueDay0: "ad_impression_ad_revenue_day0"
        case .adImpressionAdRevenueDay2: "ad_impression_ad_revenue_day2"
        case .adImpressionAdRevenueRoasDay0: "ad_impression_ad_revenue_roas_day0"
        case .adImpressionAdRevenueRoasDay2: "ad_impression_ad_revenue_roas_day2"
        case .adImpressionAdRevenueRoasDay6: "ad_impression_ad_revenue_roas_day6"
        case .addBilling: "add_billing"
        case .addBillingRate: "add_billing_rate"
        case .addPaymentInfo: "add_payment_info"
        case .addPaymentInfoRate: "add_payment_info_rate"
        case .addToWishlist: "add_to_wishlist"
        case .addToWishlistRate: "add_to_wishlist_rate"
        case .adsImpressionEvents: "ads_impression_events"
        case .anchorClickRate: "anchor_click_rate"
        case .anchorClicks: "anchor_clicks"
        case .appEventAddToCart: "app_event_add_to_cart"
        case .appEventAddToCartRate: "app_event_add_to_cart_rate"
        case .appInstall: "app_install"
        case .averageVideoPlay: "average_video_play"
        case .avgValuePerPageview: "avg_value_per_pageview"
        case .buttonClick: "button_click"
        case .buttonClickRate: "button_click_rate"
        case .checkout: "checkout"
        case .checkoutRate: "checkout_rate"
        case .clicks: "clicks"
        case .clicksOnHashtagChallenge: "clicks_on_hashtag_challenge"
        case .clicksOnMusicDisc: "clicks_on_music_disc"
        case .comments: "comments"
        case .completePayment: "complete_payment"
        case .completePaymentRate: "complete_payment_rate"
        case .completePaymentRoas: "complete_payment_roas"
        case .completeTutorial: "complete_tutorial"
        case .completeTutorialRate: "complete_tutorial_rate"
        case .conversion: "conversion"
        case .conversionRateV2: "conversion_rate_v2"
        case .costPerAchieveLevel: "cost_per_achieve_level"
        case .costPerAddBilling: "cost_per_add_billing"
        case .costPerAddPaymentInfo: "cost_per_add_payment_info"
        case .costPerAddToWishlist: "cost_per_add_to_wishlist"
        case .costPerAppEventAddToCart: "cost_per_app_event_add_to_cart"
        case .costPerAppInstall: "cost_per_app_install"
        case .costPerButtonClick: "cost_per_button_click"
        case .costPerCheckout: "cost_per_checkout"
        case .costPerCompletePayment: "cost_per_complete_payment"
        case .costPerCompleteTutorial: "cost_per_complete_tutorial"
        case .costPerConversion: "cost_per_conversion"
        case .costPerCreateGamerole: "cost_per_create_gamerole"
        case .costPerCreateGroup: "cost_per_create_group"
        case .costPerCtaAppInstall: "cost_per_cta_app_install"
        case .costPerCtaConversion: "cost_per_cta_conversion"
        case .costPerCtaPurchase: "cost_per_cta_purchase"
        case .costPerCtaRegistration: "cost_per_cta_registration"
        case .costPerCustomAppEvent: "cost_per_custom_app_event"
        case .costPerCustomPageEvent: "cost_per_custom_page_event"
        case .costPerDay7Retention: "cost_per_day7_retention"
        case .costPerDownloadStart: "cost_per_download_start"
        case .costPerEngagedViewThroughConversion: "cost_per_engaged_view_through_conversion"
        case .costPerEvtaAppInstall: "cost_per_evta_app_install"
        case .costPerEvtaPaymentsCompleted: "cost_per_evta_payments_completed"
        case .costPerEvtaPurchase: "cost_per_evta_purchase"
        case .costPerEvtaRegistration: "cost_per_evta_registration"
        case .costPerForm: "cost_per_form"
        case .costPerInAppAdClick: "cost_per_in_app_ad_click"
        case .costPerInAppAdImpr: "cost_per_in_app_ad_impr"
        case .costPerInitiateCheckout: "cost_per_initiate_checkout"
        case .costPerIxButtonClickCount: "cost_per_ix_button_click_count"
        case .costPerIxPageViewCount: "cost_per_ix_page_view_count"
        case .costPerIxProductClickCount: "cost_per_ix_product_click_count"
        case .costPerJoinGroup: "cost_per_join_group"
        case .costPerLandingPageView: "cost_per_landing_page_view"
        case .costPerLaunchApp: "cost_per_launch_app"
        case .costPerLoanApply: "cost_per_loan_apply"
        case .costPerLoanCredit: "cost_per_loan_credit"
        case .costPerLoanDisbursement: "cost_per_loan_disbursement"
        case .costPerLogin: "cost_per_login"
        case .costPerNextDayOpen: "cost_per_next_day_open"
        case .costPerOfflineAddPaymentInfoEvent: "cost_per_offline_add_payment_info_event"
        case .costPerOfflineAddToCartEvent: "cost_per_offline_add_to_cart_event"
        case .costPerOfflineAddToWishlistEvent: "cost_per_offline_add_to_wishlist_event"
        case .costPerOfflineClickButtonEvent: "cost_per_offline_click_button_event"
        case .costPerOfflineCompleteRegistrationEvent: "cost_per_offline_complete_registration_event"
        case .costPerOfflineContactEvent: "cost_per_offline_contact_event"
        case .costPerOfflineDownloadEvent: "cost_per_offline_download_event"
        case .costPerOfflineFormEvent: "cost_per_offline_form_event"
        case .costPerOfflineInitiateCheckoutEvent: "cost_per_offline_initiate_checkout_event"
        case .costPerOfflinePlaceOrderEvent: "cost_per_offline_place_order_event"
        case .costPerOfflineSearchEvent: "cost_per_offline_search_event"
        case .costPerOfflineShoppingEvent: "cost_per_offline_shopping_event"
        case .costPerOfflineSubscribeEvent: "cost_per_offline_subscribe_event"
        case .costPerOfflineViewContentEvent: "cost_per_offline_view_content_event"
        case .costPerOnWebAddToWishlist: "cost_per_on_web_add_to_wishlist"
        case .costPerOnWebOrder: "cost_per_on_web_order"
        case .costPerOnWebSubscribe: "cost_per_on_web_subscribe"
        case .costPerOnlineConsult: "cost_per_online_consult"
        case .costPerOnsiteAddBilling: "cost_per_onsite_add_billing"
        case .costPerOnsiteAddToWishlist: "cost_per_onsite_add_to_wishlist"
        case .costPerOnsiteDestinationVisit: "cost_per_onsite_destination_visit"
        case .costPerOnsiteDownloadStart: "cost_per_onsite_download_start"
        case .costPerOnsiteForm: "cost_per_onsite_form"
        case .costPerOnsiteInitiateCheckoutCount: "cost_per_onsite_initiate_checkout_count"
        case .costPerOnsiteOnWebCart: "cost_per_onsite_on_web_cart"
        case .costPerOnsiteOnWebDetail: "cost_per_onsite_on_web_detail"
        case .costPerOnsiteShopping: "cost_per_onsite_shopping"
        case .costPerPageContentViewEvent: "cost_per_page_content_view_event"
        case .costPerPageEventSearch: "cost_per_page_event_search"
        case .costPerPageview: "cost_per_pageview"
        case .costPerPurchase: "cost_per_purchase"
        case .costPerRatings: "cost_per_ratings"
        case .costPerRegistration: "cost_per_registration"
        case .costPerSalesLead: "cost_per_sales_lead"
        case .costPerSearch: "cost_per_search"
        case .costPerSpendCredits: "cost_per_spend_credits"
        case .costPerStartTrial: "cost_per_start_trial"
        case .costPerSubscribe: "cost_per_subscribe"
        case .costPerTotalAchieveLevel: "cost_per_total_achieve_level"
        case .costPerTotalAddToWishlist: "cost_per_total_add_to_wishlist"
        case .costPerTotalAppEventAddToCart: "cost_per_total_app_event_add_to_cart"
        case .costPerTotalCheckout: "cost_per_total_checkout"
        case .costPerTotalCompleteTutorial: "cost_per_total_complete_tutorial"
        case .costPerTotalCreateGamerole: "cost_per_total_create_gamerole"
        case .costPerTotalCreateGroup: "cost_per_total_create_group"
        case .costPerTotalDay7Retention: "cost_per_total_day7_retention"
        case .costPerTotalInAppAdClick: "cost_per_total_in_app_ad_click"
        case .costPerTotalInAppAdImpr: "cost_per_total_in_app_ad_impr"
        case .costPerTotalJoinGroup: "cost_per_total_join_group"
        case .costPerTotalLaunchApp: "cost_per_total_launch_app"
        case .costPerTotalLoanApply: "cost_per_total_loan_apply"
        case .costPerTotalLoanCredit: "cost_per_total_loan_credit"
        case .costPerTotalLoanDisbursement: "cost_per_total_loan_disbursement"
        case .costPerTotalLogin: "cost_per_total_login"
        case .costPerTotalNextDayOpen: "cost_per_total_next_day_open"
        case .costPerTotalPurchase: "cost_per_total_purchase"
        case .costPerTotalRatings: "cost_per_total_ratings"
        case .costPerTotalRegistration: "cost_per_total_registration"
        case .costPerTotalSalesLead: "cost_per_total_sales_lead"
        case .costPerTotalSearch: "cost_per_total_search"
        case .costPerTotalSpendCredits: "cost_per_total_spend_credits"
        case .costPerTotalStartTrial: "cost_per_total_start_trial"
        case .costPerTotalSubscribe: "cost_per_total_subscribe"
        case .costPerTotalUnlockAchievement: "cost_per_total_unlock_achievement"
        case .costPerTotalViewContent: "cost_per_total_view_content"
        case .costPerUniqueAdImpressionEvent: "cost_per_unique_ad_impression_event"
        case .costPerUniqueCustomAppEvent: "cost_per_unique_custom_app_event"
        case .costPerUnlockAchievement: "cost_per_unlock_achievement"
        case .costPerUserRegistration: "cost_per_user_registration"
        case .costPerViewContent: "cost_per_view_content"
        case .costPerVtaAppInstall: "cost_per_vta_app_install"
        case .costPerVtaConversion: "cost_per_vta_conversion"
        case .costPerVtaPaymentsCompleted: "cost_per_vta_payments_completed"
        case .costPerVtaPurchase: "cost_per_vta_purchase"
        case .costPerVtaRegistration: "cost_per_vta_registration"
        case .costPerWebEventAddToCart: "cost_per_web_event_add_to_cart"
        case .costPreAdImpressionEvent: "cost_pre_ad_impression_event"
        case .costTotalAddPaymentInfo: "cost_total_add_payment_info"
        case .countdownStickerRecallClicks: "countdown_sticker_recall_clicks"
        case .cpc: "cpc"
        case .cpm: "cpm"
        case .createGamerole: "create_gamerole"
        case .createGameroleRate: "create_gamerole_rate"
        case .createGroup: "create_group"
        case .createGroupRate: "create_group_rate"
        case .ctaAppInstall: "cta_app_install"
        case .ctaConversion: "cta_conversion"
        case .ctaPurchase: "cta_purchase"
        case .ctaRegistration: "cta_registration"
        case .ctr: "ctr"
        case .customAppEventRate: "custom_app_event_rate"
        case .customAppEvents: "custom_app_events"
        case .customAppEventsValue: "custom_app_events_value"
        case .customPageEventRate: "custom_page_event_rate"
        case .customPageEvents: "custom_page_events"
        case .customPageEventsValue: "custom_page_events_value"
        case .customizedAdImpressionEventRate: "customized_ad_impression_event_rate"
        case .day7Retention: "day7_retention"
        case .day7RetentionRate: "day7_retention_rate"
        case .downloadStart: "download_start"
        case .downloadStartRate: "download_start_rate"
        case .duetClicks: "duet_clicks"
        case .engagedView: "engaged_view"
        case .engagedView15S: "engaged_view_15s"
        case .engagedViewThroughConversions: "engaged_view_through_conversions"
        case .engagementRate: "engagement_rate"
        case .engagements: "engagements"
        case .evtaAppInstall: "evta_app_install"
        case .evtaPaymentsCompleted: "evta_payments_completed"
        case .evtaPurchase: "evta_purchase"
        case .evtaRegistration: "evta_registration"
        case .follows: "follows"
        case .form: "form"
        case .formRate: "form_rate"
        case .grossImpressions: "gross_impressions"
        case .impressions: "impressions"
        case .inAppAdClick: "in_app_ad_click"
        case .inAppAdClickRate: "in_app_ad_click_rate"
        case .inAppAdImpr: "in_app_ad_impr"
        case .inAppAdImprRate: "in_app_ad_impr_rate"
        case .initiateCheckout: "initiate_checkout"
        case .initiateCheckoutRate: "initiate_checkout_rate"
        case .interactiveAddOnActivityClicks: "interactive_add_on_activity_clicks"
        case .interactiveAddOnDestinationClicks: "interactive_add_on_destination_clicks"
        case .interactiveAddOnImpressions: "interactive_add_on_impressions"
        case .interactiveAddOnOptionAClicks: "interactive_add_on_option_a_clicks"
        case .interactiveAddOnOptionBClicks: "interactive_add_on_option_b_clicks"
        case .ixAverageVideoPlay: "ix_average_video_play"
        case .ixButtonClickCount: "ix_button_click_count"
        case .ixButtonClickCountRate: "ix_button_click_count_rate"
        case .ixPageDurationAvg: "ix_page_duration_avg"
        case .ixPageViewCount: "ix_page_view_count"
        case .ixPageViewCountRate: "ix_page_view_count_rate"
        case .ixPageViewrateAvg: "ix_page_viewrate_avg"
        case .ixProductClickCount: "ix_product_click_count"
        case .ixProductClickCountRate: "ix_product_click_count_rate"
        case .ixVideoViews: "ix_video_views"
        case .ixVideoViewsP100: "ix_video_views_p100"
        case .ixVideoViewsP25: "ix_video_views_p25"
        case .ixVideoViewsP50: "ix_video_views_p50"
        case .ixVideoViewsP75: "ix_video_views_p75"
        case .joinGroup: "join_group"
        case .joinGroupRate: "join_group_rate"
        case .landingPageViewRate: "landing_page_view_rate"
        case .launchApp: "launch_app"
        case .launchAppRate: "launch_app_rate"
        case .likes: "likes"
        case .liveEffectiveViews: "live_effective_views"
        case .liveProductClicks: "live_product_clicks"
        case .liveViews: "live_views"
        case .loanApply: "loan_apply"
        case .loanApplyRate: "loan_apply_rate"
        case .loanCredit: "loan_credit"
        case .loanCreditRate: "loan_credit_rate"
        case .loanDisbursement: "loan_disbursement"
        case .loanDisbursementRate: "loan_disbursement_rate"
        case .login: "login"
        case .loginRate: "login_rate"
        case .messagingConversationRateInstantMessagingApp: "messaging_conversation_rate_instant_messaging_app"
        case .messagingConversationRateTiktokDirectMessage: "messaging_conversation_rate_tiktok_direct_message"
        case .messagingCostPerConversationInstantMessagingApp: "messaging_cost_per_conversation_instant_messaging_app"
        case .messagingCostPerConversationTiktokDirectMessage: "messaging_cost_per_conversation_tiktok_direct_message"
        case .messagingTotalConversationInstantMessagingApp: "messaging_total_conversation_instant_messaging_app"
        case .messagingTotalConversationTiktokDirectMessage: "messaging_total_conversation_tiktok_direct_message"
        case .nextDayOpen: "next_day_open"
        case .nextDayOpenRate: "next_day_open_rate"
        case .offlineAddPaymentInfoEventRate: "offline_add_payment_info_event_rate"
        case .offlineAddPaymentInfoEvents: "offline_add_payment_info_events"
        case .offlineAddPaymentInfoEventsValue: "offline_add_payment_info_events_value"
        case .offlineAddToCartEventRate: "offline_add_to_cart_event_rate"
        case .offlineAddToCartEvents: "offline_add_to_cart_events"
        case .offlineAddToCartEventsValue: "offline_add_to_cart_events_value"
        case .offlineAddToWishlistEventRate: "offline_add_to_wishlist_event_rate"
        case .offlineAddToWishlistEvents: "offline_add_to_wishlist_events"
        case .offlineAddToWishlistEventsValue: "offline_add_to_wishlist_events_value"
        case .offlineApplicationApproval: "offline_application_approval"
        case .offlineApplicationApprovalRate: "offline_application_approval_rate"
        case .offlineClickButtonEventRate: "offline_click_button_event_rate"
        case .offlineClickButtonEvents: "offline_click_button_events"
        case .offlineClickButtonEventsValue: "offline_click_button_events_value"
        case .offlineCompleteRegistrationEventRate: "offline_complete_registration_event_rate"
        case .offlineCompleteRegistrationEvents: "offline_complete_registration_events"
        case .offlineCompleteRegistrationEventsValue: "offline_complete_registration_events_value"
        case .offlineContactEventRate: "offline_contact_event_rate"
        case .offlineContactEvents: "offline_contact_events"
        case .offlineContactEventsValue: "offline_contact_events_value"
        case .offlineCostPerApplicationApproval: "offline_cost_per_application_approval"
        case .offlineCostPerCrmEvent: "offline_cost_per_crm_event"
        case .offlineCostPerCustomEvent: "offline_cost_per_custom_event"
        case .offlineCostPerCustomizeProduct: "offline_cost_per_customize_product"
        case .offlineCostPerFindLocation: "offline_cost_per_find_location"
        case .offlineCostPerPreferredLead: "offline_cost_per_preferred_lead"
        case .offlineCostPerSchedule: "offline_cost_per_schedule"
        case .offlineCostPerStartTrial: "offline_cost_per_start_trial"
        case .offlineCostPerSubmitApplication: "offline_cost_per_submit_application"
        case .offlineCrmEventRate: "offline_crm_event_rate"
        case .offlineCrmEventValue: "offline_crm_event_value"
        case .offlineCustomEventRate: "offline_custom_event_rate"
        case .offlineCustomizeProductRate: "offline_customize_product_rate"
        case .offlineDownloadEventRate: "offline_download_event_rate"
        case .offlineDownloadEvents: "offline_download_events"
        case .offlineDownloadEventsValue: "offline_download_events_value"
        case .offlineFindLocationRate: "offline_find_location_rate"
        case .offlineFormEventRate: "offline_form_event_rate"
        case .offlineFormEvents: "offline_form_events"
        case .offlineFormEventsValue: "offline_form_events_value"
        case .offlineInitiateCheckoutEventRate: "offline_initiate_checkout_event_rate"
        case .offlineInitiateCheckoutEvents: "offline_initiate_checkout_events"
        case .offlineInitiateCheckoutEventsValue: "offline_initiate_checkout_events_value"
        case .offlinePlaceOrderEventRate: "offline_place_order_event_rate"
        case .offlinePlaceOrderEvents: "offline_place_order_events"
        case .offlinePlaceOrderEventsValue: "offline_place_order_events_value"
        case .offlinePreferredLeadRate: "offline_preferred_lead_rate"
        case .offlinePreferredLeads: "offline_preferred_leads"
        case .offlineScheduleRate: "offline_schedule_rate"
        case .offlineSearchEventRate: "offline_search_event_rate"
        case .offlineSearchEvents: "offline_search_events"
        case .offlineSearchEventsValue: "offline_search_events_value"
        case .offlineShoppingEventRate: "offline_shopping_event_rate"
        case .offlineShoppingEvents: "offline_shopping_events"
        case .offlineShoppingEventsRoas: "offline_shopping_events_roas"
        case .offlineShoppingEventsValue: "offline_shopping_events_value"
        case .offlineStartTrialRate: "offline_start_trial_rate"
        case .offlineSubmitApplicationRate: "offline_submit_application_rate"
        case .offlineSubscribeEventRate: "offline_subscribe_event_rate"
        case .offlineSubscribeEvents: "offline_subscribe_events"
        case .offlineSubscribeEventsValue: "offline_subscribe_events_value"
        case .offlineTotalApplicationApprovalValue: "offline_total_application_approval_value"
        case .offlineTotalCrmEvents: "offline_total_crm_events"
        case .offlineTotalCustomEventValue: "offline_total_custom_event_value"
        case .offlineTotalCustomEvents: "offline_total_custom_events"
        case .offlineTotalCustomizeProduct: "offline_total_customize_product"
        case .offlineTotalCustomizeProductValue: "offline_total_customize_product_value"
        case .offlineTotalFindLocation: "offline_total_find_location"
        case .offlineTotalFindLocationValue: "offline_total_find_location_value"
        case .offlineTotalSchedule: "offline_total_schedule"
        case .offlineTotalScheduleValue: "offline_total_schedule_value"
        case .offlineTotalStartTrial: "offline_total_start_trial"
        case .offlineTotalStartTrialValue: "offline_total_start_trial_value"
        case .offlineTotalSubmitApplication: "offline_total_submit_application"
        case .offlineTotalSubmitApplicationValue: "offline_total_submit_application_value"
        case .offlineValuePerApplicationApproval: "offline_value_per_application_approval"
        case .offlineValuePerCrmEvent: "offline_value_per_crm_event"
        case .offlineValuePerCustomEvent: "offline_value_per_custom_event"
        case .offlineValuePerCustomizeProduct: "offline_value_per_customize_product"
        case .offlineValuePerFindLocation: "offline_value_per_find_location"
        case .offlineValuePerSchedule: "offline_value_per_schedule"
        case .offlineValuePerStartTrial: "offline_value_per_start_trial"
        case .offlineValuePerSubmitApplication: "offline_value_per_submit_application"
        case .offlineViewContentEventRate: "offline_view_content_event_rate"
        case .offlineViewContentEvents: "offline_view_content_events"
        case .offlineViewContentEventsValue: "offline_view_content_events_value"
        case .onWebAddToWishlist: "on_web_add_to_wishlist"
        case .onWebAddToWishlistPerClick: "on_web_add_to_wishlist_per_click"
        case .onWebOrder: "on_web_order"
        case .onWebOrderRate: "on_web_order_rate"
        case .onWebSubscribe: "on_web_subscribe"
        case .onWebSubscribePerClick: "on_web_subscribe_per_click"
        case .onlineConsult: "online_consult"
        case .onlineConsultRate: "online_consult_rate"
        case .onsiteActiveByConversionTime: "onsite_active_by_conversion_time"
        case .onsiteAdImpressionAdRevenueCalendarDay0: "onsite_ad_impression_ad_revenue_calendar_day0"
        case .onsiteAdImpressionAdRevenueCalendarDay13: "onsite_ad_impression_ad_revenue_calendar_day13"
        case .onsiteAdImpressionAdRevenueCalendarDay6: "onsite_ad_impression_ad_revenue_calendar_day6"
        case .onsiteAdImpressionAdRevenueDay0: "onsite_ad_impression_ad_revenue_day0"
        case .onsiteAdImpressionAdRevenueDay13: "onsite_ad_impression_ad_revenue_day13"
        case .onsiteAdImpressionAdRevenueDay6: "onsite_ad_impression_ad_revenue_day6"
        case .onsiteAdImpressionAdRevenueRoasCalendarDay0: "onsite_ad_impression_ad_revenue_roas_calendar_day0"
        case .onsiteAdImpressionAdRevenueRoasCalendarDay13: "onsite_ad_impression_ad_revenue_roas_calendar_day13"
        case .onsiteAdImpressionAdRevenueRoasCalendarDay6: "onsite_ad_impression_ad_revenue_roas_calendar_day6"
        case .onsiteAdImpressionAdRevenueRoasDay0: "onsite_ad_impression_ad_revenue_roas_day0"
        case .onsiteAdImpressionAdRevenueRoasDay13: "onsite_ad_impression_ad_revenue_roas_day13"
        case .onsiteAdImpressionAdRevenueRoasDay6: "onsite_ad_impression_ad_revenue_roas_day6"
        case .onsiteAdImpressionRate: "onsite_ad_impression_rate"
        case .onsiteAddBilling: "onsite_add_billing"
        case .onsiteAddBillingRate: "onsite_add_billing_rate"
        case .onsiteAddToCartRate: "onsite_add_to_cart_rate"
        case .onsiteAddToWishlist: "onsite_add_to_wishlist"
        case .onsiteAddToWishlistRate: "onsite_add_to_wishlist_rate"
        case .onsiteCheckoutInitiationRate: "onsite_checkout_initiation_rate"
        case .onsiteCostPerActive: "onsite_cost_per_active"
        case .onsiteCostPerActiveByConversionTime: "onsite_cost_per_active_by_conversion_time"
        case .onsiteCostPerAddToCart: "onsite_cost_per_add_to_cart"
        case .onsiteCostPerCheckoutInitiation: "onsite_cost_per_checkout_initiation"
        case .onsiteCostPerProductDetailsPageView: "onsite_cost_per_product_details_page_view"
        case .onsiteCostPerPurchase: "onsite_cost_per_purchase"
        case .onsiteCostPerTotalAdImpression: "onsite_cost_per_total_ad_impression"
        case .onsiteCostPerTotalLaunch: "onsite_cost_per_total_launch"
        case .onsiteCostPerTotalRegistration: "onsite_cost_per_total_registration"
        case .onsiteCostPerUniqueAdImpression: "onsite_cost_per_unique_ad_impression"
        case .onsiteCostPerUniqueLaunch: "onsite_cost_per_unique_launch"
        case .onsiteCostPerUniquePurchase: "onsite_cost_per_unique_purchase"
        case .onsiteCostPerUniqueRegistration: "onsite_cost_per_unique_registration"
        case .onsiteDestinationVisitRate: "onsite_destination_visit_rate"
        case .onsiteDestinationVisits: "onsite_destination_visits"
        case .onsiteDownloadStart: "onsite_download_start"
        case .onsiteDownloadStartRate: "onsite_download_start_rate"
        case .onsiteForm: "onsite_form"
        case .onsiteFormRate: "onsite_form_rate"
        case .onsiteInitiateCheckoutCount: "onsite_initiate_checkout_count"
        case .onsiteInitiateCheckoutCountRate: "onsite_initiate_checkout_count_rate"
        case .onsiteLaunchRate: "onsite_launch_rate"
        case .onsiteOnWebCart: "onsite_on_web_cart"
        case .onsiteOnWebCartRate: "onsite_on_web_cart_rate"
        case .onsiteOnWebDetail: "onsite_on_web_detail"
        case .onsiteOnWebDetailRate: "onsite_on_web_detail_rate"
        case .onsiteProductDetailsPageViewRate: "onsite_product_details_page_view_rate"
        case .onsitePurchaseRate: "onsite_purchase_rate"
        case .onsitePurchaseRoasCalendarDay0: "onsite_purchase_roas_calendar_day0"
        case .onsitePurchaseRoasCalendarDay13: "onsite_purchase_roas_calendar_day13"
        case .onsitePurchaseRoasCalendarDay6: "onsite_purchase_roas_calendar_day6"
        case .onsitePurchaseRoasDay0: "onsite_purchase_roas_day0"
        case .onsitePurchaseRoasDay13: "onsite_purchase_roas_day13"
        case .onsitePurchaseRoasDay6: "onsite_purchase_roas_day6"
        case .onsitePurchaseValueCalendarDay0: "onsite_purchase_value_calendar_day0"
        case .onsitePurchaseValueCalendarDay13: "onsite_purchase_value_calendar_day13"
        case .onsitePurchaseValueCalendarDay6: "onsite_purchase_value_calendar_day6"
        case .onsitePurchaseValueDay0: "onsite_purchase_value_day0"
        case .onsitePurchaseValueDay13: "onsite_purchase_value_day13"
        case .onsitePurchaseValueDay6: "onsite_purchase_value_day6"
        case .onsitePurchasesRoas: "onsite_purchases_roas"
        case .onsiteRegistrationRate: "onsite_registration_rate"
        case .onsiteShopping: "onsite_shopping"
        case .onsiteShoppingRate: "onsite_shopping_rate"
        case .onsiteShoppingRoas: "onsite_shopping_roas"
        case .onsiteTotalActive: "onsite_total_active"
        case .onsiteTotalAdImpression: "onsite_total_ad_impression"
        case .onsiteTotalAdImpressionValue: "onsite_total_ad_impression_value"
        case .onsiteTotalAddToCart: "onsite_total_add_to_cart"
        case .onsiteTotalAddToCartValue: "onsite_total_add_to_cart_value"
        case .onsiteTotalCheckoutInitiation: "onsite_total_checkout_initiation"
        case .onsiteTotalCheckoutInitiationValue: "onsite_total_checkout_initiation_value"
        case .onsiteTotalFilteredOutFormSubmission: "onsite_total_filtered_out_form_submission"
        case .onsiteTotalLaunch: "onsite_total_launch"
        case .onsiteTotalProductDetailsPageView: "onsite_total_product_details_page_view"
        case .onsiteTotalProductDetailsPageViewValue: "onsite_total_product_details_page_view_value"
        case .onsiteTotalPurchase: "onsite_total_purchase"
        case .onsiteTotalPurchaseValue: "onsite_total_purchase_value"
        case .onsiteTotalRegistration: "onsite_total_registration"
        case .onsiteUniqueAdImpression: "onsite_unique_ad_impression"
        case .onsiteUniqueLaunch: "onsite_unique_launch"
        case .onsiteUniquePurchase: "onsite_unique_purchase"
        case .onsiteUniqueRegistration: "onsite_unique_registration"
        case .onsiteValuePerAdImpressionValue: "onsite_value_per_ad_impression_value"
        case .onsiteValuePerAddToCart: "onsite_value_per_add_to_cart"
        case .onsiteValuePerCheckoutInitiation: "onsite_value_per_checkout_initiation"
        case .onsiteValuePerProductDetailsPageView: "onsite_value_per_product_details_page_view"
        case .onsiteValuePerPurchase: "onsite_value_per_purchase"
        case .pageContentViewEventRate: "page_content_view_event_rate"
        case .pageContentViewEvents: "page_content_view_events"
        case .pageEventSearch: "page_event_search"
        case .pageEventSearchRate: "page_event_search_rate"
        case .pageviewRate: "pageview_rate"
        case .paidEngagedView: "paid_engaged_view"
        case .paidEngagedView15S: "paid_engaged_view_15s"
        case .paidEngagementEngagedView: "paid_engagement_engaged_view"
        case .paidEngagementEngagedView15S: "paid_engagement_engaged_view_15s"
        case .playableDownloadButtonClickCount: "playable_download_button_click_count"
        case .playableFirstSceneViewCount: "playable_first_scene_view_count"
        case .playablePageViewCount: "playable_page_view_count"
        case .playableSecondSceneViewCount: "playable_second_scene_view_count"
        case .playableThirdSceneViewCount: "playable_third_scene_view_count"
        case .productClicks: "product_clicks"
        case .productCta: "product_cta"
        case .productImpressions: "product_impressions"
        case .profileVisits: "profile_visits"
        case .profileVisitsRate: "profile_visits_rate"
        case .purchase: "purchase"
        case .purchaseRate: "purchase_rate"
        case .ratings: "ratings"
        case .ratingsRate: "ratings_rate"
        case .realTimeAppInstall: "real_time_app_install"
        case .realTimeAppInstallCost: "real_time_app_install_cost"
        case .realTimeConversion: "real_time_conversion"
        case .realTimeConversionRateV2: "real_time_conversion_rate_v2"
        case .realTimeCostPerConversion: "real_time_cost_per_conversion"
        case .registration: "registration"
        case .registrationRate: "registration_rate"
        case .salesLead: "sales_lead"
        case .salesLeadRate: "sales_lead_rate"
        case .search: "search"
        case .searchRate: "search_rate"
        case .shares: "shares"
        case .shopGrossRevenueByOrderSubmission: "shop_gross_revenue_by_order_submission"
        case .shopTotalItemsPurchased: "shop_total_items_purchased"
        case .shopTotalPurchaseByOrderSubmission: "shop_total_purchase_by_order_submission"
        case .singleImageCtr: "single_image_ctr"
        case .singleImageImpressionRate: "single_image_impression_rate"
        case .singleImageImpressions: "single_image_impressions"
        case .skanAchieveLevel: "skan_achieve_level"
        case .skanAchieveLevelRate: "skan_achieve_level_rate"
        case .skanAddPaymentInfo: "skan_add_payment_info"
        case .skanAddPaymentInfoRate: "skan_add_payment_info_rate"
        case .skanAddToCart: "skan_add_to_cart"
        case .skanAddToCartRate: "skan_add_to_cart_rate"
        case .skanAddToWishlist: "skan_add_to_wishlist"
        case .skanAddToWishlistRate: "skan_add_to_wishlist_rate"
        case .skanAppInstall: "skan_app_install"
        case .skanAppInstallWithheld: "skan_app_install_withheld"
        case .skanCheckout: "skan_checkout"
        case .skanCheckoutRate: "skan_checkout_rate"
        case .skanCompleteTutorial: "skan_complete_tutorial"
        case .skanCompleteTutorialRate: "skan_complete_tutorial_rate"
        case .skanConversion: "skan_conversion"
        case .skanConversionRateV2: "skan_conversion_rate_v2"
        case .skanCostPerAchieveLevel: "skan_cost_per_achieve_level"
        case .skanCostPerAddPaymentInfo: "skan_cost_per_add_payment_info"
        case .skanCostPerAddToCart: "skan_cost_per_add_to_cart"
        case .skanCostPerAddToWishlist: "skan_cost_per_add_to_wishlist"
        case .skanCostPerAppInstall: "skan_cost_per_app_install"
        case .skanCostPerCheckout: "skan_cost_per_checkout"
        case .skanCostPerCompleteTutorial: "skan_cost_per_complete_tutorial"
        case .skanCostPerConversion: "skan_cost_per_conversion"
        case .skanCostPerCreateGamerole: "skan_cost_per_create_gamerole"
        case .skanCostPerCreateGroup: "skan_cost_per_create_group"
        case .skanCostPerCtaAppInstall: "skan_cost_per_cta_app_install"
        case .skanCostPerCtaConversion: "skan_cost_per_cta_conversion"
        case .skanCostPerCtaPurchase: "skan_cost_per_cta_purchase"
        case .skanCostPerCtaRegistration: "skan_cost_per_cta_registration"
        case .skanCostPerInAppAdClick: "skan_cost_per_in_app_ad_click"
        case .skanCostPerInAppAdImpr: "skan_cost_per_in_app_ad_impr"
        case .skanCostPerJoinGroup: "skan_cost_per_join_group"
        case .skanCostPerLaunchApp: "skan_cost_per_launch_app"
        case .skanCostPerLoanApply: "skan_cost_per_loan_apply"
        case .skanCostPerLoanCredit: "skan_cost_per_loan_credit"
        case .skanCostPerLoanDisbursement: "skan_cost_per_loan_disbursement"
        case .skanCostPerLogin: "skan_cost_per_login"
        case .skanCostPerPurchase: "skan_cost_per_purchase"
        case .skanCostPerRatings: "skan_cost_per_ratings"
        case .skanCostPerRegistration: "skan_cost_per_registration"
        case .skanCostPerResult: "skan_cost_per_result"
        case .skanCostPerSalesLead: "skan_cost_per_sales_lead"
        case .skanCostPerSearch: "skan_cost_per_search"
        case .skanCostPerSpendCredits: "skan_cost_per_spend_credits"
        case .skanCostPerStartTrial: "skan_cost_per_start_trial"
        case .skanCostPerSubscribe: "skan_cost_per_subscribe"
        case .skanCostPerTotalAchieveLevel: "skan_cost_per_total_achieve_level"
        case .skanCostPerTotalAddToCart: "skan_cost_per_total_add_to_cart"
        case .skanCostPerTotalAddToWishlist: "skan_cost_per_total_add_to_wishlist"
        case .skanCostPerTotalCheckout: "skan_cost_per_total_checkout"
        case .skanCostPerTotalCompleteTutorial: "skan_cost_per_total_complete_tutorial"
        case .skanCostPerTotalCreateGamerole: "skan_cost_per_total_create_gamerole"
        case .skanCostPerTotalCreateGroup: "skan_cost_per_total_create_group"
        case .skanCostPerTotalInAppAdClick: "skan_cost_per_total_in_app_ad_click"
        case .skanCostPerTotalInAppAdImpr: "skan_cost_per_total_in_app_ad_impr"
        case .skanCostPerTotalJoinGroup: "skan_cost_per_total_join_group"
        case .skanCostPerTotalLaunchApp: "skan_cost_per_total_launch_app"
        case .skanCostPerTotalLoanApply: "skan_cost_per_total_loan_apply"
        case .skanCostPerTotalLoanCredit: "skan_cost_per_total_loan_credit"
        case .skanCostPerTotalLoanDisbursement: "skan_cost_per_total_loan_disbursement"
        case .skanCostPerTotalLogin: "skan_cost_per_total_login"
        case .skanCostPerTotalPurchase: "skan_cost_per_total_purchase"
        case .skanCostPerTotalRatings: "skan_cost_per_total_ratings"
        case .skanCostPerTotalRegistration: "skan_cost_per_total_registration"
        case .skanCostPerTotalSalesLead: "skan_cost_per_total_sales_lead"
        case .skanCostPerTotalSearch: "skan_cost_per_total_search"
        case .skanCostPerTotalSpendCredits: "skan_cost_per_total_spend_credits"
        case .skanCostPerTotalStartTrial: "skan_cost_per_total_start_trial"
        case .skanCostPerTotalSubscribe: "skan_cost_per_total_subscribe"
        case .skanCostPerTotalUnlockAchievement: "skan_cost_per_total_unlock_achievement"
        case .skanCostPerTotalViewContent: "skan_cost_per_total_view_content"
        case .skanCostPerUnlockAchievement: "skan_cost_per_unlock_achievement"
        case .skanCostPerViewContent: "skan_cost_per_view_content"
        case .skanCostPerVtaAppInstall: "skan_cost_per_vta_app_install"
        case .skanCostPerVtaConversion: "skan_cost_per_vta_conversion"
        case .skanCostPerVtaPurchase: "skan_cost_per_vta_purchase"
        case .skanCostPerVtaRegistration: "skan_cost_per_vta_registration"
        case .skanCostTotalAddPaymentInfo: "skan_cost_total_add_payment_info"
        case .skanCreateGamerole: "skan_create_gamerole"
        case .skanCreateGameroleRate: "skan_create_gamerole_rate"
        case .skanCreateGroup: "skan_create_group"
        case .skanCreateGroupRate: "skan_create_group_rate"
        case .skanCtaAppInstall: "skan_cta_app_install"
        case .skanCtaConversion: "skan_cta_conversion"
        case .skanCtaPurchase: "skan_cta_purchase"
        case .skanCtaRegistration: "skan_cta_registration"
        case .skanInAppAdClick: "skan_in_app_ad_click"
        case .skanInAppAdClickRate: "skan_in_app_ad_click_rate"
        case .skanInAppAdImpr: "skan_in_app_ad_impr"
        case .skanInAppAdImprRate: "skan_in_app_ad_impr_rate"
        case .skanJoinGroup: "skan_join_group"
        case .skanJoinGroupRate: "skan_join_group_rate"
        case .skanLaunchApp: "skan_launch_app"
        case .skanLaunchAppRate: "skan_launch_app_rate"
        case .skanLoanApply: "skan_loan_apply"
        case .skanLoanApplyRate: "skan_loan_apply_rate"
        case .skanLoanCredit: "skan_loan_credit"
        case .skanLoanCreditRate: "skan_loan_credit_rate"
        case .skanLoanDisbursement: "skan_loan_disbursement"
        case .skanLoanDisbursementRate: "skan_loan_disbursement_rate"
        case .skanLogin: "skan_login"
        case .skanLoginRate: "skan_login_rate"
        case .skanPurchase: "skan_purchase"
        case .skanPurchaseRate: "skan_purchase_rate"
        case .skanRatings: "skan_ratings"
        case .skanRatingsRate: "skan_ratings_rate"
        case .skanRegistration: "skan_registration"
        case .skanRegistrationRate: "skan_registration_rate"
        case .skanResult: "skan_result"
        case .skanResultRate: "skan_result_rate"
        case .skanSalesLead: "skan_sales_lead"
        case .skanSalesLeadRate: "skan_sales_lead_rate"
        case .skanSearch: "skan_search"
        case .skanSearchRate: "skan_search_rate"
        case .skanSpendCredits: "skan_spend_credits"
        case .skanSpendCreditsRate: "skan_spend_credits_rate"
        case .skanStartTrial: "skan_start_trial"
        case .skanStartTrialRate: "skan_start_trial_rate"
        case .skanSubscribe: "skan_subscribe"
        case .skanSubscribeRate: "skan_subscribe_rate"
        case .skanTotalAchieveLevel: "skan_total_achieve_level"
        case .skanTotalAchieveLevelValue: "skan_total_achieve_level_value"
        case .skanTotalAddPaymentInfo: "skan_total_add_payment_info"
        case .skanTotalAddToCart: "skan_total_add_to_cart"
        case .skanTotalAddToCartValue: "skan_total_add_to_cart_value"
        case .skanTotalAddToWishlist: "skan_total_add_to_wishlist"
        case .skanTotalAddToWishlistValue: "skan_total_add_to_wishlist_value"
        case .skanTotalCheckout: "skan_total_checkout"
        case .skanTotalCheckoutValue: "skan_total_checkout_value"
        case .skanTotalCompleteTutorial: "skan_total_complete_tutorial"
        case .skanTotalCompleteTutorialValue: "skan_total_complete_tutorial_value"
        case .skanTotalCreateGamerole: "skan_total_create_gamerole"
        case .skanTotalCreateGameroleValue: "skan_total_create_gamerole_value"
        case .skanTotalCreateGroup: "skan_total_create_group"
        case .skanTotalCreateGroupValue: "skan_total_create_group_value"
        case .skanTotalInAppAdClick: "skan_total_in_app_ad_click"
        case .skanTotalInAppAdClickValue: "skan_total_in_app_ad_click_value"
        case .skanTotalInAppAdImpr: "skan_total_in_app_ad_impr"
        case .skanTotalInAppAdImprValue: "skan_total_in_app_ad_impr_value"
        case .skanTotalJoinGroup: "skan_total_join_group"
        case .skanTotalJoinGroupValue: "skan_total_join_group_value"
        case .skanTotalLaunchApp: "skan_total_launch_app"
        case .skanTotalLoanApply: "skan_total_loan_apply"
        case .skanTotalLoanCredit: "skan_total_loan_credit"
        case .skanTotalLoanDisbursement: "skan_total_loan_disbursement"
        case .skanTotalLogin: "skan_total_login"
        case .skanTotalPurchase: "skan_total_purchase"
        case .skanTotalPurchaseValue: "skan_total_purchase_value"
        case .skanTotalRatings: "skan_total_ratings"
        case .skanTotalRatingsValue: "skan_total_ratings_value"
        case .skanTotalRegistration: "skan_total_registration"
        case .skanTotalRepetitiveActivePayRoas: "skan_total_repetitive_active_pay_roas"
        case .skanTotalSalesLead: "skan_total_sales_lead"
        case .skanTotalSalesLeadValue: "skan_total_sales_lead_value"
        case .skanTotalSearch: "skan_total_search"
        case .skanTotalSpendCredits: "skan_total_spend_credits"
        case .skanTotalSpendCreditsValue: "skan_total_spend_credits_value"
        case .skanTotalStartTrial: "skan_total_start_trial"
        case .skanTotalSubscribe: "skan_total_subscribe"
        case .skanTotalSubscribeValue: "skan_total_subscribe_value"
        case .skanTotalUnlockAchievement: "skan_total_unlock_achievement"
        case .skanTotalUnlockAchievementValue: "skan_total_unlock_achievement_value"
        case .skanTotalViewContent: "skan_total_view_content"
        case .skanTotalViewContentValue: "skan_total_view_content_value"
        case .skanUnlockAchievement: "skan_unlock_achievement"
        case .skanUnlockAchievementRate: "skan_unlock_achievement_rate"
        case .skanViewContent: "skan_view_content"
        case .skanViewContentRate: "skan_view_content_rate"
        case .skanVtaAppInstall: "skan_vta_app_install"
        case .skanVtaConversion: "skan_vta_conversion"
        case .skanVtaPurchase: "skan_vta_purchase"
        case .skanVtaRegistration: "skan_vta_registration"
        case .soundUsageClicks: "sound_usage_clicks"
        case .spend: "spend"
        case .spendCredits: "spend_credits"
        case .spendCreditsRate: "spend_credits_rate"
        case .startTrial: "start_trial"
        case .startTrialRate: "start_trial_rate"
        case .stitchClicks: "stitch_clicks"
        case .subscribe: "subscribe"
        case .subscribeRate: "subscribe_rate"
        case .totalAchieveLevel: "total_achieve_level"
        case .totalAchieveLevelValue: "total_achieve_level_value"
        case .totalActivePayRoas: "total_active_pay_roas"
        case .totalAdImpressionEventsValue: "total_ad_impression_events_value"
        case .totalAdImpressionRoas: "total_ad_impression_roas"
        case .totalAddBillingValue: "total_add_billing_value"
        case .totalAddPaymentInfo: "total_add_payment_info"
        case .totalAddToWishlist: "total_add_to_wishlist"
        case .totalAddToWishlistValue: "total_add_to_wishlist_value"
        case .totalAppEventAddToCart: "total_app_event_add_to_cart"
        case .totalAppEventAddToCartValue: "total_app_event_add_to_cart_value"
        case .totalButtonClickValue: "total_button_click_value"
        case .totalCheckout: "total_checkout"
        case .totalCheckoutValue: "total_checkout_value"
        case .totalCompletePaymentRate: "total_complete_payment_rate"
        case .totalCompleteTutorial: "total_complete_tutorial"
        case .totalCompleteTutorialValue: "total_complete_tutorial_value"
        case .totalCreateGamerole: "total_create_gamerole"
        case .totalCreateGameroleValue: "total_create_gamerole_value"
        case .totalCreateGroup: "total_create_group"
        case .totalCreateGroupValue: "total_create_group_value"
        case .totalDay7Retention: "total_day7_retention"
        case .totalDay7RetentionValue: "total_day7_retention_value"
        case .totalDownloadStartValue: "total_download_start_value"
        case .totalFormValue: "total_form_value"
        case .totalInAppAdClick: "total_in_app_ad_click"
        case .totalInAppAdClickValue: "total_in_app_ad_click_value"
        case .totalInAppAdImpr: "total_in_app_ad_impr"
        case .totalInAppAdImprValue: "total_in_app_ad_impr_value"
        case .totalInitiateCheckoutValue: "total_initiate_checkout_value"
        case .totalJoinGroup: "total_join_group"
        case .totalJoinGroupValue: "total_join_group_value"
        case .totalLandingPageView: "total_landing_page_view"
        case .totalLaunchApp: "total_launch_app"
        case .totalLoanApply: "total_loan_apply"
        case .totalLoanCredit: "total_loan_credit"
        case .totalLoanDisbursement: "total_loan_disbursement"
        case .totalLogin: "total_login"
        case .totalNextDayOpen: "total_next_day_open"
        case .totalOnWebAddToWishlistValue: "total_on_web_add_to_wishlist_value"
        case .totalOnWebOrderValue: "total_on_web_order_value"
        case .totalOnWebSubscribeValue: "total_on_web_subscribe_value"
        case .totalOnlineConsultValue: "total_online_consult_value"
        case .totalOnsiteAddBillingValue: "total_onsite_add_billing_value"
        case .totalOnsiteAddToWishlistValue: "total_onsite_add_to_wishlist_value"
        case .totalOnsiteFormValue: "total_onsite_form_value"
        case .totalOnsiteInitiateCheckoutCountValue: "total_onsite_initiate_checkout_count_value"
        case .totalOnsiteOnWebCartValue: "total_onsite_on_web_cart_value"
        case .totalOnsiteOnWebDetailValue: "total_onsite_on_web_detail_value"
        case .totalOnsiteShoppingValue: "total_onsite_shopping_value"
        case .totalPageEventSearchValue: "total_page_event_search_value"
        case .totalPageViewContentEventsValue: "total_page_view_content_events_value"
        case .totalPageview: "total_pageview"
        case .totalPurchase: "total_purchase"
        case .totalPurchaseRoasDay0: "total_purchase_roas_day0"
        case .totalPurchaseRoasDay2: "total_purchase_roas_day2"
        case .totalPurchaseRoasDay6: "total_purchase_roas_day6"
        case .totalPurchaseValue: "total_purchase_value"
        case .totalPurchaseValueDay0: "total_purchase_value_day0"
        case .totalPurchaseValueDay2: "total_purchase_value_day2"
        case .totalPurchaseValueDay6: "total_purchase_value_day6"
        case .totalRatings: "total_ratings"
        case .totalRatingsValue: "total_ratings_value"
        case .totalRegistration: "total_registration"
        case .totalSalesLead: "total_sales_lead"
        case .totalSalesLeadValue: "total_sales_lead_value"
        case .totalSearch: "total_search"
        case .totalSpendCredits: "total_spend_credits"
        case .totalSpendCreditsValue: "total_spend_credits_value"
        case .totalStartTrial: "total_start_trial"
        case .totalSubscribe: "total_subscribe"
        case .totalSubscribeValue: "total_subscribe_value"
        case .totalUnlockAchievement: "total_unlock_achievement"
        case .totalUnlockAchievementValue: "total_unlock_achievement_value"
        case .totalUserRegistrationValue: "total_user_registration_value"
        case .totalValuePerPageview: "total_value_per_pageview"
        case .totalViewContent: "total_view_content"
        case .totalViewContentValue: "total_view_content_value"
        case .totalWebEventAddToCartValue: "total_web_event_add_to_cart_value"
        case .ttPlaylistVisit: "tt_playlist_visit"
        case .ttPlaylistVisitRate: "tt_playlist_visit_rate"
        case .uniqueAdImpressionEvents: "unique_ad_impression_events"
        case .uniqueCustomAppEvents: "unique_custom_app_events"
        case .unlockAchievement: "unlock_achievement"
        case .unlockAchievementRate: "unlock_achievement_rate"
        case .userRegistration: "user_registration"
        case .userRegistrationRate: "user_registration_rate"
        case .valuePerAdImpressionEvent: "value_per_ad_impression_event"
        case .valuePerAddBilling: "value_per_add_billing"
        case .valuePerButtonClick: "value_per_button_click"
        case .valuePerCheckout: "value_per_checkout"
        case .valuePerCompletePayment: "value_per_complete_payment"
        case .valuePerCustomAppEvent: "value_per_custom_app_event"
        case .valuePerCustomPageEvent: "value_per_custom_page_event"
        case .valuePerDownloadStart: "value_per_download_start"
        case .valuePerForm: "value_per_form"
        case .valuePerInitiateCheckout: "value_per_initiate_checkout"
        case .valuePerOfflineAddPaymentInfoEvent: "value_per_offline_add_payment_info_event"
        case .valuePerOfflineAddToCartEvent: "value_per_offline_add_to_cart_event"
        case .valuePerOfflineAddToWishlistEvent: "value_per_offline_add_to_wishlist_event"
        case .valuePerOfflineClickButtonEvent: "value_per_offline_click_button_event"
        case .valuePerOfflineCompleteRegistrationEvent: "value_per_offline_complete_registration_event"
        case .valuePerOfflineContactEvent: "value_per_offline_contact_event"
        case .valuePerOfflineDownloadEvent: "value_per_offline_download_event"
        case .valuePerOfflineFormEvent: "value_per_offline_form_event"
        case .valuePerOfflineInitiateCheckoutEvent: "value_per_offline_initiate_checkout_event"
        case .valuePerOfflinePlaceOrderEvent: "value_per_offline_place_order_event"
        case .valuePerOfflineSearchEvent: "value_per_offline_search_event"
        case .valuePerOfflineShoppingEvent: "value_per_offline_shopping_event"
        case .valuePerOfflineSubscribeEvent: "value_per_offline_subscribe_event"
        case .valuePerOfflineViewContentEvent: "value_per_offline_view_content_event"
        case .valuePerOnWebAddToWishlist: "value_per_on_web_add_to_wishlist"
        case .valuePerOnWebOrder: "value_per_on_web_order"
        case .valuePerOnWebSubscribe: "value_per_on_web_subscribe"
        case .valuePerOnlineConsult: "value_per_online_consult"
        case .valuePerOnsiteAddBilling: "value_per_onsite_add_billing"
        case .valuePerOnsiteAddToWishlist: "value_per_onsite_add_to_wishlist"
        case .valuePerOnsiteForm: "value_per_onsite_form"
        case .valuePerOnsiteInitiateCheckoutCount: "value_per_onsite_initiate_checkout_count"
        case .valuePerOnsiteOnWebCart: "value_per_onsite_on_web_cart"
        case .valuePerOnsiteOnWebDetail: "value_per_onsite_on_web_detail"
        case .valuePerOnsiteShopping: "value_per_onsite_shopping"
        case .valuePerPageContentViewEvent: "value_per_page_content_view_event"
        case .valuePerPageEventSearch: "value_per_page_event_search"
        case .valuePerTotalAchieveLevel: "value_per_total_achieve_level"
        case .valuePerTotalAddToWishlist: "value_per_total_add_to_wishlist"
        case .valuePerTotalAppEventAddToCart: "value_per_total_app_event_add_to_cart"
        case .valuePerTotalCompleteTutorial: "value_per_total_complete_tutorial"
        case .valuePerTotalCreateGamerole: "value_per_total_create_gamerole"
        case .valuePerTotalCreateGroup: "value_per_total_create_group"
        case .valuePerTotalDay7Retention: "value_per_total_day7_retention"
        case .valuePerTotalInAppAdClick: "value_per_total_in_app_ad_click"
        case .valuePerTotalInAppAdImpr: "value_per_total_in_app_ad_impr"
        case .valuePerTotalJoinGroup: "value_per_total_join_group"
        case .valuePerTotalPurchase: "value_per_total_purchase"
        case .valuePerTotalRatings: "value_per_total_ratings"
        case .valuePerTotalSalesLead: "value_per_total_sales_lead"
        case .valuePerTotalSpendCredits: "value_per_total_spend_credits"
        case .valuePerTotalSubscribe: "value_per_total_subscribe"
        case .valuePerTotalUnlockAchievement: "value_per_total_unlock_achievement"
        case .valuePerTotalViewContent: "value_per_total_view_content"
        case .valuePerUserRegistration: "value_per_user_registration"
        case .valuePerWebEventAddToCart: "value_per_web_event_add_to_cart"
        case .videoPlayActions: "video_play_actions"
        case .videoViewsP100: "video_views_p100"
        case .videoViewsP25: "video_views_p25"
        case .videoViewsP50: "video_views_p50"
        case .videoViewsP75: "video_views_p75"
        case .videoWatched2S: "video_watched_2s"
        case .videoWatched6S: "video_watched_6s"
        case .viewContent: "view_content"
        case .viewContentRate: "view_content_rate"
        case .vtaAppInstall: "vta_app_install"
        case .vtaCompletePayment: "vta_complete_payment"
        case .vtaCompletePaymentRoas: "vta_complete_payment_roas"
        case .vtaCompletePaymentValue: "vta_complete_payment_value"
        case .vtaConversion: "vta_conversion"
        case .vtaPurchase: "vta_purchase"
        case .vtaRegistration: "vta_registration"
        case .webEventAddToCart: "web_event_add_to_cart"
        case .webEventAddToCartRate: "web_event_add_to_cart_rate"
        case .websiteApplicationApproval: "website_application_approval"
        case .websiteApplicationApprovalRate: "website_application_approval_rate"
        case .websiteCostPerApplicationApproval: "website_cost_per_application_approval"
        case .websiteCostPerCtaPurchase: "website_cost_per_cta_purchase"
        case .websiteCostPerCustomizeProduct: "website_cost_per_customize_product"
        case .websiteCostPerEngagedSession: "website_cost_per_engaged_session"
        case .websiteCostPerFindLocation: "website_cost_per_find_location"
        case .websiteCostPerSchedule: "website_cost_per_schedule"
        case .websiteCostPerStartTrial: "website_cost_per_start_trial"
        case .websiteCostPerSubmitApplication: "website_cost_per_submit_application"
        case .websiteCtaPurchase: "website_cta_purchase"
        case .websiteCtaPurchaseRoas: "website_cta_purchase_roas"
        case .websiteCtaPurchaseValue: "website_cta_purchase_value"
        case .websiteCustomizeProductRate: "website_customize_product_rate"
        case .websiteEngagedSessionRate: "website_engaged_session_rate"
        case .websiteFindLocationRate: "website_find_location_rate"
        case .websiteScheduleRate: "website_schedule_rate"
        case .websiteStartTrialRate: "website_start_trial_rate"
        case .websiteSubmitApplicationRate: "website_submit_application_rate"
        case .websiteTotalApplicationApprovalValue: "website_total_application_approval_value"
        case .websiteTotalCustomizeProduct: "website_total_customize_product"
        case .websiteTotalCustomizeProductValue: "website_total_customize_product_value"
        case .websiteTotalEngagedSession: "website_total_engaged_session"
        case .websiteTotalFindLocation: "website_total_find_location"
        case .websiteTotalFindLocationValue: "website_total_find_location_value"
        case .websiteTotalSchedule: "website_total_schedule"
        case .websiteTotalScheduleValue: "website_total_schedule_value"
        case .websiteTotalStartTrial: "website_total_start_trial"
        case .websiteTotalStartTrialValue: "website_total_start_trial_value"
        case .websiteTotalSubmitApplication: "website_total_submit_application"
        case .websiteTotalSubmitApplicationValue: "website_total_submit_application_value"
        case .websiteValuePerApplicationApproval: "website_value_per_application_approval"
        case .websiteValuePerCustomizeProduct: "website_value_per_customize_product"
        case .websiteValuePerFindLocation: "website_value_per_find_location"
        case .websiteValuePerSchedule: "website_value_per_schedule"
        case .websiteValuePerStartTrial: "website_value_per_start_trial"
        case .websiteValuePerSubmitApplication: "website_value_per_submit_application"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Filtering.MainMaterialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAROUSEL_NON_SPARK_ADS": .carouselNonSparkAds
            case "CAROUSEL_SPARK_ADS": .carouselSparkAds
            case "CATALOG_CAROUSEL": .catalogCarousel
            case "CATALOG_MULTI_SHOW": .catalogMultiShow
            case "CATALOG_VIDEO": .catalogVideo
            case "CATALOG_VIDEO_TEMPLATE": .catalogVideoTemplate
            case "SINGLE_IMAGE_NON_SPARK_ADS": .singleImageNonSparkAds
            case "VIDEO_NON_SPARK_ADS": .videoNonSparkAds
            case "VIDEO_SPARK_ADS": .videoSparkAds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carouselNonSparkAds: "CAROUSEL_NON_SPARK_ADS"
        case .carouselSparkAds: "CAROUSEL_SPARK_ADS"
        case .catalogCarousel: "CATALOG_CAROUSEL"
        case .catalogMultiShow: "CATALOG_MULTI_SHOW"
        case .catalogVideo: "CATALOG_VIDEO"
        case .catalogVideoTemplate: "CATALOG_VIDEO_TEMPLATE"
        case .singleImageNonSparkAds: "SINGLE_IMAGE_NON_SPARK_ADS"
        case .videoNonSparkAds: "VIDEO_NON_SPARK_ADS"
        case .videoSparkAds: "VIDEO_SPARK_ADS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Filtering {
    public enum MainMaterialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carouselNonSparkAds
        case carouselSparkAds
        case catalogCarousel
        case catalogMultiShow
        case catalogVideo
        case catalogVideoTemplate
        case singleImageNonSparkAds
        case videoNonSparkAds
        case videoSparkAds
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.SortField {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.SortType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery {
    public enum Dimensions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adTextEntityId
        case callToActionEntityId
        case interactiveAddOnEntityId
        case mainMaterialId
        case statTimeDay
        case statTimeHour
        case statTimeMonth
        case statTimeWeek
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery {
    public enum Metrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achieveLevel
        case achieveLevelRate
        case adImpressionAdRevenueDay0
        case adImpressionAdRevenueDay2
        case adImpressionAdRevenueRoasDay0
        case adImpressionAdRevenueRoasDay2
        case adImpressionAdRevenueRoasDay6
        case addBilling
        case addBillingRate
        case addPaymentInfo
        case addPaymentInfoRate
        case addToWishlist
        case addToWishlistRate
        case adsImpressionEvents
        case anchorClickRate
        case anchorClicks
        case appEventAddToCart
        case appEventAddToCartRate
        case appInstall
        case averageVideoPlay
        case avgValuePerPageview
        case buttonClick
        case buttonClickRate
        case checkout
        case checkoutRate
        case clicks
        case clicksOnHashtagChallenge
        case clicksOnMusicDisc
        case comments
        case completePayment
        case completePaymentRate
        case completePaymentRoas
        case completeTutorial
        case completeTutorialRate
        case conversion
        case conversionRateV2
        case costPerAchieveLevel
        case costPerAddBilling
        case costPerAddPaymentInfo
        case costPerAddToWishlist
        case costPerAppEventAddToCart
        case costPerAppInstall
        case costPerButtonClick
        case costPerCheckout
        case costPerCompletePayment
        case costPerCompleteTutorial
        case costPerConversion
        case costPerCreateGamerole
        case costPerCreateGroup
        case costPerCtaAppInstall
        case costPerCtaConversion
        case costPerCtaPurchase
        case costPerCtaRegistration
        case costPerCustomAppEvent
        case costPerCustomPageEvent
        case costPerDay7Retention
        case costPerDownloadStart
        case costPerEngagedViewThroughConversion
        case costPerEvtaAppInstall
        case costPerEvtaPaymentsCompleted
        case costPerEvtaPurchase
        case costPerEvtaRegistration
        case costPerForm
        case costPerInAppAdClick
        case costPerInAppAdImpr
        case costPerInitiateCheckout
        case costPerIxButtonClickCount
        case costPerIxPageViewCount
        case costPerIxProductClickCount
        case costPerJoinGroup
        case costPerLandingPageView
        case costPerLaunchApp
        case costPerLoanApply
        case costPerLoanCredit
        case costPerLoanDisbursement
        case costPerLogin
        case costPerNextDayOpen
        case costPerOfflineAddPaymentInfoEvent
        case costPerOfflineAddToCartEvent
        case costPerOfflineAddToWishlistEvent
        case costPerOfflineClickButtonEvent
        case costPerOfflineCompleteRegistrationEvent
        case costPerOfflineContactEvent
        case costPerOfflineDownloadEvent
        case costPerOfflineFormEvent
        case costPerOfflineInitiateCheckoutEvent
        case costPerOfflinePlaceOrderEvent
        case costPerOfflineSearchEvent
        case costPerOfflineShoppingEvent
        case costPerOfflineSubscribeEvent
        case costPerOfflineViewContentEvent
        case costPerOnWebAddToWishlist
        case costPerOnWebOrder
        case costPerOnWebSubscribe
        case costPerOnlineConsult
        case costPerOnsiteAddBilling
        case costPerOnsiteAddToWishlist
        case costPerOnsiteDestinationVisit
        case costPerOnsiteDownloadStart
        case costPerOnsiteForm
        case costPerOnsiteInitiateCheckoutCount
        case costPerOnsiteOnWebCart
        case costPerOnsiteOnWebDetail
        case costPerOnsiteShopping
        case costPerPageContentViewEvent
        case costPerPageEventSearch
        case costPerPageview
        case costPerPurchase
        case costPerRatings
        case costPerRegistration
        case costPerSalesLead
        case costPerSearch
        case costPerSpendCredits
        case costPerStartTrial
        case costPerSubscribe
        case costPerTotalAchieveLevel
        case costPerTotalAddToWishlist
        case costPerTotalAppEventAddToCart
        case costPerTotalCheckout
        case costPerTotalCompleteTutorial
        case costPerTotalCreateGamerole
        case costPerTotalCreateGroup
        case costPerTotalDay7Retention
        case costPerTotalInAppAdClick
        case costPerTotalInAppAdImpr
        case costPerTotalJoinGroup
        case costPerTotalLaunchApp
        case costPerTotalLoanApply
        case costPerTotalLoanCredit
        case costPerTotalLoanDisbursement
        case costPerTotalLogin
        case costPerTotalNextDayOpen
        case costPerTotalPurchase
        case costPerTotalRatings
        case costPerTotalRegistration
        case costPerTotalSalesLead
        case costPerTotalSearch
        case costPerTotalSpendCredits
        case costPerTotalStartTrial
        case costPerTotalSubscribe
        case costPerTotalUnlockAchievement
        case costPerTotalViewContent
        case costPerUniqueAdImpressionEvent
        case costPerUniqueCustomAppEvent
        case costPerUnlockAchievement
        case costPerUserRegistration
        case costPerViewContent
        case costPerVtaAppInstall
        case costPerVtaConversion
        case costPerVtaPaymentsCompleted
        case costPerVtaPurchase
        case costPerVtaRegistration
        case costPerWebEventAddToCart
        case costPreAdImpressionEvent
        case costTotalAddPaymentInfo
        case countdownStickerRecallClicks
        case cpc
        case cpm
        case createGamerole
        case createGameroleRate
        case createGroup
        case createGroupRate
        case ctaAppInstall
        case ctaConversion
        case ctaPurchase
        case ctaRegistration
        case ctr
        case customAppEventRate
        case customAppEvents
        case customAppEventsValue
        case customPageEventRate
        case customPageEvents
        case customPageEventsValue
        case customizedAdImpressionEventRate
        case day7Retention
        case day7RetentionRate
        case downloadStart
        case downloadStartRate
        case duetClicks
        case engagedView
        case engagedView15S
        case engagedViewThroughConversions
        case engagementRate
        case engagements
        case evtaAppInstall
        case evtaPaymentsCompleted
        case evtaPurchase
        case evtaRegistration
        case follows
        case form
        case formRate
        case grossImpressions
        case impressions
        case inAppAdClick
        case inAppAdClickRate
        case inAppAdImpr
        case inAppAdImprRate
        case initiateCheckout
        case initiateCheckoutRate
        case interactiveAddOnActivityClicks
        case interactiveAddOnDestinationClicks
        case interactiveAddOnImpressions
        case interactiveAddOnOptionAClicks
        case interactiveAddOnOptionBClicks
        case ixAverageVideoPlay
        case ixButtonClickCount
        case ixButtonClickCountRate
        case ixPageDurationAvg
        case ixPageViewCount
        case ixPageViewCountRate
        case ixPageViewrateAvg
        case ixProductClickCount
        case ixProductClickCountRate
        case ixVideoViews
        case ixVideoViewsP100
        case ixVideoViewsP25
        case ixVideoViewsP50
        case ixVideoViewsP75
        case joinGroup
        case joinGroupRate
        case landingPageViewRate
        case launchApp
        case launchAppRate
        case likes
        case liveEffectiveViews
        case liveProductClicks
        case liveViews
        case loanApply
        case loanApplyRate
        case loanCredit
        case loanCreditRate
        case loanDisbursement
        case loanDisbursementRate
        case login
        case loginRate
        case messagingConversationRateInstantMessagingApp
        case messagingConversationRateTiktokDirectMessage
        case messagingCostPerConversationInstantMessagingApp
        case messagingCostPerConversationTiktokDirectMessage
        case messagingTotalConversationInstantMessagingApp
        case messagingTotalConversationTiktokDirectMessage
        case nextDayOpen
        case nextDayOpenRate
        case offlineAddPaymentInfoEventRate
        case offlineAddPaymentInfoEvents
        case offlineAddPaymentInfoEventsValue
        case offlineAddToCartEventRate
        case offlineAddToCartEvents
        case offlineAddToCartEventsValue
        case offlineAddToWishlistEventRate
        case offlineAddToWishlistEvents
        case offlineAddToWishlistEventsValue
        case offlineApplicationApproval
        case offlineApplicationApprovalRate
        case offlineClickButtonEventRate
        case offlineClickButtonEvents
        case offlineClickButtonEventsValue
        case offlineCompleteRegistrationEventRate
        case offlineCompleteRegistrationEvents
        case offlineCompleteRegistrationEventsValue
        case offlineContactEventRate
        case offlineContactEvents
        case offlineContactEventsValue
        case offlineCostPerApplicationApproval
        case offlineCostPerCrmEvent
        case offlineCostPerCustomEvent
        case offlineCostPerCustomizeProduct
        case offlineCostPerFindLocation
        case offlineCostPerPreferredLead
        case offlineCostPerSchedule
        case offlineCostPerStartTrial
        case offlineCostPerSubmitApplication
        case offlineCrmEventRate
        case offlineCrmEventValue
        case offlineCustomEventRate
        case offlineCustomizeProductRate
        case offlineDownloadEventRate
        case offlineDownloadEvents
        case offlineDownloadEventsValue
        case offlineFindLocationRate
        case offlineFormEventRate
        case offlineFormEvents
        case offlineFormEventsValue
        case offlineInitiateCheckoutEventRate
        case offlineInitiateCheckoutEvents
        case offlineInitiateCheckoutEventsValue
        case offlinePlaceOrderEventRate
        case offlinePlaceOrderEvents
        case offlinePlaceOrderEventsValue
        case offlinePreferredLeadRate
        case offlinePreferredLeads
        case offlineScheduleRate
        case offlineSearchEventRate
        case offlineSearchEvents
        case offlineSearchEventsValue
        case offlineShoppingEventRate
        case offlineShoppingEvents
        case offlineShoppingEventsRoas
        case offlineShoppingEventsValue
        case offlineStartTrialRate
        case offlineSubmitApplicationRate
        case offlineSubscribeEventRate
        case offlineSubscribeEvents
        case offlineSubscribeEventsValue
        case offlineTotalApplicationApprovalValue
        case offlineTotalCrmEvents
        case offlineTotalCustomEventValue
        case offlineTotalCustomEvents
        case offlineTotalCustomizeProduct
        case offlineTotalCustomizeProductValue
        case offlineTotalFindLocation
        case offlineTotalFindLocationValue
        case offlineTotalSchedule
        case offlineTotalScheduleValue
        case offlineTotalStartTrial
        case offlineTotalStartTrialValue
        case offlineTotalSubmitApplication
        case offlineTotalSubmitApplicationValue
        case offlineValuePerApplicationApproval
        case offlineValuePerCrmEvent
        case offlineValuePerCustomEvent
        case offlineValuePerCustomizeProduct
        case offlineValuePerFindLocation
        case offlineValuePerSchedule
        case offlineValuePerStartTrial
        case offlineValuePerSubmitApplication
        case offlineViewContentEventRate
        case offlineViewContentEvents
        case offlineViewContentEventsValue
        case onWebAddToWishlist
        case onWebAddToWishlistPerClick
        case onWebOrder
        case onWebOrderRate
        case onWebSubscribe
        case onWebSubscribePerClick
        case onlineConsult
        case onlineConsultRate
        case onsiteActiveByConversionTime
        case onsiteAdImpressionAdRevenueCalendarDay0
        case onsiteAdImpressionAdRevenueCalendarDay13
        case onsiteAdImpressionAdRevenueCalendarDay6
        case onsiteAdImpressionAdRevenueDay0
        case onsiteAdImpressionAdRevenueDay13
        case onsiteAdImpressionAdRevenueDay6
        case onsiteAdImpressionAdRevenueRoasCalendarDay0
        case onsiteAdImpressionAdRevenueRoasCalendarDay13
        case onsiteAdImpressionAdRevenueRoasCalendarDay6
        case onsiteAdImpressionAdRevenueRoasDay0
        case onsiteAdImpressionAdRevenueRoasDay13
        case onsiteAdImpressionAdRevenueRoasDay6
        case onsiteAdImpressionRate
        case onsiteAddBilling
        case onsiteAddBillingRate
        case onsiteAddToCartRate
        case onsiteAddToWishlist
        case onsiteAddToWishlistRate
        case onsiteCheckoutInitiationRate
        case onsiteCostPerActive
        case onsiteCostPerActiveByConversionTime
        case onsiteCostPerAddToCart
        case onsiteCostPerCheckoutInitiation
        case onsiteCostPerProductDetailsPageView
        case onsiteCostPerPurchase
        case onsiteCostPerTotalAdImpression
        case onsiteCostPerTotalLaunch
        case onsiteCostPerTotalRegistration
        case onsiteCostPerUniqueAdImpression
        case onsiteCostPerUniqueLaunch
        case onsiteCostPerUniquePurchase
        case onsiteCostPerUniqueRegistration
        case onsiteDestinationVisitRate
        case onsiteDestinationVisits
        case onsiteDownloadStart
        case onsiteDownloadStartRate
        case onsiteForm
        case onsiteFormRate
        case onsiteInitiateCheckoutCount
        case onsiteInitiateCheckoutCountRate
        case onsiteLaunchRate
        case onsiteOnWebCart
        case onsiteOnWebCartRate
        case onsiteOnWebDetail
        case onsiteOnWebDetailRate
        case onsiteProductDetailsPageViewRate
        case onsitePurchaseRate
        case onsitePurchaseRoasCalendarDay0
        case onsitePurchaseRoasCalendarDay13
        case onsitePurchaseRoasCalendarDay6
        case onsitePurchaseRoasDay0
        case onsitePurchaseRoasDay13
        case onsitePurchaseRoasDay6
        case onsitePurchaseValueCalendarDay0
        case onsitePurchaseValueCalendarDay13
        case onsitePurchaseValueCalendarDay6
        case onsitePurchaseValueDay0
        case onsitePurchaseValueDay13
        case onsitePurchaseValueDay6
        case onsitePurchasesRoas
        case onsiteRegistrationRate
        case onsiteShopping
        case onsiteShoppingRate
        case onsiteShoppingRoas
        case onsiteTotalActive
        case onsiteTotalAdImpression
        case onsiteTotalAdImpressionValue
        case onsiteTotalAddToCart
        case onsiteTotalAddToCartValue
        case onsiteTotalCheckoutInitiation
        case onsiteTotalCheckoutInitiationValue
        case onsiteTotalFilteredOutFormSubmission
        case onsiteTotalLaunch
        case onsiteTotalProductDetailsPageView
        case onsiteTotalProductDetailsPageViewValue
        case onsiteTotalPurchase
        case onsiteTotalPurchaseValue
        case onsiteTotalRegistration
        case onsiteUniqueAdImpression
        case onsiteUniqueLaunch
        case onsiteUniquePurchase
        case onsiteUniqueRegistration
        case onsiteValuePerAdImpressionValue
        case onsiteValuePerAddToCart
        case onsiteValuePerCheckoutInitiation
        case onsiteValuePerProductDetailsPageView
        case onsiteValuePerPurchase
        case pageContentViewEventRate
        case pageContentViewEvents
        case pageEventSearch
        case pageEventSearchRate
        case pageviewRate
        case paidEngagedView
        case paidEngagedView15S
        case paidEngagementEngagedView
        case paidEngagementEngagedView15S
        case playableDownloadButtonClickCount
        case playableFirstSceneViewCount
        case playablePageViewCount
        case playableSecondSceneViewCount
        case playableThirdSceneViewCount
        case productClicks
        case productCta
        case productImpressions
        case profileVisits
        case profileVisitsRate
        case purchase
        case purchaseRate
        case ratings
        case ratingsRate
        case realTimeAppInstall
        case realTimeAppInstallCost
        case realTimeConversion
        case realTimeConversionRateV2
        case realTimeCostPerConversion
        case registration
        case registrationRate
        case salesLead
        case salesLeadRate
        case search
        case searchRate
        case shares
        case shopGrossRevenueByOrderSubmission
        case shopTotalItemsPurchased
        case shopTotalPurchaseByOrderSubmission
        case singleImageCtr
        case singleImageImpressionRate
        case singleImageImpressions
        case skanAchieveLevel
        case skanAchieveLevelRate
        case skanAddPaymentInfo
        case skanAddPaymentInfoRate
        case skanAddToCart
        case skanAddToCartRate
        case skanAddToWishlist
        case skanAddToWishlistRate
        case skanAppInstall
        case skanAppInstallWithheld
        case skanCheckout
        case skanCheckoutRate
        case skanCompleteTutorial
        case skanCompleteTutorialRate
        case skanConversion
        case skanConversionRateV2
        case skanCostPerAchieveLevel
        case skanCostPerAddPaymentInfo
        case skanCostPerAddToCart
        case skanCostPerAddToWishlist
        case skanCostPerAppInstall
        case skanCostPerCheckout
        case skanCostPerCompleteTutorial
        case skanCostPerConversion
        case skanCostPerCreateGamerole
        case skanCostPerCreateGroup
        case skanCostPerCtaAppInstall
        case skanCostPerCtaConversion
        case skanCostPerCtaPurchase
        case skanCostPerCtaRegistration
        case skanCostPerInAppAdClick
        case skanCostPerInAppAdImpr
        case skanCostPerJoinGroup
        case skanCostPerLaunchApp
        case skanCostPerLoanApply
        case skanCostPerLoanCredit
        case skanCostPerLoanDisbursement
        case skanCostPerLogin
        case skanCostPerPurchase
        case skanCostPerRatings
        case skanCostPerRegistration
        case skanCostPerResult
        case skanCostPerSalesLead
        case skanCostPerSearch
        case skanCostPerSpendCredits
        case skanCostPerStartTrial
        case skanCostPerSubscribe
        case skanCostPerTotalAchieveLevel
        case skanCostPerTotalAddToCart
        case skanCostPerTotalAddToWishlist
        case skanCostPerTotalCheckout
        case skanCostPerTotalCompleteTutorial
        case skanCostPerTotalCreateGamerole
        case skanCostPerTotalCreateGroup
        case skanCostPerTotalInAppAdClick
        case skanCostPerTotalInAppAdImpr
        case skanCostPerTotalJoinGroup
        case skanCostPerTotalLaunchApp
        case skanCostPerTotalLoanApply
        case skanCostPerTotalLoanCredit
        case skanCostPerTotalLoanDisbursement
        case skanCostPerTotalLogin
        case skanCostPerTotalPurchase
        case skanCostPerTotalRatings
        case skanCostPerTotalRegistration
        case skanCostPerTotalSalesLead
        case skanCostPerTotalSearch
        case skanCostPerTotalSpendCredits
        case skanCostPerTotalStartTrial
        case skanCostPerTotalSubscribe
        case skanCostPerTotalUnlockAchievement
        case skanCostPerTotalViewContent
        case skanCostPerUnlockAchievement
        case skanCostPerViewContent
        case skanCostPerVtaAppInstall
        case skanCostPerVtaConversion
        case skanCostPerVtaPurchase
        case skanCostPerVtaRegistration
        case skanCostTotalAddPaymentInfo
        case skanCreateGamerole
        case skanCreateGameroleRate
        case skanCreateGroup
        case skanCreateGroupRate
        case skanCtaAppInstall
        case skanCtaConversion
        case skanCtaPurchase
        case skanCtaRegistration
        case skanInAppAdClick
        case skanInAppAdClickRate
        case skanInAppAdImpr
        case skanInAppAdImprRate
        case skanJoinGroup
        case skanJoinGroupRate
        case skanLaunchApp
        case skanLaunchAppRate
        case skanLoanApply
        case skanLoanApplyRate
        case skanLoanCredit
        case skanLoanCreditRate
        case skanLoanDisbursement
        case skanLoanDisbursementRate
        case skanLogin
        case skanLoginRate
        case skanPurchase
        case skanPurchaseRate
        case skanRatings
        case skanRatingsRate
        case skanRegistration
        case skanRegistrationRate
        case skanResult
        case skanResultRate
        case skanSalesLead
        case skanSalesLeadRate
        case skanSearch
        case skanSearchRate
        case skanSpendCredits
        case skanSpendCreditsRate
        case skanStartTrial
        case skanStartTrialRate
        case skanSubscribe
        case skanSubscribeRate
        case skanTotalAchieveLevel
        case skanTotalAchieveLevelValue
        case skanTotalAddPaymentInfo
        case skanTotalAddToCart
        case skanTotalAddToCartValue
        case skanTotalAddToWishlist
        case skanTotalAddToWishlistValue
        case skanTotalCheckout
        case skanTotalCheckoutValue
        case skanTotalCompleteTutorial
        case skanTotalCompleteTutorialValue
        case skanTotalCreateGamerole
        case skanTotalCreateGameroleValue
        case skanTotalCreateGroup
        case skanTotalCreateGroupValue
        case skanTotalInAppAdClick
        case skanTotalInAppAdClickValue
        case skanTotalInAppAdImpr
        case skanTotalInAppAdImprValue
        case skanTotalJoinGroup
        case skanTotalJoinGroupValue
        case skanTotalLaunchApp
        case skanTotalLoanApply
        case skanTotalLoanCredit
        case skanTotalLoanDisbursement
        case skanTotalLogin
        case skanTotalPurchase
        case skanTotalPurchaseValue
        case skanTotalRatings
        case skanTotalRatingsValue
        case skanTotalRegistration
        case skanTotalRepetitiveActivePayRoas
        case skanTotalSalesLead
        case skanTotalSalesLeadValue
        case skanTotalSearch
        case skanTotalSpendCredits
        case skanTotalSpendCreditsValue
        case skanTotalStartTrial
        case skanTotalSubscribe
        case skanTotalSubscribeValue
        case skanTotalUnlockAchievement
        case skanTotalUnlockAchievementValue
        case skanTotalViewContent
        case skanTotalViewContentValue
        case skanUnlockAchievement
        case skanUnlockAchievementRate
        case skanViewContent
        case skanViewContentRate
        case skanVtaAppInstall
        case skanVtaConversion
        case skanVtaPurchase
        case skanVtaRegistration
        case soundUsageClicks
        case spend
        case spendCredits
        case spendCreditsRate
        case startTrial
        case startTrialRate
        case stitchClicks
        case subscribe
        case subscribeRate
        case totalAchieveLevel
        case totalAchieveLevelValue
        case totalActivePayRoas
        case totalAdImpressionEventsValue
        case totalAdImpressionRoas
        case totalAddBillingValue
        case totalAddPaymentInfo
        case totalAddToWishlist
        case totalAddToWishlistValue
        case totalAppEventAddToCart
        case totalAppEventAddToCartValue
        case totalButtonClickValue
        case totalCheckout
        case totalCheckoutValue
        case totalCompletePaymentRate
        case totalCompleteTutorial
        case totalCompleteTutorialValue
        case totalCreateGamerole
        case totalCreateGameroleValue
        case totalCreateGroup
        case totalCreateGroupValue
        case totalDay7Retention
        case totalDay7RetentionValue
        case totalDownloadStartValue
        case totalFormValue
        case totalInAppAdClick
        case totalInAppAdClickValue
        case totalInAppAdImpr
        case totalInAppAdImprValue
        case totalInitiateCheckoutValue
        case totalJoinGroup
        case totalJoinGroupValue
        case totalLandingPageView
        case totalLaunchApp
        case totalLoanApply
        case totalLoanCredit
        case totalLoanDisbursement
        case totalLogin
        case totalNextDayOpen
        case totalOnWebAddToWishlistValue
        case totalOnWebOrderValue
        case totalOnWebSubscribeValue
        case totalOnlineConsultValue
        case totalOnsiteAddBillingValue
        case totalOnsiteAddToWishlistValue
        case totalOnsiteFormValue
        case totalOnsiteInitiateCheckoutCountValue
        case totalOnsiteOnWebCartValue
        case totalOnsiteOnWebDetailValue
        case totalOnsiteShoppingValue
        case totalPageEventSearchValue
        case totalPageViewContentEventsValue
        case totalPageview
        case totalPurchase
        case totalPurchaseRoasDay0
        case totalPurchaseRoasDay2
        case totalPurchaseRoasDay6
        case totalPurchaseValue
        case totalPurchaseValueDay0
        case totalPurchaseValueDay2
        case totalPurchaseValueDay6
        case totalRatings
        case totalRatingsValue
        case totalRegistration
        case totalSalesLead
        case totalSalesLeadValue
        case totalSearch
        case totalSpendCredits
        case totalSpendCreditsValue
        case totalStartTrial
        case totalSubscribe
        case totalSubscribeValue
        case totalUnlockAchievement
        case totalUnlockAchievementValue
        case totalUserRegistrationValue
        case totalValuePerPageview
        case totalViewContent
        case totalViewContentValue
        case totalWebEventAddToCartValue
        case ttPlaylistVisit
        case ttPlaylistVisitRate
        case uniqueAdImpressionEvents
        case uniqueCustomAppEvents
        case unlockAchievement
        case unlockAchievementRate
        case userRegistration
        case userRegistrationRate
        case valuePerAdImpressionEvent
        case valuePerAddBilling
        case valuePerButtonClick
        case valuePerCheckout
        case valuePerCompletePayment
        case valuePerCustomAppEvent
        case valuePerCustomPageEvent
        case valuePerDownloadStart
        case valuePerForm
        case valuePerInitiateCheckout
        case valuePerOfflineAddPaymentInfoEvent
        case valuePerOfflineAddToCartEvent
        case valuePerOfflineAddToWishlistEvent
        case valuePerOfflineClickButtonEvent
        case valuePerOfflineCompleteRegistrationEvent
        case valuePerOfflineContactEvent
        case valuePerOfflineDownloadEvent
        case valuePerOfflineFormEvent
        case valuePerOfflineInitiateCheckoutEvent
        case valuePerOfflinePlaceOrderEvent
        case valuePerOfflineSearchEvent
        case valuePerOfflineShoppingEvent
        case valuePerOfflineSubscribeEvent
        case valuePerOfflineViewContentEvent
        case valuePerOnWebAddToWishlist
        case valuePerOnWebOrder
        case valuePerOnWebSubscribe
        case valuePerOnlineConsult
        case valuePerOnsiteAddBilling
        case valuePerOnsiteAddToWishlist
        case valuePerOnsiteForm
        case valuePerOnsiteInitiateCheckoutCount
        case valuePerOnsiteOnWebCart
        case valuePerOnsiteOnWebDetail
        case valuePerOnsiteShopping
        case valuePerPageContentViewEvent
        case valuePerPageEventSearch
        case valuePerTotalAchieveLevel
        case valuePerTotalAddToWishlist
        case valuePerTotalAppEventAddToCart
        case valuePerTotalCompleteTutorial
        case valuePerTotalCreateGamerole
        case valuePerTotalCreateGroup
        case valuePerTotalDay7Retention
        case valuePerTotalInAppAdClick
        case valuePerTotalInAppAdImpr
        case valuePerTotalJoinGroup
        case valuePerTotalPurchase
        case valuePerTotalRatings
        case valuePerTotalSalesLead
        case valuePerTotalSpendCredits
        case valuePerTotalSubscribe
        case valuePerTotalUnlockAchievement
        case valuePerTotalViewContent
        case valuePerUserRegistration
        case valuePerWebEventAddToCart
        case videoPlayActions
        case videoViewsP100
        case videoViewsP25
        case videoViewsP50
        case videoViewsP75
        case videoWatched2S
        case videoWatched6S
        case viewContent
        case viewContentRate
        case vtaAppInstall
        case vtaCompletePayment
        case vtaCompletePaymentRoas
        case vtaCompletePaymentValue
        case vtaConversion
        case vtaPurchase
        case vtaRegistration
        case webEventAddToCart
        case webEventAddToCartRate
        case websiteApplicationApproval
        case websiteApplicationApprovalRate
        case websiteCostPerApplicationApproval
        case websiteCostPerCtaPurchase
        case websiteCostPerCustomizeProduct
        case websiteCostPerEngagedSession
        case websiteCostPerFindLocation
        case websiteCostPerSchedule
        case websiteCostPerStartTrial
        case websiteCostPerSubmitApplication
        case websiteCtaPurchase
        case websiteCtaPurchaseRoas
        case websiteCtaPurchaseValue
        case websiteCustomizeProductRate
        case websiteEngagedSessionRate
        case websiteFindLocationRate
        case websiteScheduleRate
        case websiteStartTrialRate
        case websiteSubmitApplicationRate
        case websiteTotalApplicationApprovalValue
        case websiteTotalCustomizeProduct
        case websiteTotalCustomizeProductValue
        case websiteTotalEngagedSession
        case websiteTotalFindLocation
        case websiteTotalFindLocationValue
        case websiteTotalSchedule
        case websiteTotalScheduleValue
        case websiteTotalStartTrial
        case websiteTotalStartTrialValue
        case websiteTotalSubmitApplication
        case websiteTotalSubmitApplicationValue
        case websiteValuePerApplicationApproval
        case websiteValuePerCustomizeProduct
        case websiteValuePerFindLocation
        case websiteValuePerSchedule
        case websiteValuePerStartTrial
        case websiteValuePerSubmitApplication
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var adTextEntityIds: [String]?
        public var adgroupIds: [String]?
        public var callToActionEntityIds: [String]?
        public var campaignIds: [String]?
        public var interactiveAddOnEntityIds: [String]?
        public var mainMaterialIds: [String]?
        public var mainMaterialTypes: [TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Filtering.MainMaterialTypes]?
        public var smartPlusAdIds: [String]?

        public init(
            adTextEntityIds: [String]? = nil,
            adgroupIds: [String]? = nil,
            callToActionEntityIds: [String]? = nil,
            campaignIds: [String]? = nil,
            interactiveAddOnEntityIds: [String]? = nil,
            mainMaterialIds: [String]? = nil,
            mainMaterialTypes: [TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Filtering.MainMaterialTypes]? = nil,
            smartPlusAdIds: [String]? = nil
        ) {
            self.adTextEntityIds = adTextEntityIds
            self.adgroupIds = adgroupIds
            self.callToActionEntityIds = callToActionEntityIds
            self.campaignIds = campaignIds
            self.interactiveAddOnEntityIds = interactiveAddOnEntityIds
            self.mainMaterialIds = mainMaterialIds
            self.mainMaterialTypes = mainMaterialTypes
            self.smartPlusAdIds = smartPlusAdIds
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case achieveLevel = "achieve_level"
        case achieveLevelRate = "achieve_level_rate"
        case adImpressionAdRevenueDay0 = "ad_impression_ad_revenue_day0"
        case adImpressionAdRevenueDay2 = "ad_impression_ad_revenue_day2"
        case adImpressionAdRevenueRoasDay0 = "ad_impression_ad_revenue_roas_day0"
        case adImpressionAdRevenueRoasDay2 = "ad_impression_ad_revenue_roas_day2"
        case adImpressionAdRevenueRoasDay6 = "ad_impression_ad_revenue_roas_day6"
        case addBilling = "add_billing"
        case addBillingRate = "add_billing_rate"
        case addPaymentInfo = "add_payment_info"
        case addPaymentInfoRate = "add_payment_info_rate"
        case addToWishlist = "add_to_wishlist"
        case addToWishlistRate = "add_to_wishlist_rate"
        case adsImpressionEvents = "ads_impression_events"
        case anchorClickRate = "anchor_click_rate"
        case anchorClicks = "anchor_clicks"
        case appEventAddToCart = "app_event_add_to_cart"
        case appEventAddToCartRate = "app_event_add_to_cart_rate"
        case appInstall = "app_install"
        case averageVideoPlay = "average_video_play"
        case avgValuePerPageview = "avg_value_per_pageview"
        case buttonClick = "button_click"
        case buttonClickRate = "button_click_rate"
        case checkout
        case checkoutRate = "checkout_rate"
        case clicks
        case clicksOnHashtagChallenge = "clicks_on_hashtag_challenge"
        case clicksOnMusicDisc = "clicks_on_music_disc"
        case comments
        case completePayment = "complete_payment"
        case completePaymentRate = "complete_payment_rate"
        case completePaymentRoas = "complete_payment_roas"
        case completeTutorial = "complete_tutorial"
        case completeTutorialRate = "complete_tutorial_rate"
        case conversion
        case conversionRateV2 = "conversion_rate_v2"
        case costPerAchieveLevel = "cost_per_achieve_level"
        case costPerAddBilling = "cost_per_add_billing"
        case costPerAddPaymentInfo = "cost_per_add_payment_info"
        case costPerAddToWishlist = "cost_per_add_to_wishlist"
        case costPerAppEventAddToCart = "cost_per_app_event_add_to_cart"
        case costPerAppInstall = "cost_per_app_install"
        case costPerButtonClick = "cost_per_button_click"
        case costPerCheckout = "cost_per_checkout"
        case costPerCompletePayment = "cost_per_complete_payment"
        case costPerCompleteTutorial = "cost_per_complete_tutorial"
        case costPerConversion = "cost_per_conversion"
        case costPerCreateGamerole = "cost_per_create_gamerole"
        case costPerCreateGroup = "cost_per_create_group"
        case costPerCtaAppInstall = "cost_per_cta_app_install"
        case costPerCtaConversion = "cost_per_cta_conversion"
        case costPerCtaPurchase = "cost_per_cta_purchase"
        case costPerCtaRegistration = "cost_per_cta_registration"
        case costPerCustomAppEvent = "cost_per_custom_app_event"
        case costPerCustomPageEvent = "cost_per_custom_page_event"
        case costPerDay7Retention = "cost_per_day7_retention"
        case costPerDownloadStart = "cost_per_download_start"
        case costPerEngagedViewThroughConversion = "cost_per_engaged_view_through_conversion"
        case costPerEvtaAppInstall = "cost_per_evta_app_install"
        case costPerEvtaPaymentsCompleted = "cost_per_evta_payments_completed"
        case costPerEvtaPurchase = "cost_per_evta_purchase"
        case costPerEvtaRegistration = "cost_per_evta_registration"
        case costPerForm = "cost_per_form"
        case costPerInAppAdClick = "cost_per_in_app_ad_click"
        case costPerInAppAdImpr = "cost_per_in_app_ad_impr"
        case costPerInitiateCheckout = "cost_per_initiate_checkout"
        case costPerIxButtonClickCount = "cost_per_ix_button_click_count"
        case costPerIxPageViewCount = "cost_per_ix_page_view_count"
        case costPerIxProductClickCount = "cost_per_ix_product_click_count"
        case costPerJoinGroup = "cost_per_join_group"
        case costPerLandingPageView = "cost_per_landing_page_view"
        case costPerLaunchApp = "cost_per_launch_app"
        case costPerLoanApply = "cost_per_loan_apply"
        case costPerLoanCredit = "cost_per_loan_credit"
        case costPerLoanDisbursement = "cost_per_loan_disbursement"
        case costPerLogin = "cost_per_login"
        case costPerNextDayOpen = "cost_per_next_day_open"
        case costPerOfflineAddPaymentInfoEvent = "cost_per_offline_add_payment_info_event"
        case costPerOfflineAddToCartEvent = "cost_per_offline_add_to_cart_event"
        case costPerOfflineAddToWishlistEvent = "cost_per_offline_add_to_wishlist_event"
        case costPerOfflineClickButtonEvent = "cost_per_offline_click_button_event"
        case costPerOfflineCompleteRegistrationEvent = "cost_per_offline_complete_registration_event"
        case costPerOfflineContactEvent = "cost_per_offline_contact_event"
        case costPerOfflineDownloadEvent = "cost_per_offline_download_event"
        case costPerOfflineFormEvent = "cost_per_offline_form_event"
        case costPerOfflineInitiateCheckoutEvent = "cost_per_offline_initiate_checkout_event"
        case costPerOfflinePlaceOrderEvent = "cost_per_offline_place_order_event"
        case costPerOfflineSearchEvent = "cost_per_offline_search_event"
        case costPerOfflineShoppingEvent = "cost_per_offline_shopping_event"
        case costPerOfflineSubscribeEvent = "cost_per_offline_subscribe_event"
        case costPerOfflineViewContentEvent = "cost_per_offline_view_content_event"
        case costPerOnWebAddToWishlist = "cost_per_on_web_add_to_wishlist"
        case costPerOnWebOrder = "cost_per_on_web_order"
        case costPerOnWebSubscribe = "cost_per_on_web_subscribe"
        case costPerOnlineConsult = "cost_per_online_consult"
        case costPerOnsiteAddBilling = "cost_per_onsite_add_billing"
        case costPerOnsiteAddToWishlist = "cost_per_onsite_add_to_wishlist"
        case costPerOnsiteDestinationVisit = "cost_per_onsite_destination_visit"
        case costPerOnsiteDownloadStart = "cost_per_onsite_download_start"
        case costPerOnsiteForm = "cost_per_onsite_form"
        case costPerOnsiteInitiateCheckoutCount = "cost_per_onsite_initiate_checkout_count"
        case costPerOnsiteOnWebCart = "cost_per_onsite_on_web_cart"
        case costPerOnsiteOnWebDetail = "cost_per_onsite_on_web_detail"
        case costPerOnsiteShopping = "cost_per_onsite_shopping"
        case costPerPageContentViewEvent = "cost_per_page_content_view_event"
        case costPerPageEventSearch = "cost_per_page_event_search"
        case costPerPageview = "cost_per_pageview"
        case costPerPurchase = "cost_per_purchase"
        case costPerRatings = "cost_per_ratings"
        case costPerRegistration = "cost_per_registration"
        case costPerSalesLead = "cost_per_sales_lead"
        case costPerSearch = "cost_per_search"
        case costPerSpendCredits = "cost_per_spend_credits"
        case costPerStartTrial = "cost_per_start_trial"
        case costPerSubscribe = "cost_per_subscribe"
        case costPerTotalAchieveLevel = "cost_per_total_achieve_level"
        case costPerTotalAddToWishlist = "cost_per_total_add_to_wishlist"
        case costPerTotalAppEventAddToCart = "cost_per_total_app_event_add_to_cart"
        case costPerTotalCheckout = "cost_per_total_checkout"
        case costPerTotalCompleteTutorial = "cost_per_total_complete_tutorial"
        case costPerTotalCreateGamerole = "cost_per_total_create_gamerole"
        case costPerTotalCreateGroup = "cost_per_total_create_group"
        case costPerTotalDay7Retention = "cost_per_total_day7_retention"
        case costPerTotalInAppAdClick = "cost_per_total_in_app_ad_click"
        case costPerTotalInAppAdImpr = "cost_per_total_in_app_ad_impr"
        case costPerTotalJoinGroup = "cost_per_total_join_group"
        case costPerTotalLaunchApp = "cost_per_total_launch_app"
        case costPerTotalLoanApply = "cost_per_total_loan_apply"
        case costPerTotalLoanCredit = "cost_per_total_loan_credit"
        case costPerTotalLoanDisbursement = "cost_per_total_loan_disbursement"
        case costPerTotalLogin = "cost_per_total_login"
        case costPerTotalNextDayOpen = "cost_per_total_next_day_open"
        case costPerTotalPurchase = "cost_per_total_purchase"
        case costPerTotalRatings = "cost_per_total_ratings"
        case costPerTotalRegistration = "cost_per_total_registration"
        case costPerTotalSalesLead = "cost_per_total_sales_lead"
        case costPerTotalSearch = "cost_per_total_search"
        case costPerTotalSpendCredits = "cost_per_total_spend_credits"
        case costPerTotalStartTrial = "cost_per_total_start_trial"
        case costPerTotalSubscribe = "cost_per_total_subscribe"
        case costPerTotalUnlockAchievement = "cost_per_total_unlock_achievement"
        case costPerTotalViewContent = "cost_per_total_view_content"
        case costPerUniqueAdImpressionEvent = "cost_per_unique_ad_impression_event"
        case costPerUniqueCustomAppEvent = "cost_per_unique_custom_app_event"
        case costPerUnlockAchievement = "cost_per_unlock_achievement"
        case costPerUserRegistration = "cost_per_user_registration"
        case costPerViewContent = "cost_per_view_content"
        case costPerVtaAppInstall = "cost_per_vta_app_install"
        case costPerVtaConversion = "cost_per_vta_conversion"
        case costPerVtaPaymentsCompleted = "cost_per_vta_payments_completed"
        case costPerVtaPurchase = "cost_per_vta_purchase"
        case costPerVtaRegistration = "cost_per_vta_registration"
        case costPerWebEventAddToCart = "cost_per_web_event_add_to_cart"
        case costPreAdImpressionEvent = "cost_pre_ad_impression_event"
        case costTotalAddPaymentInfo = "cost_total_add_payment_info"
        case countdownStickerRecallClicks = "countdown_sticker_recall_clicks"
        case cpc
        case cpm
        case createGamerole = "create_gamerole"
        case createGameroleRate = "create_gamerole_rate"
        case createGroup = "create_group"
        case createGroupRate = "create_group_rate"
        case ctaAppInstall = "cta_app_install"
        case ctaConversion = "cta_conversion"
        case ctaPurchase = "cta_purchase"
        case ctaRegistration = "cta_registration"
        case ctr
        case customAppEventRate = "custom_app_event_rate"
        case customAppEvents = "custom_app_events"
        case customAppEventsValue = "custom_app_events_value"
        case customPageEventRate = "custom_page_event_rate"
        case customPageEvents = "custom_page_events"
        case customPageEventsValue = "custom_page_events_value"
        case customizedAdImpressionEventRate = "customized_ad_impression_event_rate"
        case day7Retention = "day7_retention"
        case day7RetentionRate = "day7_retention_rate"
        case downloadStart = "download_start"
        case downloadStartRate = "download_start_rate"
        case duetClicks = "duet_clicks"
        case engagedView = "engaged_view"
        case engagedView15S = "engaged_view_15s"
        case engagedViewThroughConversions = "engaged_view_through_conversions"
        case engagementRate = "engagement_rate"
        case engagements
        case evtaAppInstall = "evta_app_install"
        case evtaPaymentsCompleted = "evta_payments_completed"
        case evtaPurchase = "evta_purchase"
        case evtaRegistration = "evta_registration"
        case follows
        case form
        case formRate = "form_rate"
        case grossImpressions = "gross_impressions"
        case impressions
        case inAppAdClick = "in_app_ad_click"
        case inAppAdClickRate = "in_app_ad_click_rate"
        case inAppAdImpr = "in_app_ad_impr"
        case inAppAdImprRate = "in_app_ad_impr_rate"
        case initiateCheckout = "initiate_checkout"
        case initiateCheckoutRate = "initiate_checkout_rate"
        case interactiveAddOnActivityClicks = "interactive_add_on_activity_clicks"
        case interactiveAddOnDestinationClicks = "interactive_add_on_destination_clicks"
        case interactiveAddOnImpressions = "interactive_add_on_impressions"
        case interactiveAddOnOptionAClicks = "interactive_add_on_option_a_clicks"
        case interactiveAddOnOptionBClicks = "interactive_add_on_option_b_clicks"
        case ixAverageVideoPlay = "ix_average_video_play"
        case ixButtonClickCount = "ix_button_click_count"
        case ixButtonClickCountRate = "ix_button_click_count_rate"
        case ixPageDurationAvg = "ix_page_duration_avg"
        case ixPageViewCount = "ix_page_view_count"
        case ixPageViewCountRate = "ix_page_view_count_rate"
        case ixPageViewrateAvg = "ix_page_viewrate_avg"
        case ixProductClickCount = "ix_product_click_count"
        case ixProductClickCountRate = "ix_product_click_count_rate"
        case ixVideoViews = "ix_video_views"
        case ixVideoViewsP100 = "ix_video_views_p100"
        case ixVideoViewsP25 = "ix_video_views_p25"
        case ixVideoViewsP50 = "ix_video_views_p50"
        case ixVideoViewsP75 = "ix_video_views_p75"
        case joinGroup = "join_group"
        case joinGroupRate = "join_group_rate"
        case landingPageViewRate = "landing_page_view_rate"
        case launchApp = "launch_app"
        case launchAppRate = "launch_app_rate"
        case likes
        case liveEffectiveViews = "live_effective_views"
        case liveProductClicks = "live_product_clicks"
        case liveViews = "live_views"
        case loanApply = "loan_apply"
        case loanApplyRate = "loan_apply_rate"
        case loanCredit = "loan_credit"
        case loanCreditRate = "loan_credit_rate"
        case loanDisbursement = "loan_disbursement"
        case loanDisbursementRate = "loan_disbursement_rate"
        case login
        case loginRate = "login_rate"
        case messagingConversationRateInstantMessagingApp = "messaging_conversation_rate_instant_messaging_app"
        case messagingConversationRateTiktokDirectMessage = "messaging_conversation_rate_tiktok_direct_message"
        case messagingCostPerConversationInstantMessagingApp = "messaging_cost_per_conversation_instant_messaging_app"
        case messagingCostPerConversationTiktokDirectMessage = "messaging_cost_per_conversation_tiktok_direct_message"
        case messagingTotalConversationInstantMessagingApp = "messaging_total_conversation_instant_messaging_app"
        case messagingTotalConversationTiktokDirectMessage = "messaging_total_conversation_tiktok_direct_message"
        case nextDayOpen = "next_day_open"
        case nextDayOpenRate = "next_day_open_rate"
        case offlineAddPaymentInfoEventRate = "offline_add_payment_info_event_rate"
        case offlineAddPaymentInfoEvents = "offline_add_payment_info_events"
        case offlineAddPaymentInfoEventsValue = "offline_add_payment_info_events_value"
        case offlineAddToCartEventRate = "offline_add_to_cart_event_rate"
        case offlineAddToCartEvents = "offline_add_to_cart_events"
        case offlineAddToCartEventsValue = "offline_add_to_cart_events_value"
        case offlineAddToWishlistEventRate = "offline_add_to_wishlist_event_rate"
        case offlineAddToWishlistEvents = "offline_add_to_wishlist_events"
        case offlineAddToWishlistEventsValue = "offline_add_to_wishlist_events_value"
        case offlineApplicationApproval = "offline_application_approval"
        case offlineApplicationApprovalRate = "offline_application_approval_rate"
        case offlineClickButtonEventRate = "offline_click_button_event_rate"
        case offlineClickButtonEvents = "offline_click_button_events"
        case offlineClickButtonEventsValue = "offline_click_button_events_value"
        case offlineCompleteRegistrationEventRate = "offline_complete_registration_event_rate"
        case offlineCompleteRegistrationEvents = "offline_complete_registration_events"
        case offlineCompleteRegistrationEventsValue = "offline_complete_registration_events_value"
        case offlineContactEventRate = "offline_contact_event_rate"
        case offlineContactEvents = "offline_contact_events"
        case offlineContactEventsValue = "offline_contact_events_value"
        case offlineCostPerApplicationApproval = "offline_cost_per_application_approval"
        case offlineCostPerCrmEvent = "offline_cost_per_crm_event"
        case offlineCostPerCustomEvent = "offline_cost_per_custom_event"
        case offlineCostPerCustomizeProduct = "offline_cost_per_customize_product"
        case offlineCostPerFindLocation = "offline_cost_per_find_location"
        case offlineCostPerPreferredLead = "offline_cost_per_preferred_lead"
        case offlineCostPerSchedule = "offline_cost_per_schedule"
        case offlineCostPerStartTrial = "offline_cost_per_start_trial"
        case offlineCostPerSubmitApplication = "offline_cost_per_submit_application"
        case offlineCrmEventRate = "offline_crm_event_rate"
        case offlineCrmEventValue = "offline_crm_event_value"
        case offlineCustomEventRate = "offline_custom_event_rate"
        case offlineCustomizeProductRate = "offline_customize_product_rate"
        case offlineDownloadEventRate = "offline_download_event_rate"
        case offlineDownloadEvents = "offline_download_events"
        case offlineDownloadEventsValue = "offline_download_events_value"
        case offlineFindLocationRate = "offline_find_location_rate"
        case offlineFormEventRate = "offline_form_event_rate"
        case offlineFormEvents = "offline_form_events"
        case offlineFormEventsValue = "offline_form_events_value"
        case offlineInitiateCheckoutEventRate = "offline_initiate_checkout_event_rate"
        case offlineInitiateCheckoutEvents = "offline_initiate_checkout_events"
        case offlineInitiateCheckoutEventsValue = "offline_initiate_checkout_events_value"
        case offlinePlaceOrderEventRate = "offline_place_order_event_rate"
        case offlinePlaceOrderEvents = "offline_place_order_events"
        case offlinePlaceOrderEventsValue = "offline_place_order_events_value"
        case offlinePreferredLeadRate = "offline_preferred_lead_rate"
        case offlinePreferredLeads = "offline_preferred_leads"
        case offlineScheduleRate = "offline_schedule_rate"
        case offlineSearchEventRate = "offline_search_event_rate"
        case offlineSearchEvents = "offline_search_events"
        case offlineSearchEventsValue = "offline_search_events_value"
        case offlineShoppingEventRate = "offline_shopping_event_rate"
        case offlineShoppingEvents = "offline_shopping_events"
        case offlineShoppingEventsRoas = "offline_shopping_events_roas"
        case offlineShoppingEventsValue = "offline_shopping_events_value"
        case offlineStartTrialRate = "offline_start_trial_rate"
        case offlineSubmitApplicationRate = "offline_submit_application_rate"
        case offlineSubscribeEventRate = "offline_subscribe_event_rate"
        case offlineSubscribeEvents = "offline_subscribe_events"
        case offlineSubscribeEventsValue = "offline_subscribe_events_value"
        case offlineTotalApplicationApprovalValue = "offline_total_application_approval_value"
        case offlineTotalCrmEvents = "offline_total_crm_events"
        case offlineTotalCustomEventValue = "offline_total_custom_event_value"
        case offlineTotalCustomEvents = "offline_total_custom_events"
        case offlineTotalCustomizeProduct = "offline_total_customize_product"
        case offlineTotalCustomizeProductValue = "offline_total_customize_product_value"
        case offlineTotalFindLocation = "offline_total_find_location"
        case offlineTotalFindLocationValue = "offline_total_find_location_value"
        case offlineTotalSchedule = "offline_total_schedule"
        case offlineTotalScheduleValue = "offline_total_schedule_value"
        case offlineTotalStartTrial = "offline_total_start_trial"
        case offlineTotalStartTrialValue = "offline_total_start_trial_value"
        case offlineTotalSubmitApplication = "offline_total_submit_application"
        case offlineTotalSubmitApplicationValue = "offline_total_submit_application_value"
        case offlineValuePerApplicationApproval = "offline_value_per_application_approval"
        case offlineValuePerCrmEvent = "offline_value_per_crm_event"
        case offlineValuePerCustomEvent = "offline_value_per_custom_event"
        case offlineValuePerCustomizeProduct = "offline_value_per_customize_product"
        case offlineValuePerFindLocation = "offline_value_per_find_location"
        case offlineValuePerSchedule = "offline_value_per_schedule"
        case offlineValuePerStartTrial = "offline_value_per_start_trial"
        case offlineValuePerSubmitApplication = "offline_value_per_submit_application"
        case offlineViewContentEventRate = "offline_view_content_event_rate"
        case offlineViewContentEvents = "offline_view_content_events"
        case offlineViewContentEventsValue = "offline_view_content_events_value"
        case onWebAddToWishlist = "on_web_add_to_wishlist"
        case onWebAddToWishlistPerClick = "on_web_add_to_wishlist_per_click"
        case onWebOrder = "on_web_order"
        case onWebOrderRate = "on_web_order_rate"
        case onWebSubscribe = "on_web_subscribe"
        case onWebSubscribePerClick = "on_web_subscribe_per_click"
        case onlineConsult = "online_consult"
        case onlineConsultRate = "online_consult_rate"
        case onsiteActiveByConversionTime = "onsite_active_by_conversion_time"
        case onsiteAdImpressionAdRevenueCalendarDay0 = "onsite_ad_impression_ad_revenue_calendar_day0"
        case onsiteAdImpressionAdRevenueCalendarDay13 = "onsite_ad_impression_ad_revenue_calendar_day13"
        case onsiteAdImpressionAdRevenueCalendarDay6 = "onsite_ad_impression_ad_revenue_calendar_day6"
        case onsiteAdImpressionAdRevenueDay0 = "onsite_ad_impression_ad_revenue_day0"
        case onsiteAdImpressionAdRevenueDay13 = "onsite_ad_impression_ad_revenue_day13"
        case onsiteAdImpressionAdRevenueDay6 = "onsite_ad_impression_ad_revenue_day6"
        case onsiteAdImpressionAdRevenueRoasCalendarDay0 = "onsite_ad_impression_ad_revenue_roas_calendar_day0"
        case onsiteAdImpressionAdRevenueRoasCalendarDay13 = "onsite_ad_impression_ad_revenue_roas_calendar_day13"
        case onsiteAdImpressionAdRevenueRoasCalendarDay6 = "onsite_ad_impression_ad_revenue_roas_calendar_day6"
        case onsiteAdImpressionAdRevenueRoasDay0 = "onsite_ad_impression_ad_revenue_roas_day0"
        case onsiteAdImpressionAdRevenueRoasDay13 = "onsite_ad_impression_ad_revenue_roas_day13"
        case onsiteAdImpressionAdRevenueRoasDay6 = "onsite_ad_impression_ad_revenue_roas_day6"
        case onsiteAdImpressionRate = "onsite_ad_impression_rate"
        case onsiteAddBilling = "onsite_add_billing"
        case onsiteAddBillingRate = "onsite_add_billing_rate"
        case onsiteAddToCartRate = "onsite_add_to_cart_rate"
        case onsiteAddToWishlist = "onsite_add_to_wishlist"
        case onsiteAddToWishlistRate = "onsite_add_to_wishlist_rate"
        case onsiteCheckoutInitiationRate = "onsite_checkout_initiation_rate"
        case onsiteCostPerActive = "onsite_cost_per_active"
        case onsiteCostPerActiveByConversionTime = "onsite_cost_per_active_by_conversion_time"
        case onsiteCostPerAddToCart = "onsite_cost_per_add_to_cart"
        case onsiteCostPerCheckoutInitiation = "onsite_cost_per_checkout_initiation"
        case onsiteCostPerProductDetailsPageView = "onsite_cost_per_product_details_page_view"
        case onsiteCostPerPurchase = "onsite_cost_per_purchase"
        case onsiteCostPerTotalAdImpression = "onsite_cost_per_total_ad_impression"
        case onsiteCostPerTotalLaunch = "onsite_cost_per_total_launch"
        case onsiteCostPerTotalRegistration = "onsite_cost_per_total_registration"
        case onsiteCostPerUniqueAdImpression = "onsite_cost_per_unique_ad_impression"
        case onsiteCostPerUniqueLaunch = "onsite_cost_per_unique_launch"
        case onsiteCostPerUniquePurchase = "onsite_cost_per_unique_purchase"
        case onsiteCostPerUniqueRegistration = "onsite_cost_per_unique_registration"
        case onsiteDestinationVisitRate = "onsite_destination_visit_rate"
        case onsiteDestinationVisits = "onsite_destination_visits"
        case onsiteDownloadStart = "onsite_download_start"
        case onsiteDownloadStartRate = "onsite_download_start_rate"
        case onsiteForm = "onsite_form"
        case onsiteFormRate = "onsite_form_rate"
        case onsiteInitiateCheckoutCount = "onsite_initiate_checkout_count"
        case onsiteInitiateCheckoutCountRate = "onsite_initiate_checkout_count_rate"
        case onsiteLaunchRate = "onsite_launch_rate"
        case onsiteOnWebCart = "onsite_on_web_cart"
        case onsiteOnWebCartRate = "onsite_on_web_cart_rate"
        case onsiteOnWebDetail = "onsite_on_web_detail"
        case onsiteOnWebDetailRate = "onsite_on_web_detail_rate"
        case onsiteProductDetailsPageViewRate = "onsite_product_details_page_view_rate"
        case onsitePurchaseRate = "onsite_purchase_rate"
        case onsitePurchaseRoasCalendarDay0 = "onsite_purchase_roas_calendar_day0"
        case onsitePurchaseRoasCalendarDay13 = "onsite_purchase_roas_calendar_day13"
        case onsitePurchaseRoasCalendarDay6 = "onsite_purchase_roas_calendar_day6"
        case onsitePurchaseRoasDay0 = "onsite_purchase_roas_day0"
        case onsitePurchaseRoasDay13 = "onsite_purchase_roas_day13"
        case onsitePurchaseRoasDay6 = "onsite_purchase_roas_day6"
        case onsitePurchaseValueCalendarDay0 = "onsite_purchase_value_calendar_day0"
        case onsitePurchaseValueCalendarDay13 = "onsite_purchase_value_calendar_day13"
        case onsitePurchaseValueCalendarDay6 = "onsite_purchase_value_calendar_day6"
        case onsitePurchaseValueDay0 = "onsite_purchase_value_day0"
        case onsitePurchaseValueDay13 = "onsite_purchase_value_day13"
        case onsitePurchaseValueDay6 = "onsite_purchase_value_day6"
        case onsitePurchasesRoas = "onsite_purchases_roas"
        case onsiteRegistrationRate = "onsite_registration_rate"
        case onsiteShopping = "onsite_shopping"
        case onsiteShoppingRate = "onsite_shopping_rate"
        case onsiteShoppingRoas = "onsite_shopping_roas"
        case onsiteTotalActive = "onsite_total_active"
        case onsiteTotalAdImpression = "onsite_total_ad_impression"
        case onsiteTotalAdImpressionValue = "onsite_total_ad_impression_value"
        case onsiteTotalAddToCart = "onsite_total_add_to_cart"
        case onsiteTotalAddToCartValue = "onsite_total_add_to_cart_value"
        case onsiteTotalCheckoutInitiation = "onsite_total_checkout_initiation"
        case onsiteTotalCheckoutInitiationValue = "onsite_total_checkout_initiation_value"
        case onsiteTotalFilteredOutFormSubmission = "onsite_total_filtered_out_form_submission"
        case onsiteTotalLaunch = "onsite_total_launch"
        case onsiteTotalProductDetailsPageView = "onsite_total_product_details_page_view"
        case onsiteTotalProductDetailsPageViewValue = "onsite_total_product_details_page_view_value"
        case onsiteTotalPurchase = "onsite_total_purchase"
        case onsiteTotalPurchaseValue = "onsite_total_purchase_value"
        case onsiteTotalRegistration = "onsite_total_registration"
        case onsiteUniqueAdImpression = "onsite_unique_ad_impression"
        case onsiteUniqueLaunch = "onsite_unique_launch"
        case onsiteUniquePurchase = "onsite_unique_purchase"
        case onsiteUniqueRegistration = "onsite_unique_registration"
        case onsiteValuePerAdImpressionValue = "onsite_value_per_ad_impression_value"
        case onsiteValuePerAddToCart = "onsite_value_per_add_to_cart"
        case onsiteValuePerCheckoutInitiation = "onsite_value_per_checkout_initiation"
        case onsiteValuePerProductDetailsPageView = "onsite_value_per_product_details_page_view"
        case onsiteValuePerPurchase = "onsite_value_per_purchase"
        case pageContentViewEventRate = "page_content_view_event_rate"
        case pageContentViewEvents = "page_content_view_events"
        case pageEventSearch = "page_event_search"
        case pageEventSearchRate = "page_event_search_rate"
        case pageviewRate = "pageview_rate"
        case paidEngagedView = "paid_engaged_view"
        case paidEngagedView15S = "paid_engaged_view_15s"
        case paidEngagementEngagedView = "paid_engagement_engaged_view"
        case paidEngagementEngagedView15S = "paid_engagement_engaged_view_15s"
        case playableDownloadButtonClickCount = "playable_download_button_click_count"
        case playableFirstSceneViewCount = "playable_first_scene_view_count"
        case playablePageViewCount = "playable_page_view_count"
        case playableSecondSceneViewCount = "playable_second_scene_view_count"
        case playableThirdSceneViewCount = "playable_third_scene_view_count"
        case productClicks = "product_clicks"
        case productCta = "product_cta"
        case productImpressions = "product_impressions"
        case profileVisits = "profile_visits"
        case profileVisitsRate = "profile_visits_rate"
        case purchase
        case purchaseRate = "purchase_rate"
        case ratings
        case ratingsRate = "ratings_rate"
        case realTimeAppInstall = "real_time_app_install"
        case realTimeAppInstallCost = "real_time_app_install_cost"
        case realTimeConversion = "real_time_conversion"
        case realTimeConversionRateV2 = "real_time_conversion_rate_v2"
        case realTimeCostPerConversion = "real_time_cost_per_conversion"
        case registration
        case registrationRate = "registration_rate"
        case salesLead = "sales_lead"
        case salesLeadRate = "sales_lead_rate"
        case search
        case searchRate = "search_rate"
        case shares
        case shopGrossRevenueByOrderSubmission = "shop_gross_revenue_by_order_submission"
        case shopTotalItemsPurchased = "shop_total_items_purchased"
        case shopTotalPurchaseByOrderSubmission = "shop_total_purchase_by_order_submission"
        case singleImageCtr = "single_image_ctr"
        case singleImageImpressionRate = "single_image_impression_rate"
        case singleImageImpressions = "single_image_impressions"
        case skanAchieveLevel = "skan_achieve_level"
        case skanAchieveLevelRate = "skan_achieve_level_rate"
        case skanAddPaymentInfo = "skan_add_payment_info"
        case skanAddPaymentInfoRate = "skan_add_payment_info_rate"
        case skanAddToCart = "skan_add_to_cart"
        case skanAddToCartRate = "skan_add_to_cart_rate"
        case skanAddToWishlist = "skan_add_to_wishlist"
        case skanAddToWishlistRate = "skan_add_to_wishlist_rate"
        case skanAppInstall = "skan_app_install"
        case skanAppInstallWithheld = "skan_app_install_withheld"
        case skanCheckout = "skan_checkout"
        case skanCheckoutRate = "skan_checkout_rate"
        case skanCompleteTutorial = "skan_complete_tutorial"
        case skanCompleteTutorialRate = "skan_complete_tutorial_rate"
        case skanConversion = "skan_conversion"
        case skanConversionRateV2 = "skan_conversion_rate_v2"
        case skanCostPerAchieveLevel = "skan_cost_per_achieve_level"
        case skanCostPerAddPaymentInfo = "skan_cost_per_add_payment_info"
        case skanCostPerAddToCart = "skan_cost_per_add_to_cart"
        case skanCostPerAddToWishlist = "skan_cost_per_add_to_wishlist"
        case skanCostPerAppInstall = "skan_cost_per_app_install"
        case skanCostPerCheckout = "skan_cost_per_checkout"
        case skanCostPerCompleteTutorial = "skan_cost_per_complete_tutorial"
        case skanCostPerConversion = "skan_cost_per_conversion"
        case skanCostPerCreateGamerole = "skan_cost_per_create_gamerole"
        case skanCostPerCreateGroup = "skan_cost_per_create_group"
        case skanCostPerCtaAppInstall = "skan_cost_per_cta_app_install"
        case skanCostPerCtaConversion = "skan_cost_per_cta_conversion"
        case skanCostPerCtaPurchase = "skan_cost_per_cta_purchase"
        case skanCostPerCtaRegistration = "skan_cost_per_cta_registration"
        case skanCostPerInAppAdClick = "skan_cost_per_in_app_ad_click"
        case skanCostPerInAppAdImpr = "skan_cost_per_in_app_ad_impr"
        case skanCostPerJoinGroup = "skan_cost_per_join_group"
        case skanCostPerLaunchApp = "skan_cost_per_launch_app"
        case skanCostPerLoanApply = "skan_cost_per_loan_apply"
        case skanCostPerLoanCredit = "skan_cost_per_loan_credit"
        case skanCostPerLoanDisbursement = "skan_cost_per_loan_disbursement"
        case skanCostPerLogin = "skan_cost_per_login"
        case skanCostPerPurchase = "skan_cost_per_purchase"
        case skanCostPerRatings = "skan_cost_per_ratings"
        case skanCostPerRegistration = "skan_cost_per_registration"
        case skanCostPerResult = "skan_cost_per_result"
        case skanCostPerSalesLead = "skan_cost_per_sales_lead"
        case skanCostPerSearch = "skan_cost_per_search"
        case skanCostPerSpendCredits = "skan_cost_per_spend_credits"
        case skanCostPerStartTrial = "skan_cost_per_start_trial"
        case skanCostPerSubscribe = "skan_cost_per_subscribe"
        case skanCostPerTotalAchieveLevel = "skan_cost_per_total_achieve_level"
        case skanCostPerTotalAddToCart = "skan_cost_per_total_add_to_cart"
        case skanCostPerTotalAddToWishlist = "skan_cost_per_total_add_to_wishlist"
        case skanCostPerTotalCheckout = "skan_cost_per_total_checkout"
        case skanCostPerTotalCompleteTutorial = "skan_cost_per_total_complete_tutorial"
        case skanCostPerTotalCreateGamerole = "skan_cost_per_total_create_gamerole"
        case skanCostPerTotalCreateGroup = "skan_cost_per_total_create_group"
        case skanCostPerTotalInAppAdClick = "skan_cost_per_total_in_app_ad_click"
        case skanCostPerTotalInAppAdImpr = "skan_cost_per_total_in_app_ad_impr"
        case skanCostPerTotalJoinGroup = "skan_cost_per_total_join_group"
        case skanCostPerTotalLaunchApp = "skan_cost_per_total_launch_app"
        case skanCostPerTotalLoanApply = "skan_cost_per_total_loan_apply"
        case skanCostPerTotalLoanCredit = "skan_cost_per_total_loan_credit"
        case skanCostPerTotalLoanDisbursement = "skan_cost_per_total_loan_disbursement"
        case skanCostPerTotalLogin = "skan_cost_per_total_login"
        case skanCostPerTotalPurchase = "skan_cost_per_total_purchase"
        case skanCostPerTotalRatings = "skan_cost_per_total_ratings"
        case skanCostPerTotalRegistration = "skan_cost_per_total_registration"
        case skanCostPerTotalSalesLead = "skan_cost_per_total_sales_lead"
        case skanCostPerTotalSearch = "skan_cost_per_total_search"
        case skanCostPerTotalSpendCredits = "skan_cost_per_total_spend_credits"
        case skanCostPerTotalStartTrial = "skan_cost_per_total_start_trial"
        case skanCostPerTotalSubscribe = "skan_cost_per_total_subscribe"
        case skanCostPerTotalUnlockAchievement = "skan_cost_per_total_unlock_achievement"
        case skanCostPerTotalViewContent = "skan_cost_per_total_view_content"
        case skanCostPerUnlockAchievement = "skan_cost_per_unlock_achievement"
        case skanCostPerViewContent = "skan_cost_per_view_content"
        case skanCostPerVtaAppInstall = "skan_cost_per_vta_app_install"
        case skanCostPerVtaConversion = "skan_cost_per_vta_conversion"
        case skanCostPerVtaPurchase = "skan_cost_per_vta_purchase"
        case skanCostPerVtaRegistration = "skan_cost_per_vta_registration"
        case skanCostTotalAddPaymentInfo = "skan_cost_total_add_payment_info"
        case skanCreateGamerole = "skan_create_gamerole"
        case skanCreateGameroleRate = "skan_create_gamerole_rate"
        case skanCreateGroup = "skan_create_group"
        case skanCreateGroupRate = "skan_create_group_rate"
        case skanCtaAppInstall = "skan_cta_app_install"
        case skanCtaConversion = "skan_cta_conversion"
        case skanCtaPurchase = "skan_cta_purchase"
        case skanCtaRegistration = "skan_cta_registration"
        case skanInAppAdClick = "skan_in_app_ad_click"
        case skanInAppAdClickRate = "skan_in_app_ad_click_rate"
        case skanInAppAdImpr = "skan_in_app_ad_impr"
        case skanInAppAdImprRate = "skan_in_app_ad_impr_rate"
        case skanJoinGroup = "skan_join_group"
        case skanJoinGroupRate = "skan_join_group_rate"
        case skanLaunchApp = "skan_launch_app"
        case skanLaunchAppRate = "skan_launch_app_rate"
        case skanLoanApply = "skan_loan_apply"
        case skanLoanApplyRate = "skan_loan_apply_rate"
        case skanLoanCredit = "skan_loan_credit"
        case skanLoanCreditRate = "skan_loan_credit_rate"
        case skanLoanDisbursement = "skan_loan_disbursement"
        case skanLoanDisbursementRate = "skan_loan_disbursement_rate"
        case skanLogin = "skan_login"
        case skanLoginRate = "skan_login_rate"
        case skanPurchase = "skan_purchase"
        case skanPurchaseRate = "skan_purchase_rate"
        case skanRatings = "skan_ratings"
        case skanRatingsRate = "skan_ratings_rate"
        case skanRegistration = "skan_registration"
        case skanRegistrationRate = "skan_registration_rate"
        case skanResult = "skan_result"
        case skanResultRate = "skan_result_rate"
        case skanSalesLead = "skan_sales_lead"
        case skanSalesLeadRate = "skan_sales_lead_rate"
        case skanSearch = "skan_search"
        case skanSearchRate = "skan_search_rate"
        case skanSpendCredits = "skan_spend_credits"
        case skanSpendCreditsRate = "skan_spend_credits_rate"
        case skanStartTrial = "skan_start_trial"
        case skanStartTrialRate = "skan_start_trial_rate"
        case skanSubscribe = "skan_subscribe"
        case skanSubscribeRate = "skan_subscribe_rate"
        case skanTotalAchieveLevel = "skan_total_achieve_level"
        case skanTotalAchieveLevelValue = "skan_total_achieve_level_value"
        case skanTotalAddPaymentInfo = "skan_total_add_payment_info"
        case skanTotalAddToCart = "skan_total_add_to_cart"
        case skanTotalAddToCartValue = "skan_total_add_to_cart_value"
        case skanTotalAddToWishlist = "skan_total_add_to_wishlist"
        case skanTotalAddToWishlistValue = "skan_total_add_to_wishlist_value"
        case skanTotalCheckout = "skan_total_checkout"
        case skanTotalCheckoutValue = "skan_total_checkout_value"
        case skanTotalCompleteTutorial = "skan_total_complete_tutorial"
        case skanTotalCompleteTutorialValue = "skan_total_complete_tutorial_value"
        case skanTotalCreateGamerole = "skan_total_create_gamerole"
        case skanTotalCreateGameroleValue = "skan_total_create_gamerole_value"
        case skanTotalCreateGroup = "skan_total_create_group"
        case skanTotalCreateGroupValue = "skan_total_create_group_value"
        case skanTotalInAppAdClick = "skan_total_in_app_ad_click"
        case skanTotalInAppAdClickValue = "skan_total_in_app_ad_click_value"
        case skanTotalInAppAdImpr = "skan_total_in_app_ad_impr"
        case skanTotalInAppAdImprValue = "skan_total_in_app_ad_impr_value"
        case skanTotalJoinGroup = "skan_total_join_group"
        case skanTotalJoinGroupValue = "skan_total_join_group_value"
        case skanTotalLaunchApp = "skan_total_launch_app"
        case skanTotalLoanApply = "skan_total_loan_apply"
        case skanTotalLoanCredit = "skan_total_loan_credit"
        case skanTotalLoanDisbursement = "skan_total_loan_disbursement"
        case skanTotalLogin = "skan_total_login"
        case skanTotalPurchase = "skan_total_purchase"
        case skanTotalPurchaseValue = "skan_total_purchase_value"
        case skanTotalRatings = "skan_total_ratings"
        case skanTotalRatingsValue = "skan_total_ratings_value"
        case skanTotalRegistration = "skan_total_registration"
        case skanTotalRepetitiveActivePayRoas = "skan_total_repetitive_active_pay_roas"
        case skanTotalSalesLead = "skan_total_sales_lead"
        case skanTotalSalesLeadValue = "skan_total_sales_lead_value"
        case skanTotalSearch = "skan_total_search"
        case skanTotalSpendCredits = "skan_total_spend_credits"
        case skanTotalSpendCreditsValue = "skan_total_spend_credits_value"
        case skanTotalStartTrial = "skan_total_start_trial"
        case skanTotalSubscribe = "skan_total_subscribe"
        case skanTotalSubscribeValue = "skan_total_subscribe_value"
        case skanTotalUnlockAchievement = "skan_total_unlock_achievement"
        case skanTotalUnlockAchievementValue = "skan_total_unlock_achievement_value"
        case skanTotalViewContent = "skan_total_view_content"
        case skanTotalViewContentValue = "skan_total_view_content_value"
        case skanUnlockAchievement = "skan_unlock_achievement"
        case skanUnlockAchievementRate = "skan_unlock_achievement_rate"
        case skanViewContent = "skan_view_content"
        case skanViewContentRate = "skan_view_content_rate"
        case skanVtaAppInstall = "skan_vta_app_install"
        case skanVtaConversion = "skan_vta_conversion"
        case skanVtaPurchase = "skan_vta_purchase"
        case skanVtaRegistration = "skan_vta_registration"
        case soundUsageClicks = "sound_usage_clicks"
        case spend
        case spendCredits = "spend_credits"
        case spendCreditsRate = "spend_credits_rate"
        case startTrial = "start_trial"
        case startTrialRate = "start_trial_rate"
        case stitchClicks = "stitch_clicks"
        case subscribe
        case subscribeRate = "subscribe_rate"
        case totalAchieveLevel = "total_achieve_level"
        case totalAchieveLevelValue = "total_achieve_level_value"
        case totalActivePayRoas = "total_active_pay_roas"
        case totalAdImpressionEventsValue = "total_ad_impression_events_value"
        case totalAdImpressionRoas = "total_ad_impression_roas"
        case totalAddBillingValue = "total_add_billing_value"
        case totalAddPaymentInfo = "total_add_payment_info"
        case totalAddToWishlist = "total_add_to_wishlist"
        case totalAddToWishlistValue = "total_add_to_wishlist_value"
        case totalAppEventAddToCart = "total_app_event_add_to_cart"
        case totalAppEventAddToCartValue = "total_app_event_add_to_cart_value"
        case totalButtonClickValue = "total_button_click_value"
        case totalCheckout = "total_checkout"
        case totalCheckoutValue = "total_checkout_value"
        case totalCompletePaymentRate = "total_complete_payment_rate"
        case totalCompleteTutorial = "total_complete_tutorial"
        case totalCompleteTutorialValue = "total_complete_tutorial_value"
        case totalCreateGamerole = "total_create_gamerole"
        case totalCreateGameroleValue = "total_create_gamerole_value"
        case totalCreateGroup = "total_create_group"
        case totalCreateGroupValue = "total_create_group_value"
        case totalDay7Retention = "total_day7_retention"
        case totalDay7RetentionValue = "total_day7_retention_value"
        case totalDownloadStartValue = "total_download_start_value"
        case totalFormValue = "total_form_value"
        case totalInAppAdClick = "total_in_app_ad_click"
        case totalInAppAdClickValue = "total_in_app_ad_click_value"
        case totalInAppAdImpr = "total_in_app_ad_impr"
        case totalInAppAdImprValue = "total_in_app_ad_impr_value"
        case totalInitiateCheckoutValue = "total_initiate_checkout_value"
        case totalJoinGroup = "total_join_group"
        case totalJoinGroupValue = "total_join_group_value"
        case totalLandingPageView = "total_landing_page_view"
        case totalLaunchApp = "total_launch_app"
        case totalLoanApply = "total_loan_apply"
        case totalLoanCredit = "total_loan_credit"
        case totalLoanDisbursement = "total_loan_disbursement"
        case totalLogin = "total_login"
        case totalNextDayOpen = "total_next_day_open"
        case totalOnWebAddToWishlistValue = "total_on_web_add_to_wishlist_value"
        case totalOnWebOrderValue = "total_on_web_order_value"
        case totalOnWebSubscribeValue = "total_on_web_subscribe_value"
        case totalOnlineConsultValue = "total_online_consult_value"
        case totalOnsiteAddBillingValue = "total_onsite_add_billing_value"
        case totalOnsiteAddToWishlistValue = "total_onsite_add_to_wishlist_value"
        case totalOnsiteFormValue = "total_onsite_form_value"
        case totalOnsiteInitiateCheckoutCountValue = "total_onsite_initiate_checkout_count_value"
        case totalOnsiteOnWebCartValue = "total_onsite_on_web_cart_value"
        case totalOnsiteOnWebDetailValue = "total_onsite_on_web_detail_value"
        case totalOnsiteShoppingValue = "total_onsite_shopping_value"
        case totalPageEventSearchValue = "total_page_event_search_value"
        case totalPageViewContentEventsValue = "total_page_view_content_events_value"
        case totalPageview = "total_pageview"
        case totalPurchase = "total_purchase"
        case totalPurchaseRoasDay0 = "total_purchase_roas_day0"
        case totalPurchaseRoasDay2 = "total_purchase_roas_day2"
        case totalPurchaseRoasDay6 = "total_purchase_roas_day6"
        case totalPurchaseValue = "total_purchase_value"
        case totalPurchaseValueDay0 = "total_purchase_value_day0"
        case totalPurchaseValueDay2 = "total_purchase_value_day2"
        case totalPurchaseValueDay6 = "total_purchase_value_day6"
        case totalRatings = "total_ratings"
        case totalRatingsValue = "total_ratings_value"
        case totalRegistration = "total_registration"
        case totalSalesLead = "total_sales_lead"
        case totalSalesLeadValue = "total_sales_lead_value"
        case totalSearch = "total_search"
        case totalSpendCredits = "total_spend_credits"
        case totalSpendCreditsValue = "total_spend_credits_value"
        case totalStartTrial = "total_start_trial"
        case totalSubscribe = "total_subscribe"
        case totalSubscribeValue = "total_subscribe_value"
        case totalUnlockAchievement = "total_unlock_achievement"
        case totalUnlockAchievementValue = "total_unlock_achievement_value"
        case totalUserRegistrationValue = "total_user_registration_value"
        case totalValuePerPageview = "total_value_per_pageview"
        case totalViewContent = "total_view_content"
        case totalViewContentValue = "total_view_content_value"
        case totalWebEventAddToCartValue = "total_web_event_add_to_cart_value"
        case ttPlaylistVisit = "tt_playlist_visit"
        case ttPlaylistVisitRate = "tt_playlist_visit_rate"
        case uniqueAdImpressionEvents = "unique_ad_impression_events"
        case uniqueCustomAppEvents = "unique_custom_app_events"
        case unlockAchievement = "unlock_achievement"
        case unlockAchievementRate = "unlock_achievement_rate"
        case userRegistration = "user_registration"
        case userRegistrationRate = "user_registration_rate"
        case valuePerAdImpressionEvent = "value_per_ad_impression_event"
        case valuePerAddBilling = "value_per_add_billing"
        case valuePerButtonClick = "value_per_button_click"
        case valuePerCheckout = "value_per_checkout"
        case valuePerCompletePayment = "value_per_complete_payment"
        case valuePerCustomAppEvent = "value_per_custom_app_event"
        case valuePerCustomPageEvent = "value_per_custom_page_event"
        case valuePerDownloadStart = "value_per_download_start"
        case valuePerForm = "value_per_form"
        case valuePerInitiateCheckout = "value_per_initiate_checkout"
        case valuePerOfflineAddPaymentInfoEvent = "value_per_offline_add_payment_info_event"
        case valuePerOfflineAddToCartEvent = "value_per_offline_add_to_cart_event"
        case valuePerOfflineAddToWishlistEvent = "value_per_offline_add_to_wishlist_event"
        case valuePerOfflineClickButtonEvent = "value_per_offline_click_button_event"
        case valuePerOfflineCompleteRegistrationEvent = "value_per_offline_complete_registration_event"
        case valuePerOfflineContactEvent = "value_per_offline_contact_event"
        case valuePerOfflineDownloadEvent = "value_per_offline_download_event"
        case valuePerOfflineFormEvent = "value_per_offline_form_event"
        case valuePerOfflineInitiateCheckoutEvent = "value_per_offline_initiate_checkout_event"
        case valuePerOfflinePlaceOrderEvent = "value_per_offline_place_order_event"
        case valuePerOfflineSearchEvent = "value_per_offline_search_event"
        case valuePerOfflineShoppingEvent = "value_per_offline_shopping_event"
        case valuePerOfflineSubscribeEvent = "value_per_offline_subscribe_event"
        case valuePerOfflineViewContentEvent = "value_per_offline_view_content_event"
        case valuePerOnWebAddToWishlist = "value_per_on_web_add_to_wishlist"
        case valuePerOnWebOrder = "value_per_on_web_order"
        case valuePerOnWebSubscribe = "value_per_on_web_subscribe"
        case valuePerOnlineConsult = "value_per_online_consult"
        case valuePerOnsiteAddBilling = "value_per_onsite_add_billing"
        case valuePerOnsiteAddToWishlist = "value_per_onsite_add_to_wishlist"
        case valuePerOnsiteForm = "value_per_onsite_form"
        case valuePerOnsiteInitiateCheckoutCount = "value_per_onsite_initiate_checkout_count"
        case valuePerOnsiteOnWebCart = "value_per_onsite_on_web_cart"
        case valuePerOnsiteOnWebDetail = "value_per_onsite_on_web_detail"
        case valuePerOnsiteShopping = "value_per_onsite_shopping"
        case valuePerPageContentViewEvent = "value_per_page_content_view_event"
        case valuePerPageEventSearch = "value_per_page_event_search"
        case valuePerTotalAchieveLevel = "value_per_total_achieve_level"
        case valuePerTotalAddToWishlist = "value_per_total_add_to_wishlist"
        case valuePerTotalAppEventAddToCart = "value_per_total_app_event_add_to_cart"
        case valuePerTotalCompleteTutorial = "value_per_total_complete_tutorial"
        case valuePerTotalCreateGamerole = "value_per_total_create_gamerole"
        case valuePerTotalCreateGroup = "value_per_total_create_group"
        case valuePerTotalDay7Retention = "value_per_total_day7_retention"
        case valuePerTotalInAppAdClick = "value_per_total_in_app_ad_click"
        case valuePerTotalInAppAdImpr = "value_per_total_in_app_ad_impr"
        case valuePerTotalJoinGroup = "value_per_total_join_group"
        case valuePerTotalPurchase = "value_per_total_purchase"
        case valuePerTotalRatings = "value_per_total_ratings"
        case valuePerTotalSalesLead = "value_per_total_sales_lead"
        case valuePerTotalSpendCredits = "value_per_total_spend_credits"
        case valuePerTotalSubscribe = "value_per_total_subscribe"
        case valuePerTotalUnlockAchievement = "value_per_total_unlock_achievement"
        case valuePerTotalViewContent = "value_per_total_view_content"
        case valuePerUserRegistration = "value_per_user_registration"
        case valuePerWebEventAddToCart = "value_per_web_event_add_to_cart"
        case videoPlayActions = "video_play_actions"
        case videoViewsP100 = "video_views_p100"
        case videoViewsP25 = "video_views_p25"
        case videoViewsP50 = "video_views_p50"
        case videoViewsP75 = "video_views_p75"
        case videoWatched2S = "video_watched_2s"
        case videoWatched6S = "video_watched_6s"
        case viewContent = "view_content"
        case viewContentRate = "view_content_rate"
        case vtaAppInstall = "vta_app_install"
        case vtaCompletePayment = "vta_complete_payment"
        case vtaCompletePaymentRoas = "vta_complete_payment_roas"
        case vtaCompletePaymentValue = "vta_complete_payment_value"
        case vtaConversion = "vta_conversion"
        case vtaPurchase = "vta_purchase"
        case vtaRegistration = "vta_registration"
        case webEventAddToCart = "web_event_add_to_cart"
        case webEventAddToCartRate = "web_event_add_to_cart_rate"
        case websiteApplicationApproval = "website_application_approval"
        case websiteApplicationApprovalRate = "website_application_approval_rate"
        case websiteCostPerApplicationApproval = "website_cost_per_application_approval"
        case websiteCostPerCtaPurchase = "website_cost_per_cta_purchase"
        case websiteCostPerCustomizeProduct = "website_cost_per_customize_product"
        case websiteCostPerEngagedSession = "website_cost_per_engaged_session"
        case websiteCostPerFindLocation = "website_cost_per_find_location"
        case websiteCostPerSchedule = "website_cost_per_schedule"
        case websiteCostPerStartTrial = "website_cost_per_start_trial"
        case websiteCostPerSubmitApplication = "website_cost_per_submit_application"
        case websiteCtaPurchase = "website_cta_purchase"
        case websiteCtaPurchaseRoas = "website_cta_purchase_roas"
        case websiteCtaPurchaseValue = "website_cta_purchase_value"
        case websiteCustomizeProductRate = "website_customize_product_rate"
        case websiteEngagedSessionRate = "website_engaged_session_rate"
        case websiteFindLocationRate = "website_find_location_rate"
        case websiteScheduleRate = "website_schedule_rate"
        case websiteStartTrialRate = "website_start_trial_rate"
        case websiteSubmitApplicationRate = "website_submit_application_rate"
        case websiteTotalApplicationApprovalValue = "website_total_application_approval_value"
        case websiteTotalCustomizeProduct = "website_total_customize_product"
        case websiteTotalCustomizeProductValue = "website_total_customize_product_value"
        case websiteTotalEngagedSession = "website_total_engaged_session"
        case websiteTotalFindLocation = "website_total_find_location"
        case websiteTotalFindLocationValue = "website_total_find_location_value"
        case websiteTotalSchedule = "website_total_schedule"
        case websiteTotalScheduleValue = "website_total_schedule_value"
        case websiteTotalStartTrial = "website_total_start_trial"
        case websiteTotalStartTrialValue = "website_total_start_trial_value"
        case websiteTotalSubmitApplication = "website_total_submit_application"
        case websiteTotalSubmitApplicationValue = "website_total_submit_application_value"
        case websiteValuePerApplicationApproval = "website_value_per_application_approval"
        case websiteValuePerCustomizeProduct = "website_value_per_customize_product"
        case websiteValuePerFindLocation = "website_value_per_find_location"
        case websiteValuePerSchedule = "website_value_per_schedule"
        case websiteValuePerStartTrial = "website_value_per_start_trial"
        case websiteValuePerSubmitApplication = "website_value_per_submit_application"
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery {
    public enum SortType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Breakdown {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Dimensions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ad_text_entity_id": .adTextEntityId
            case "adgroup_id": .adgroupId
            case "advertiser_id": .advertiserId
            case "call_to_action_entity_id": .callToActionEntityId
            case "campaign_id": .campaignId
            case "interactive_add_on_entity_id": .interactiveAddOnEntityId
            case "main_material_id": .mainMaterialId
            case "smart_plus_ad_id": .smartPlusAdId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adTextEntityId: "ad_text_entity_id"
        case .adgroupId: "adgroup_id"
        case .advertiserId: "advertiser_id"
        case .callToActionEntityId: "call_to_action_entity_id"
        case .campaignId: "campaign_id"
        case .interactiveAddOnEntityId: "interactive_add_on_entity_id"
        case .mainMaterialId: "main_material_id"
        case .smartPlusAdId: "smart_plus_ad_id"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Metrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "achieve_level": .achieveLevel
            case "achieve_level_rate": .achieveLevelRate
            case "ad_impression_ad_revenue_day0": .adImpressionAdRevenueDay0
            case "ad_impression_ad_revenue_day2": .adImpressionAdRevenueDay2
            case "ad_impression_ad_revenue_roas_day0": .adImpressionAdRevenueRoasDay0
            case "ad_impression_ad_revenue_roas_day2": .adImpressionAdRevenueRoasDay2
            case "ad_impression_ad_revenue_roas_day6": .adImpressionAdRevenueRoasDay6
            case "ad_material_id": .adMaterialId
            case "add_billing": .addBilling
            case "add_billing_rate": .addBillingRate
            case "add_payment_info": .addPaymentInfo
            case "add_payment_info_rate": .addPaymentInfoRate
            case "add_to_wishlist": .addToWishlist
            case "add_to_wishlist_rate": .addToWishlistRate
            case "ads_impression_events": .adsImpressionEvents
            case "anchor_click_rate": .anchorClickRate
            case "anchor_clicks": .anchorClicks
            case "app_event_add_to_cart": .appEventAddToCart
            case "app_event_add_to_cart_rate": .appEventAddToCartRate
            case "app_install": .appInstall
            case "average_video_play": .averageVideoPlay
            case "avg_value_per_pageview": .avgValuePerPageview
            case "button_click": .buttonClick
            case "button_click_rate": .buttonClickRate
            case "checkout": .checkout
            case "checkout_rate": .checkoutRate
            case "clicks": .clicks
            case "clicks_on_hashtag_challenge": .clicksOnHashtagChallenge
            case "clicks_on_music_disc": .clicksOnMusicDisc
            case "comments": .comments
            case "complete_payment": .completePayment
            case "complete_payment_rate": .completePaymentRate
            case "complete_payment_roas": .completePaymentRoas
            case "complete_tutorial": .completeTutorial
            case "complete_tutorial_rate": .completeTutorialRate
            case "conversion": .conversion
            case "conversion_rate_v2": .conversionRateV2
            case "cost_per_achieve_level": .costPerAchieveLevel
            case "cost_per_add_billing": .costPerAddBilling
            case "cost_per_add_payment_info": .costPerAddPaymentInfo
            case "cost_per_add_to_wishlist": .costPerAddToWishlist
            case "cost_per_app_event_add_to_cart": .costPerAppEventAddToCart
            case "cost_per_app_install": .costPerAppInstall
            case "cost_per_button_click": .costPerButtonClick
            case "cost_per_checkout": .costPerCheckout
            case "cost_per_complete_payment": .costPerCompletePayment
            case "cost_per_complete_tutorial": .costPerCompleteTutorial
            case "cost_per_conversion": .costPerConversion
            case "cost_per_create_gamerole": .costPerCreateGamerole
            case "cost_per_create_group": .costPerCreateGroup
            case "cost_per_cta_app_install": .costPerCtaAppInstall
            case "cost_per_cta_conversion": .costPerCtaConversion
            case "cost_per_cta_purchase": .costPerCtaPurchase
            case "cost_per_cta_registration": .costPerCtaRegistration
            case "cost_per_custom_app_event": .costPerCustomAppEvent
            case "cost_per_custom_page_event": .costPerCustomPageEvent
            case "cost_per_day7_retention": .costPerDay7Retention
            case "cost_per_download_start": .costPerDownloadStart
            case "cost_per_engaged_view_through_conversion": .costPerEngagedViewThroughConversion
            case "cost_per_evta_app_install": .costPerEvtaAppInstall
            case "cost_per_evta_payments_completed": .costPerEvtaPaymentsCompleted
            case "cost_per_evta_purchase": .costPerEvtaPurchase
            case "cost_per_evta_registration": .costPerEvtaRegistration
            case "cost_per_form": .costPerForm
            case "cost_per_in_app_ad_click": .costPerInAppAdClick
            case "cost_per_in_app_ad_impr": .costPerInAppAdImpr
            case "cost_per_initiate_checkout": .costPerInitiateCheckout
            case "cost_per_ix_button_click_count": .costPerIxButtonClickCount
            case "cost_per_ix_page_view_count": .costPerIxPageViewCount
            case "cost_per_ix_product_click_count": .costPerIxProductClickCount
            case "cost_per_join_group": .costPerJoinGroup
            case "cost_per_landing_page_view": .costPerLandingPageView
            case "cost_per_launch_app": .costPerLaunchApp
            case "cost_per_loan_apply": .costPerLoanApply
            case "cost_per_loan_credit": .costPerLoanCredit
            case "cost_per_loan_disbursement": .costPerLoanDisbursement
            case "cost_per_login": .costPerLogin
            case "cost_per_next_day_open": .costPerNextDayOpen
            case "cost_per_offline_add_payment_info_event": .costPerOfflineAddPaymentInfoEvent
            case "cost_per_offline_add_to_cart_event": .costPerOfflineAddToCartEvent
            case "cost_per_offline_add_to_wishlist_event": .costPerOfflineAddToWishlistEvent
            case "cost_per_offline_click_button_event": .costPerOfflineClickButtonEvent
            case "cost_per_offline_complete_registration_event": .costPerOfflineCompleteRegistrationEvent
            case "cost_per_offline_contact_event": .costPerOfflineContactEvent
            case "cost_per_offline_download_event": .costPerOfflineDownloadEvent
            case "cost_per_offline_form_event": .costPerOfflineFormEvent
            case "cost_per_offline_initiate_checkout_event": .costPerOfflineInitiateCheckoutEvent
            case "cost_per_offline_place_order_event": .costPerOfflinePlaceOrderEvent
            case "cost_per_offline_search_event": .costPerOfflineSearchEvent
            case "cost_per_offline_shopping_event": .costPerOfflineShoppingEvent
            case "cost_per_offline_subscribe_event": .costPerOfflineSubscribeEvent
            case "cost_per_offline_view_content_event": .costPerOfflineViewContentEvent
            case "cost_per_on_web_add_to_wishlist": .costPerOnWebAddToWishlist
            case "cost_per_on_web_order": .costPerOnWebOrder
            case "cost_per_on_web_subscribe": .costPerOnWebSubscribe
            case "cost_per_online_consult": .costPerOnlineConsult
            case "cost_per_onsite_add_billing": .costPerOnsiteAddBilling
            case "cost_per_onsite_add_to_wishlist": .costPerOnsiteAddToWishlist
            case "cost_per_onsite_destination_visit": .costPerOnsiteDestinationVisit
            case "cost_per_onsite_download_start": .costPerOnsiteDownloadStart
            case "cost_per_onsite_form": .costPerOnsiteForm
            case "cost_per_onsite_initiate_checkout_count": .costPerOnsiteInitiateCheckoutCount
            case "cost_per_onsite_on_web_cart": .costPerOnsiteOnWebCart
            case "cost_per_onsite_on_web_detail": .costPerOnsiteOnWebDetail
            case "cost_per_onsite_shopping": .costPerOnsiteShopping
            case "cost_per_page_content_view_event": .costPerPageContentViewEvent
            case "cost_per_page_event_search": .costPerPageEventSearch
            case "cost_per_pageview": .costPerPageview
            case "cost_per_purchase": .costPerPurchase
            case "cost_per_ratings": .costPerRatings
            case "cost_per_registration": .costPerRegistration
            case "cost_per_sales_lead": .costPerSalesLead
            case "cost_per_search": .costPerSearch
            case "cost_per_spend_credits": .costPerSpendCredits
            case "cost_per_start_trial": .costPerStartTrial
            case "cost_per_subscribe": .costPerSubscribe
            case "cost_per_total_achieve_level": .costPerTotalAchieveLevel
            case "cost_per_total_add_to_wishlist": .costPerTotalAddToWishlist
            case "cost_per_total_app_event_add_to_cart": .costPerTotalAppEventAddToCart
            case "cost_per_total_checkout": .costPerTotalCheckout
            case "cost_per_total_complete_tutorial": .costPerTotalCompleteTutorial
            case "cost_per_total_create_gamerole": .costPerTotalCreateGamerole
            case "cost_per_total_create_group": .costPerTotalCreateGroup
            case "cost_per_total_day7_retention": .costPerTotalDay7Retention
            case "cost_per_total_in_app_ad_click": .costPerTotalInAppAdClick
            case "cost_per_total_in_app_ad_impr": .costPerTotalInAppAdImpr
            case "cost_per_total_join_group": .costPerTotalJoinGroup
            case "cost_per_total_launch_app": .costPerTotalLaunchApp
            case "cost_per_total_loan_apply": .costPerTotalLoanApply
            case "cost_per_total_loan_credit": .costPerTotalLoanCredit
            case "cost_per_total_loan_disbursement": .costPerTotalLoanDisbursement
            case "cost_per_total_login": .costPerTotalLogin
            case "cost_per_total_next_day_open": .costPerTotalNextDayOpen
            case "cost_per_total_purchase": .costPerTotalPurchase
            case "cost_per_total_ratings": .costPerTotalRatings
            case "cost_per_total_registration": .costPerTotalRegistration
            case "cost_per_total_sales_lead": .costPerTotalSalesLead
            case "cost_per_total_search": .costPerTotalSearch
            case "cost_per_total_spend_credits": .costPerTotalSpendCredits
            case "cost_per_total_start_trial": .costPerTotalStartTrial
            case "cost_per_total_subscribe": .costPerTotalSubscribe
            case "cost_per_total_unlock_achievement": .costPerTotalUnlockAchievement
            case "cost_per_total_view_content": .costPerTotalViewContent
            case "cost_per_unique_ad_impression_event": .costPerUniqueAdImpressionEvent
            case "cost_per_unique_custom_app_event": .costPerUniqueCustomAppEvent
            case "cost_per_unlock_achievement": .costPerUnlockAchievement
            case "cost_per_user_registration": .costPerUserRegistration
            case "cost_per_view_content": .costPerViewContent
            case "cost_per_vta_app_install": .costPerVtaAppInstall
            case "cost_per_vta_conversion": .costPerVtaConversion
            case "cost_per_vta_payments_completed": .costPerVtaPaymentsCompleted
            case "cost_per_vta_purchase": .costPerVtaPurchase
            case "cost_per_vta_registration": .costPerVtaRegistration
            case "cost_per_web_event_add_to_cart": .costPerWebEventAddToCart
            case "cost_pre_ad_impression_event": .costPreAdImpressionEvent
            case "cost_total_add_payment_info": .costTotalAddPaymentInfo
            case "countdown_sticker_recall_clicks": .countdownStickerRecallClicks
            case "cpc": .cpc
            case "cpm": .cpm
            case "create_gamerole": .createGamerole
            case "create_gamerole_rate": .createGameroleRate
            case "create_group": .createGroup
            case "create_group_rate": .createGroupRate
            case "cta_app_install": .ctaAppInstall
            case "cta_conversion": .ctaConversion
            case "cta_purchase": .ctaPurchase
            case "cta_registration": .ctaRegistration
            case "ctr": .ctr
            case "custom_app_event_rate": .customAppEventRate
            case "custom_app_events": .customAppEvents
            case "custom_app_events_value": .customAppEventsValue
            case "custom_page_event_rate": .customPageEventRate
            case "custom_page_events": .customPageEvents
            case "custom_page_events_value": .customPageEventsValue
            case "customized_ad_impression_event_rate": .customizedAdImpressionEventRate
            case "day7_retention": .day7Retention
            case "day7_retention_rate": .day7RetentionRate
            case "download_start": .downloadStart
            case "download_start_rate": .downloadStartRate
            case "duet_clicks": .duetClicks
            case "engaged_view": .engagedView
            case "engaged_view_15s": .engagedView15S
            case "engaged_view_through_conversions": .engagedViewThroughConversions
            case "engagement_rate": .engagementRate
            case "engagements": .engagements
            case "evta_app_install": .evtaAppInstall
            case "evta_payments_completed": .evtaPaymentsCompleted
            case "evta_purchase": .evtaPurchase
            case "evta_registration": .evtaRegistration
            case "follows": .follows
            case "form": .form
            case "form_rate": .formRate
            case "gross_impressions": .grossImpressions
            case "impressions": .impressions
            case "in_app_ad_click": .inAppAdClick
            case "in_app_ad_click_rate": .inAppAdClickRate
            case "in_app_ad_impr": .inAppAdImpr
            case "in_app_ad_impr_rate": .inAppAdImprRate
            case "initiate_checkout": .initiateCheckout
            case "initiate_checkout_rate": .initiateCheckoutRate
            case "interactive_add_on_activity_clicks": .interactiveAddOnActivityClicks
            case "interactive_add_on_destination_clicks": .interactiveAddOnDestinationClicks
            case "interactive_add_on_impressions": .interactiveAddOnImpressions
            case "interactive_add_on_option_a_clicks": .interactiveAddOnOptionAClicks
            case "interactive_add_on_option_b_clicks": .interactiveAddOnOptionBClicks
            case "ix_average_video_play": .ixAverageVideoPlay
            case "ix_button_click_count": .ixButtonClickCount
            case "ix_button_click_count_rate": .ixButtonClickCountRate
            case "ix_page_duration_avg": .ixPageDurationAvg
            case "ix_page_view_count": .ixPageViewCount
            case "ix_page_view_count_rate": .ixPageViewCountRate
            case "ix_page_viewrate_avg": .ixPageViewrateAvg
            case "ix_product_click_count": .ixProductClickCount
            case "ix_product_click_count_rate": .ixProductClickCountRate
            case "ix_video_views": .ixVideoViews
            case "ix_video_views_p100": .ixVideoViewsP100
            case "ix_video_views_p25": .ixVideoViewsP25
            case "ix_video_views_p50": .ixVideoViewsP50
            case "ix_video_views_p75": .ixVideoViewsP75
            case "join_group": .joinGroup
            case "join_group_rate": .joinGroupRate
            case "landing_page_view_rate": .landingPageViewRate
            case "launch_app": .launchApp
            case "launch_app_rate": .launchAppRate
            case "likes": .likes
            case "live_effective_views": .liveEffectiveViews
            case "live_product_clicks": .liveProductClicks
            case "live_views": .liveViews
            case "loan_apply": .loanApply
            case "loan_apply_rate": .loanApplyRate
            case "loan_credit": .loanCredit
            case "loan_credit_rate": .loanCreditRate
            case "loan_disbursement": .loanDisbursement
            case "loan_disbursement_rate": .loanDisbursementRate
            case "login": .login
            case "login_rate": .loginRate
            case "material_primary_status": .materialPrimaryStatus
            case "material_second_status_list": .materialSecondStatusList
            case "messaging_conversation_rate_instant_messaging_app": .messagingConversationRateInstantMessagingApp
            case "messaging_conversation_rate_tiktok_direct_message": .messagingConversationRateTiktokDirectMessage
            case "messaging_cost_per_conversation_instant_messaging_app": .messagingCostPerConversationInstantMessagingApp
            case "messaging_cost_per_conversation_tiktok_direct_message": .messagingCostPerConversationTiktokDirectMessage
            case "messaging_total_conversation_instant_messaging_app": .messagingTotalConversationInstantMessagingApp
            case "messaging_total_conversation_tiktok_direct_message": .messagingTotalConversationTiktokDirectMessage
            case "next_day_open": .nextDayOpen
            case "next_day_open_rate": .nextDayOpenRate
            case "offline_add_payment_info_event_rate": .offlineAddPaymentInfoEventRate
            case "offline_add_payment_info_events": .offlineAddPaymentInfoEvents
            case "offline_add_payment_info_events_value": .offlineAddPaymentInfoEventsValue
            case "offline_add_to_cart_event_rate": .offlineAddToCartEventRate
            case "offline_add_to_cart_events": .offlineAddToCartEvents
            case "offline_add_to_cart_events_value": .offlineAddToCartEventsValue
            case "offline_add_to_wishlist_event_rate": .offlineAddToWishlistEventRate
            case "offline_add_to_wishlist_events": .offlineAddToWishlistEvents
            case "offline_add_to_wishlist_events_value": .offlineAddToWishlistEventsValue
            case "offline_application_approval": .offlineApplicationApproval
            case "offline_application_approval_rate": .offlineApplicationApprovalRate
            case "offline_click_button_event_rate": .offlineClickButtonEventRate
            case "offline_click_button_events": .offlineClickButtonEvents
            case "offline_click_button_events_value": .offlineClickButtonEventsValue
            case "offline_complete_registration_event_rate": .offlineCompleteRegistrationEventRate
            case "offline_complete_registration_events": .offlineCompleteRegistrationEvents
            case "offline_complete_registration_events_value": .offlineCompleteRegistrationEventsValue
            case "offline_contact_event_rate": .offlineContactEventRate
            case "offline_contact_events": .offlineContactEvents
            case "offline_contact_events_value": .offlineContactEventsValue
            case "offline_cost_per_application_approval": .offlineCostPerApplicationApproval
            case "offline_cost_per_crm_event": .offlineCostPerCrmEvent
            case "offline_cost_per_custom_event": .offlineCostPerCustomEvent
            case "offline_cost_per_customize_product": .offlineCostPerCustomizeProduct
            case "offline_cost_per_find_location": .offlineCostPerFindLocation
            case "offline_cost_per_preferred_lead": .offlineCostPerPreferredLead
            case "offline_cost_per_schedule": .offlineCostPerSchedule
            case "offline_cost_per_start_trial": .offlineCostPerStartTrial
            case "offline_cost_per_submit_application": .offlineCostPerSubmitApplication
            case "offline_crm_event_rate": .offlineCrmEventRate
            case "offline_crm_event_value": .offlineCrmEventValue
            case "offline_custom_event_rate": .offlineCustomEventRate
            case "offline_customize_product_rate": .offlineCustomizeProductRate
            case "offline_download_event_rate": .offlineDownloadEventRate
            case "offline_download_events": .offlineDownloadEvents
            case "offline_download_events_value": .offlineDownloadEventsValue
            case "offline_find_location_rate": .offlineFindLocationRate
            case "offline_form_event_rate": .offlineFormEventRate
            case "offline_form_events": .offlineFormEvents
            case "offline_form_events_value": .offlineFormEventsValue
            case "offline_initiate_checkout_event_rate": .offlineInitiateCheckoutEventRate
            case "offline_initiate_checkout_events": .offlineInitiateCheckoutEvents
            case "offline_initiate_checkout_events_value": .offlineInitiateCheckoutEventsValue
            case "offline_place_order_event_rate": .offlinePlaceOrderEventRate
            case "offline_place_order_events": .offlinePlaceOrderEvents
            case "offline_place_order_events_value": .offlinePlaceOrderEventsValue
            case "offline_preferred_lead_rate": .offlinePreferredLeadRate
            case "offline_preferred_leads": .offlinePreferredLeads
            case "offline_schedule_rate": .offlineScheduleRate
            case "offline_search_event_rate": .offlineSearchEventRate
            case "offline_search_events": .offlineSearchEvents
            case "offline_search_events_value": .offlineSearchEventsValue
            case "offline_shopping_event_rate": .offlineShoppingEventRate
            case "offline_shopping_events": .offlineShoppingEvents
            case "offline_shopping_events_roas": .offlineShoppingEventsRoas
            case "offline_shopping_events_value": .offlineShoppingEventsValue
            case "offline_start_trial_rate": .offlineStartTrialRate
            case "offline_submit_application_rate": .offlineSubmitApplicationRate
            case "offline_subscribe_event_rate": .offlineSubscribeEventRate
            case "offline_subscribe_events": .offlineSubscribeEvents
            case "offline_subscribe_events_value": .offlineSubscribeEventsValue
            case "offline_total_application_approval_value": .offlineTotalApplicationApprovalValue
            case "offline_total_crm_events": .offlineTotalCrmEvents
            case "offline_total_custom_event_value": .offlineTotalCustomEventValue
            case "offline_total_custom_events": .offlineTotalCustomEvents
            case "offline_total_customize_product": .offlineTotalCustomizeProduct
            case "offline_total_customize_product_value": .offlineTotalCustomizeProductValue
            case "offline_total_find_location": .offlineTotalFindLocation
            case "offline_total_find_location_value": .offlineTotalFindLocationValue
            case "offline_total_schedule": .offlineTotalSchedule
            case "offline_total_schedule_value": .offlineTotalScheduleValue
            case "offline_total_start_trial": .offlineTotalStartTrial
            case "offline_total_start_trial_value": .offlineTotalStartTrialValue
            case "offline_total_submit_application": .offlineTotalSubmitApplication
            case "offline_total_submit_application_value": .offlineTotalSubmitApplicationValue
            case "offline_value_per_application_approval": .offlineValuePerApplicationApproval
            case "offline_value_per_crm_event": .offlineValuePerCrmEvent
            case "offline_value_per_custom_event": .offlineValuePerCustomEvent
            case "offline_value_per_customize_product": .offlineValuePerCustomizeProduct
            case "offline_value_per_find_location": .offlineValuePerFindLocation
            case "offline_value_per_schedule": .offlineValuePerSchedule
            case "offline_value_per_start_trial": .offlineValuePerStartTrial
            case "offline_value_per_submit_application": .offlineValuePerSubmitApplication
            case "offline_view_content_event_rate": .offlineViewContentEventRate
            case "offline_view_content_events": .offlineViewContentEvents
            case "offline_view_content_events_value": .offlineViewContentEventsValue
            case "on_web_add_to_wishlist": .onWebAddToWishlist
            case "on_web_add_to_wishlist_per_click": .onWebAddToWishlistPerClick
            case "on_web_order": .onWebOrder
            case "on_web_order_rate": .onWebOrderRate
            case "on_web_subscribe": .onWebSubscribe
            case "on_web_subscribe_per_click": .onWebSubscribePerClick
            case "online_consult": .onlineConsult
            case "online_consult_rate": .onlineConsultRate
            case "onsite_active_by_conversion_time": .onsiteActiveByConversionTime
            case "onsite_ad_impression_ad_revenue_calendar_day0": .onsiteAdImpressionAdRevenueCalendarDay0
            case "onsite_ad_impression_ad_revenue_calendar_day13": .onsiteAdImpressionAdRevenueCalendarDay13
            case "onsite_ad_impression_ad_revenue_calendar_day6": .onsiteAdImpressionAdRevenueCalendarDay6
            case "onsite_ad_impression_ad_revenue_day0": .onsiteAdImpressionAdRevenueDay0
            case "onsite_ad_impression_ad_revenue_day13": .onsiteAdImpressionAdRevenueDay13
            case "onsite_ad_impression_ad_revenue_day6": .onsiteAdImpressionAdRevenueDay6
            case "onsite_ad_impression_ad_revenue_roas_calendar_day0": .onsiteAdImpressionAdRevenueRoasCalendarDay0
            case "onsite_ad_impression_ad_revenue_roas_calendar_day13": .onsiteAdImpressionAdRevenueRoasCalendarDay13
            case "onsite_ad_impression_ad_revenue_roas_calendar_day6": .onsiteAdImpressionAdRevenueRoasCalendarDay6
            case "onsite_ad_impression_ad_revenue_roas_day0": .onsiteAdImpressionAdRevenueRoasDay0
            case "onsite_ad_impression_ad_revenue_roas_day13": .onsiteAdImpressionAdRevenueRoasDay13
            case "onsite_ad_impression_ad_revenue_roas_day6": .onsiteAdImpressionAdRevenueRoasDay6
            case "onsite_ad_impression_rate": .onsiteAdImpressionRate
            case "onsite_add_billing": .onsiteAddBilling
            case "onsite_add_billing_rate": .onsiteAddBillingRate
            case "onsite_add_to_cart_rate": .onsiteAddToCartRate
            case "onsite_add_to_wishlist": .onsiteAddToWishlist
            case "onsite_add_to_wishlist_rate": .onsiteAddToWishlistRate
            case "onsite_checkout_initiation_rate": .onsiteCheckoutInitiationRate
            case "onsite_cost_per_active": .onsiteCostPerActive
            case "onsite_cost_per_active_by_conversion_time": .onsiteCostPerActiveByConversionTime
            case "onsite_cost_per_add_to_cart": .onsiteCostPerAddToCart
            case "onsite_cost_per_checkout_initiation": .onsiteCostPerCheckoutInitiation
            case "onsite_cost_per_product_details_page_view": .onsiteCostPerProductDetailsPageView
            case "onsite_cost_per_purchase": .onsiteCostPerPurchase
            case "onsite_cost_per_total_ad_impression": .onsiteCostPerTotalAdImpression
            case "onsite_cost_per_total_launch": .onsiteCostPerTotalLaunch
            case "onsite_cost_per_total_registration": .onsiteCostPerTotalRegistration
            case "onsite_cost_per_unique_ad_impression": .onsiteCostPerUniqueAdImpression
            case "onsite_cost_per_unique_launch": .onsiteCostPerUniqueLaunch
            case "onsite_cost_per_unique_purchase": .onsiteCostPerUniquePurchase
            case "onsite_cost_per_unique_registration": .onsiteCostPerUniqueRegistration
            case "onsite_destination_visit_rate": .onsiteDestinationVisitRate
            case "onsite_destination_visits": .onsiteDestinationVisits
            case "onsite_download_start": .onsiteDownloadStart
            case "onsite_download_start_rate": .onsiteDownloadStartRate
            case "onsite_form": .onsiteForm
            case "onsite_form_rate": .onsiteFormRate
            case "onsite_initiate_checkout_count": .onsiteInitiateCheckoutCount
            case "onsite_initiate_checkout_count_rate": .onsiteInitiateCheckoutCountRate
            case "onsite_launch_rate": .onsiteLaunchRate
            case "onsite_on_web_cart": .onsiteOnWebCart
            case "onsite_on_web_cart_rate": .onsiteOnWebCartRate
            case "onsite_on_web_detail": .onsiteOnWebDetail
            case "onsite_on_web_detail_rate": .onsiteOnWebDetailRate
            case "onsite_product_details_page_view_rate": .onsiteProductDetailsPageViewRate
            case "onsite_purchase_rate": .onsitePurchaseRate
            case "onsite_purchase_roas_calendar_day0": .onsitePurchaseRoasCalendarDay0
            case "onsite_purchase_roas_calendar_day13": .onsitePurchaseRoasCalendarDay13
            case "onsite_purchase_roas_calendar_day6": .onsitePurchaseRoasCalendarDay6
            case "onsite_purchase_roas_day0": .onsitePurchaseRoasDay0
            case "onsite_purchase_roas_day13": .onsitePurchaseRoasDay13
            case "onsite_purchase_roas_day6": .onsitePurchaseRoasDay6
            case "onsite_purchase_value_calendar_day0": .onsitePurchaseValueCalendarDay0
            case "onsite_purchase_value_calendar_day13": .onsitePurchaseValueCalendarDay13
            case "onsite_purchase_value_calendar_day6": .onsitePurchaseValueCalendarDay6
            case "onsite_purchase_value_day0": .onsitePurchaseValueDay0
            case "onsite_purchase_value_day13": .onsitePurchaseValueDay13
            case "onsite_purchase_value_day6": .onsitePurchaseValueDay6
            case "onsite_purchases_roas": .onsitePurchasesRoas
            case "onsite_registration_rate": .onsiteRegistrationRate
            case "onsite_shopping": .onsiteShopping
            case "onsite_shopping_rate": .onsiteShoppingRate
            case "onsite_shopping_roas": .onsiteShoppingRoas
            case "onsite_total_active": .onsiteTotalActive
            case "onsite_total_ad_impression": .onsiteTotalAdImpression
            case "onsite_total_ad_impression_value": .onsiteTotalAdImpressionValue
            case "onsite_total_add_to_cart": .onsiteTotalAddToCart
            case "onsite_total_add_to_cart_value": .onsiteTotalAddToCartValue
            case "onsite_total_checkout_initiation": .onsiteTotalCheckoutInitiation
            case "onsite_total_checkout_initiation_value": .onsiteTotalCheckoutInitiationValue
            case "onsite_total_filtered_out_form_submission": .onsiteTotalFilteredOutFormSubmission
            case "onsite_total_launch": .onsiteTotalLaunch
            case "onsite_total_product_details_page_view": .onsiteTotalProductDetailsPageView
            case "onsite_total_product_details_page_view_value": .onsiteTotalProductDetailsPageViewValue
            case "onsite_total_purchase": .onsiteTotalPurchase
            case "onsite_total_purchase_value": .onsiteTotalPurchaseValue
            case "onsite_total_registration": .onsiteTotalRegistration
            case "onsite_unique_ad_impression": .onsiteUniqueAdImpression
            case "onsite_unique_launch": .onsiteUniqueLaunch
            case "onsite_unique_purchase": .onsiteUniquePurchase
            case "onsite_unique_registration": .onsiteUniqueRegistration
            case "onsite_value_per_ad_impression_value": .onsiteValuePerAdImpressionValue
            case "onsite_value_per_add_to_cart": .onsiteValuePerAddToCart
            case "onsite_value_per_checkout_initiation": .onsiteValuePerCheckoutInitiation
            case "onsite_value_per_product_details_page_view": .onsiteValuePerProductDetailsPageView
            case "onsite_value_per_purchase": .onsiteValuePerPurchase
            case "operation_status": .operationStatus
            case "page_content_view_event_rate": .pageContentViewEventRate
            case "page_content_view_events": .pageContentViewEvents
            case "page_event_search": .pageEventSearch
            case "page_event_search_rate": .pageEventSearchRate
            case "pageview_rate": .pageviewRate
            case "paid_engaged_view": .paidEngagedView
            case "paid_engaged_view_15s": .paidEngagedView15S
            case "paid_engagement_engaged_view": .paidEngagementEngagedView
            case "paid_engagement_engaged_view_15s": .paidEngagementEngagedView15S
            case "playable_download_button_click_count": .playableDownloadButtonClickCount
            case "playable_first_scene_view_count": .playableFirstSceneViewCount
            case "playable_page_view_count": .playablePageViewCount
            case "playable_second_scene_view_count": .playableSecondSceneViewCount
            case "playable_third_scene_view_count": .playableThirdSceneViewCount
            case "product_clicks": .productClicks
            case "product_cta": .productCta
            case "product_impressions": .productImpressions
            case "profile_visits": .profileVisits
            case "profile_visits_rate": .profileVisitsRate
            case "purchase": .purchase
            case "purchase_rate": .purchaseRate
            case "ratings": .ratings
            case "ratings_rate": .ratingsRate
            case "real_time_app_install": .realTimeAppInstall
            case "real_time_app_install_cost": .realTimeAppInstallCost
            case "real_time_conversion": .realTimeConversion
            case "real_time_conversion_rate_v2": .realTimeConversionRateV2
            case "real_time_cost_per_conversion": .realTimeCostPerConversion
            case "registration": .registration
            case "registration_rate": .registrationRate
            case "sales_lead": .salesLead
            case "sales_lead_rate": .salesLeadRate
            case "search": .search
            case "search_rate": .searchRate
            case "shares": .shares
            case "shop_gross_revenue_by_order_submission": .shopGrossRevenueByOrderSubmission
            case "shop_total_items_purchased": .shopTotalItemsPurchased
            case "shop_total_purchase_by_order_submission": .shopTotalPurchaseByOrderSubmission
            case "single_image_ctr": .singleImageCtr
            case "single_image_impression_rate": .singleImageImpressionRate
            case "single_image_impressions": .singleImageImpressions
            case "skan_achieve_level": .skanAchieveLevel
            case "skan_achieve_level_rate": .skanAchieveLevelRate
            case "skan_add_payment_info": .skanAddPaymentInfo
            case "skan_add_payment_info_rate": .skanAddPaymentInfoRate
            case "skan_add_to_cart": .skanAddToCart
            case "skan_add_to_cart_rate": .skanAddToCartRate
            case "skan_add_to_wishlist": .skanAddToWishlist
            case "skan_add_to_wishlist_rate": .skanAddToWishlistRate
            case "skan_app_install": .skanAppInstall
            case "skan_app_install_withheld": .skanAppInstallWithheld
            case "skan_checkout": .skanCheckout
            case "skan_checkout_rate": .skanCheckoutRate
            case "skan_complete_tutorial": .skanCompleteTutorial
            case "skan_complete_tutorial_rate": .skanCompleteTutorialRate
            case "skan_conversion": .skanConversion
            case "skan_conversion_rate_v2": .skanConversionRateV2
            case "skan_cost_per_achieve_level": .skanCostPerAchieveLevel
            case "skan_cost_per_add_payment_info": .skanCostPerAddPaymentInfo
            case "skan_cost_per_add_to_cart": .skanCostPerAddToCart
            case "skan_cost_per_add_to_wishlist": .skanCostPerAddToWishlist
            case "skan_cost_per_app_install": .skanCostPerAppInstall
            case "skan_cost_per_checkout": .skanCostPerCheckout
            case "skan_cost_per_complete_tutorial": .skanCostPerCompleteTutorial
            case "skan_cost_per_conversion": .skanCostPerConversion
            case "skan_cost_per_create_gamerole": .skanCostPerCreateGamerole
            case "skan_cost_per_create_group": .skanCostPerCreateGroup
            case "skan_cost_per_cta_app_install": .skanCostPerCtaAppInstall
            case "skan_cost_per_cta_conversion": .skanCostPerCtaConversion
            case "skan_cost_per_cta_purchase": .skanCostPerCtaPurchase
            case "skan_cost_per_cta_registration": .skanCostPerCtaRegistration
            case "skan_cost_per_in_app_ad_click": .skanCostPerInAppAdClick
            case "skan_cost_per_in_app_ad_impr": .skanCostPerInAppAdImpr
            case "skan_cost_per_join_group": .skanCostPerJoinGroup
            case "skan_cost_per_launch_app": .skanCostPerLaunchApp
            case "skan_cost_per_loan_apply": .skanCostPerLoanApply
            case "skan_cost_per_loan_credit": .skanCostPerLoanCredit
            case "skan_cost_per_loan_disbursement": .skanCostPerLoanDisbursement
            case "skan_cost_per_login": .skanCostPerLogin
            case "skan_cost_per_purchase": .skanCostPerPurchase
            case "skan_cost_per_ratings": .skanCostPerRatings
            case "skan_cost_per_registration": .skanCostPerRegistration
            case "skan_cost_per_result": .skanCostPerResult
            case "skan_cost_per_sales_lead": .skanCostPerSalesLead
            case "skan_cost_per_search": .skanCostPerSearch
            case "skan_cost_per_spend_credits": .skanCostPerSpendCredits
            case "skan_cost_per_start_trial": .skanCostPerStartTrial
            case "skan_cost_per_subscribe": .skanCostPerSubscribe
            case "skan_cost_per_total_achieve_level": .skanCostPerTotalAchieveLevel
            case "skan_cost_per_total_add_to_cart": .skanCostPerTotalAddToCart
            case "skan_cost_per_total_add_to_wishlist": .skanCostPerTotalAddToWishlist
            case "skan_cost_per_total_checkout": .skanCostPerTotalCheckout
            case "skan_cost_per_total_complete_tutorial": .skanCostPerTotalCompleteTutorial
            case "skan_cost_per_total_create_gamerole": .skanCostPerTotalCreateGamerole
            case "skan_cost_per_total_create_group": .skanCostPerTotalCreateGroup
            case "skan_cost_per_total_in_app_ad_click": .skanCostPerTotalInAppAdClick
            case "skan_cost_per_total_in_app_ad_impr": .skanCostPerTotalInAppAdImpr
            case "skan_cost_per_total_join_group": .skanCostPerTotalJoinGroup
            case "skan_cost_per_total_launch_app": .skanCostPerTotalLaunchApp
            case "skan_cost_per_total_loan_apply": .skanCostPerTotalLoanApply
            case "skan_cost_per_total_loan_credit": .skanCostPerTotalLoanCredit
            case "skan_cost_per_total_loan_disbursement": .skanCostPerTotalLoanDisbursement
            case "skan_cost_per_total_login": .skanCostPerTotalLogin
            case "skan_cost_per_total_purchase": .skanCostPerTotalPurchase
            case "skan_cost_per_total_ratings": .skanCostPerTotalRatings
            case "skan_cost_per_total_registration": .skanCostPerTotalRegistration
            case "skan_cost_per_total_sales_lead": .skanCostPerTotalSalesLead
            case "skan_cost_per_total_search": .skanCostPerTotalSearch
            case "skan_cost_per_total_spend_credits": .skanCostPerTotalSpendCredits
            case "skan_cost_per_total_start_trial": .skanCostPerTotalStartTrial
            case "skan_cost_per_total_subscribe": .skanCostPerTotalSubscribe
            case "skan_cost_per_total_unlock_achievement": .skanCostPerTotalUnlockAchievement
            case "skan_cost_per_total_view_content": .skanCostPerTotalViewContent
            case "skan_cost_per_unlock_achievement": .skanCostPerUnlockAchievement
            case "skan_cost_per_view_content": .skanCostPerViewContent
            case "skan_cost_per_vta_app_install": .skanCostPerVtaAppInstall
            case "skan_cost_per_vta_conversion": .skanCostPerVtaConversion
            case "skan_cost_per_vta_purchase": .skanCostPerVtaPurchase
            case "skan_cost_per_vta_registration": .skanCostPerVtaRegistration
            case "skan_cost_total_add_payment_info": .skanCostTotalAddPaymentInfo
            case "skan_create_gamerole": .skanCreateGamerole
            case "skan_create_gamerole_rate": .skanCreateGameroleRate
            case "skan_create_group": .skanCreateGroup
            case "skan_create_group_rate": .skanCreateGroupRate
            case "skan_cta_app_install": .skanCtaAppInstall
            case "skan_cta_conversion": .skanCtaConversion
            case "skan_cta_purchase": .skanCtaPurchase
            case "skan_cta_registration": .skanCtaRegistration
            case "skan_in_app_ad_click": .skanInAppAdClick
            case "skan_in_app_ad_click_rate": .skanInAppAdClickRate
            case "skan_in_app_ad_impr": .skanInAppAdImpr
            case "skan_in_app_ad_impr_rate": .skanInAppAdImprRate
            case "skan_join_group": .skanJoinGroup
            case "skan_join_group_rate": .skanJoinGroupRate
            case "skan_launch_app": .skanLaunchApp
            case "skan_launch_app_rate": .skanLaunchAppRate
            case "skan_loan_apply": .skanLoanApply
            case "skan_loan_apply_rate": .skanLoanApplyRate
            case "skan_loan_credit": .skanLoanCredit
            case "skan_loan_credit_rate": .skanLoanCreditRate
            case "skan_loan_disbursement": .skanLoanDisbursement
            case "skan_loan_disbursement_rate": .skanLoanDisbursementRate
            case "skan_login": .skanLogin
            case "skan_login_rate": .skanLoginRate
            case "skan_purchase": .skanPurchase
            case "skan_purchase_rate": .skanPurchaseRate
            case "skan_ratings": .skanRatings
            case "skan_ratings_rate": .skanRatingsRate
            case "skan_registration": .skanRegistration
            case "skan_registration_rate": .skanRegistrationRate
            case "skan_result": .skanResult
            case "skan_result_rate": .skanResultRate
            case "skan_sales_lead": .skanSalesLead
            case "skan_sales_lead_rate": .skanSalesLeadRate
            case "skan_search": .skanSearch
            case "skan_search_rate": .skanSearchRate
            case "skan_spend_credits": .skanSpendCredits
            case "skan_spend_credits_rate": .skanSpendCreditsRate
            case "skan_start_trial": .skanStartTrial
            case "skan_start_trial_rate": .skanStartTrialRate
            case "skan_subscribe": .skanSubscribe
            case "skan_subscribe_rate": .skanSubscribeRate
            case "skan_total_achieve_level": .skanTotalAchieveLevel
            case "skan_total_achieve_level_value": .skanTotalAchieveLevelValue
            case "skan_total_add_payment_info": .skanTotalAddPaymentInfo
            case "skan_total_add_to_cart": .skanTotalAddToCart
            case "skan_total_add_to_cart_value": .skanTotalAddToCartValue
            case "skan_total_add_to_wishlist": .skanTotalAddToWishlist
            case "skan_total_add_to_wishlist_value": .skanTotalAddToWishlistValue
            case "skan_total_checkout": .skanTotalCheckout
            case "skan_total_checkout_value": .skanTotalCheckoutValue
            case "skan_total_complete_tutorial": .skanTotalCompleteTutorial
            case "skan_total_complete_tutorial_value": .skanTotalCompleteTutorialValue
            case "skan_total_create_gamerole": .skanTotalCreateGamerole
            case "skan_total_create_gamerole_value": .skanTotalCreateGameroleValue
            case "skan_total_create_group": .skanTotalCreateGroup
            case "skan_total_create_group_value": .skanTotalCreateGroupValue
            case "skan_total_in_app_ad_click": .skanTotalInAppAdClick
            case "skan_total_in_app_ad_click_value": .skanTotalInAppAdClickValue
            case "skan_total_in_app_ad_impr": .skanTotalInAppAdImpr
            case "skan_total_in_app_ad_impr_value": .skanTotalInAppAdImprValue
            case "skan_total_join_group": .skanTotalJoinGroup
            case "skan_total_join_group_value": .skanTotalJoinGroupValue
            case "skan_total_launch_app": .skanTotalLaunchApp
            case "skan_total_loan_apply": .skanTotalLoanApply
            case "skan_total_loan_credit": .skanTotalLoanCredit
            case "skan_total_loan_disbursement": .skanTotalLoanDisbursement
            case "skan_total_login": .skanTotalLogin
            case "skan_total_purchase": .skanTotalPurchase
            case "skan_total_purchase_value": .skanTotalPurchaseValue
            case "skan_total_ratings": .skanTotalRatings
            case "skan_total_ratings_value": .skanTotalRatingsValue
            case "skan_total_registration": .skanTotalRegistration
            case "skan_total_repetitive_active_pay_roas": .skanTotalRepetitiveActivePayRoas
            case "skan_total_sales_lead": .skanTotalSalesLead
            case "skan_total_sales_lead_value": .skanTotalSalesLeadValue
            case "skan_total_search": .skanTotalSearch
            case "skan_total_spend_credits": .skanTotalSpendCredits
            case "skan_total_spend_credits_value": .skanTotalSpendCreditsValue
            case "skan_total_start_trial": .skanTotalStartTrial
            case "skan_total_subscribe": .skanTotalSubscribe
            case "skan_total_subscribe_value": .skanTotalSubscribeValue
            case "skan_total_unlock_achievement": .skanTotalUnlockAchievement
            case "skan_total_unlock_achievement_value": .skanTotalUnlockAchievementValue
            case "skan_total_view_content": .skanTotalViewContent
            case "skan_total_view_content_value": .skanTotalViewContentValue
            case "skan_unlock_achievement": .skanUnlockAchievement
            case "skan_unlock_achievement_rate": .skanUnlockAchievementRate
            case "skan_view_content": .skanViewContent
            case "skan_view_content_rate": .skanViewContentRate
            case "skan_vta_app_install": .skanVtaAppInstall
            case "skan_vta_conversion": .skanVtaConversion
            case "skan_vta_purchase": .skanVtaPurchase
            case "skan_vta_registration": .skanVtaRegistration
            case "sound_usage_clicks": .soundUsageClicks
            case "spend": .spend
            case "spend_credits": .spendCredits
            case "spend_credits_rate": .spendCreditsRate
            case "start_trial": .startTrial
            case "start_trial_rate": .startTrialRate
            case "stitch_clicks": .stitchClicks
            case "subscribe": .subscribe
            case "subscribe_rate": .subscribeRate
            case "total_achieve_level": .totalAchieveLevel
            case "total_achieve_level_value": .totalAchieveLevelValue
            case "total_active_pay_roas": .totalActivePayRoas
            case "total_ad_impression_events_value": .totalAdImpressionEventsValue
            case "total_ad_impression_roas": .totalAdImpressionRoas
            case "total_add_billing_value": .totalAddBillingValue
            case "total_add_payment_info": .totalAddPaymentInfo
            case "total_add_to_wishlist": .totalAddToWishlist
            case "total_add_to_wishlist_value": .totalAddToWishlistValue
            case "total_app_event_add_to_cart": .totalAppEventAddToCart
            case "total_app_event_add_to_cart_value": .totalAppEventAddToCartValue
            case "total_button_click_value": .totalButtonClickValue
            case "total_checkout": .totalCheckout
            case "total_checkout_value": .totalCheckoutValue
            case "total_complete_payment_rate": .totalCompletePaymentRate
            case "total_complete_tutorial": .totalCompleteTutorial
            case "total_complete_tutorial_value": .totalCompleteTutorialValue
            case "total_create_gamerole": .totalCreateGamerole
            case "total_create_gamerole_value": .totalCreateGameroleValue
            case "total_create_group": .totalCreateGroup
            case "total_create_group_value": .totalCreateGroupValue
            case "total_day7_retention": .totalDay7Retention
            case "total_day7_retention_value": .totalDay7RetentionValue
            case "total_download_start_value": .totalDownloadStartValue
            case "total_form_value": .totalFormValue
            case "total_in_app_ad_click": .totalInAppAdClick
            case "total_in_app_ad_click_value": .totalInAppAdClickValue
            case "total_in_app_ad_impr": .totalInAppAdImpr
            case "total_in_app_ad_impr_value": .totalInAppAdImprValue
            case "total_initiate_checkout_value": .totalInitiateCheckoutValue
            case "total_join_group": .totalJoinGroup
            case "total_join_group_value": .totalJoinGroupValue
            case "total_landing_page_view": .totalLandingPageView
            case "total_launch_app": .totalLaunchApp
            case "total_loan_apply": .totalLoanApply
            case "total_loan_credit": .totalLoanCredit
            case "total_loan_disbursement": .totalLoanDisbursement
            case "total_login": .totalLogin
            case "total_next_day_open": .totalNextDayOpen
            case "total_on_web_add_to_wishlist_value": .totalOnWebAddToWishlistValue
            case "total_on_web_order_value": .totalOnWebOrderValue
            case "total_on_web_subscribe_value": .totalOnWebSubscribeValue
            case "total_online_consult_value": .totalOnlineConsultValue
            case "total_onsite_add_billing_value": .totalOnsiteAddBillingValue
            case "total_onsite_add_to_wishlist_value": .totalOnsiteAddToWishlistValue
            case "total_onsite_form_value": .totalOnsiteFormValue
            case "total_onsite_initiate_checkout_count_value": .totalOnsiteInitiateCheckoutCountValue
            case "total_onsite_on_web_cart_value": .totalOnsiteOnWebCartValue
            case "total_onsite_on_web_detail_value": .totalOnsiteOnWebDetailValue
            case "total_onsite_shopping_value": .totalOnsiteShoppingValue
            case "total_page_event_search_value": .totalPageEventSearchValue
            case "total_page_view_content_events_value": .totalPageViewContentEventsValue
            case "total_pageview": .totalPageview
            case "total_purchase": .totalPurchase
            case "total_purchase_roas_day0": .totalPurchaseRoasDay0
            case "total_purchase_roas_day2": .totalPurchaseRoasDay2
            case "total_purchase_roas_day6": .totalPurchaseRoasDay6
            case "total_purchase_value": .totalPurchaseValue
            case "total_purchase_value_day0": .totalPurchaseValueDay0
            case "total_purchase_value_day2": .totalPurchaseValueDay2
            case "total_purchase_value_day6": .totalPurchaseValueDay6
            case "total_ratings": .totalRatings
            case "total_ratings_value": .totalRatingsValue
            case "total_registration": .totalRegistration
            case "total_sales_lead": .totalSalesLead
            case "total_sales_lead_value": .totalSalesLeadValue
            case "total_search": .totalSearch
            case "total_spend_credits": .totalSpendCredits
            case "total_spend_credits_value": .totalSpendCreditsValue
            case "total_start_trial": .totalStartTrial
            case "total_subscribe": .totalSubscribe
            case "total_subscribe_value": .totalSubscribeValue
            case "total_unlock_achievement": .totalUnlockAchievement
            case "total_unlock_achievement_value": .totalUnlockAchievementValue
            case "total_user_registration_value": .totalUserRegistrationValue
            case "total_value_per_pageview": .totalValuePerPageview
            case "total_view_content": .totalViewContent
            case "total_view_content_value": .totalViewContentValue
            case "total_web_event_add_to_cart_value": .totalWebEventAddToCartValue
            case "tt_playlist_visit": .ttPlaylistVisit
            case "tt_playlist_visit_rate": .ttPlaylistVisitRate
            case "unique_ad_impression_events": .uniqueAdImpressionEvents
            case "unique_custom_app_events": .uniqueCustomAppEvents
            case "unlock_achievement": .unlockAchievement
            case "unlock_achievement_rate": .unlockAchievementRate
            case "user_registration": .userRegistration
            case "user_registration_rate": .userRegistrationRate
            case "value_per_ad_impression_event": .valuePerAdImpressionEvent
            case "value_per_add_billing": .valuePerAddBilling
            case "value_per_button_click": .valuePerButtonClick
            case "value_per_checkout": .valuePerCheckout
            case "value_per_complete_payment": .valuePerCompletePayment
            case "value_per_custom_app_event": .valuePerCustomAppEvent
            case "value_per_custom_page_event": .valuePerCustomPageEvent
            case "value_per_download_start": .valuePerDownloadStart
            case "value_per_form": .valuePerForm
            case "value_per_initiate_checkout": .valuePerInitiateCheckout
            case "value_per_offline_add_payment_info_event": .valuePerOfflineAddPaymentInfoEvent
            case "value_per_offline_add_to_cart_event": .valuePerOfflineAddToCartEvent
            case "value_per_offline_add_to_wishlist_event": .valuePerOfflineAddToWishlistEvent
            case "value_per_offline_click_button_event": .valuePerOfflineClickButtonEvent
            case "value_per_offline_complete_registration_event": .valuePerOfflineCompleteRegistrationEvent
            case "value_per_offline_contact_event": .valuePerOfflineContactEvent
            case "value_per_offline_download_event": .valuePerOfflineDownloadEvent
            case "value_per_offline_form_event": .valuePerOfflineFormEvent
            case "value_per_offline_initiate_checkout_event": .valuePerOfflineInitiateCheckoutEvent
            case "value_per_offline_place_order_event": .valuePerOfflinePlaceOrderEvent
            case "value_per_offline_search_event": .valuePerOfflineSearchEvent
            case "value_per_offline_shopping_event": .valuePerOfflineShoppingEvent
            case "value_per_offline_subscribe_event": .valuePerOfflineSubscribeEvent
            case "value_per_offline_view_content_event": .valuePerOfflineViewContentEvent
            case "value_per_on_web_add_to_wishlist": .valuePerOnWebAddToWishlist
            case "value_per_on_web_order": .valuePerOnWebOrder
            case "value_per_on_web_subscribe": .valuePerOnWebSubscribe
            case "value_per_online_consult": .valuePerOnlineConsult
            case "value_per_onsite_add_billing": .valuePerOnsiteAddBilling
            case "value_per_onsite_add_to_wishlist": .valuePerOnsiteAddToWishlist
            case "value_per_onsite_form": .valuePerOnsiteForm
            case "value_per_onsite_initiate_checkout_count": .valuePerOnsiteInitiateCheckoutCount
            case "value_per_onsite_on_web_cart": .valuePerOnsiteOnWebCart
            case "value_per_onsite_on_web_detail": .valuePerOnsiteOnWebDetail
            case "value_per_onsite_shopping": .valuePerOnsiteShopping
            case "value_per_page_content_view_event": .valuePerPageContentViewEvent
            case "value_per_page_event_search": .valuePerPageEventSearch
            case "value_per_total_achieve_level": .valuePerTotalAchieveLevel
            case "value_per_total_add_to_wishlist": .valuePerTotalAddToWishlist
            case "value_per_total_app_event_add_to_cart": .valuePerTotalAppEventAddToCart
            case "value_per_total_complete_tutorial": .valuePerTotalCompleteTutorial
            case "value_per_total_create_gamerole": .valuePerTotalCreateGamerole
            case "value_per_total_create_group": .valuePerTotalCreateGroup
            case "value_per_total_day7_retention": .valuePerTotalDay7Retention
            case "value_per_total_in_app_ad_click": .valuePerTotalInAppAdClick
            case "value_per_total_in_app_ad_impr": .valuePerTotalInAppAdImpr
            case "value_per_total_join_group": .valuePerTotalJoinGroup
            case "value_per_total_purchase": .valuePerTotalPurchase
            case "value_per_total_ratings": .valuePerTotalRatings
            case "value_per_total_sales_lead": .valuePerTotalSalesLead
            case "value_per_total_spend_credits": .valuePerTotalSpendCredits
            case "value_per_total_subscribe": .valuePerTotalSubscribe
            case "value_per_total_unlock_achievement": .valuePerTotalUnlockAchievement
            case "value_per_total_view_content": .valuePerTotalViewContent
            case "value_per_user_registration": .valuePerUserRegistration
            case "value_per_web_event_add_to_cart": .valuePerWebEventAddToCart
            case "video_play_actions": .videoPlayActions
            case "video_views_p100": .videoViewsP100
            case "video_views_p25": .videoViewsP25
            case "video_views_p50": .videoViewsP50
            case "video_views_p75": .videoViewsP75
            case "video_watched_2s": .videoWatched2S
            case "video_watched_6s": .videoWatched6S
            case "view_content": .viewContent
            case "view_content_rate": .viewContentRate
            case "vta_app_install": .vtaAppInstall
            case "vta_complete_payment": .vtaCompletePayment
            case "vta_complete_payment_roas": .vtaCompletePaymentRoas
            case "vta_complete_payment_value": .vtaCompletePaymentValue
            case "vta_conversion": .vtaConversion
            case "vta_purchase": .vtaPurchase
            case "vta_registration": .vtaRegistration
            case "web_event_add_to_cart": .webEventAddToCart
            case "web_event_add_to_cart_rate": .webEventAddToCartRate
            case "website_application_approval": .websiteApplicationApproval
            case "website_application_approval_rate": .websiteApplicationApprovalRate
            case "website_cost_per_application_approval": .websiteCostPerApplicationApproval
            case "website_cost_per_cta_purchase": .websiteCostPerCtaPurchase
            case "website_cost_per_customize_product": .websiteCostPerCustomizeProduct
            case "website_cost_per_engaged_session": .websiteCostPerEngagedSession
            case "website_cost_per_find_location": .websiteCostPerFindLocation
            case "website_cost_per_schedule": .websiteCostPerSchedule
            case "website_cost_per_start_trial": .websiteCostPerStartTrial
            case "website_cost_per_submit_application": .websiteCostPerSubmitApplication
            case "website_cta_purchase": .websiteCtaPurchase
            case "website_cta_purchase_roas": .websiteCtaPurchaseRoas
            case "website_cta_purchase_value": .websiteCtaPurchaseValue
            case "website_customize_product_rate": .websiteCustomizeProductRate
            case "website_engaged_session_rate": .websiteEngagedSessionRate
            case "website_find_location_rate": .websiteFindLocationRate
            case "website_schedule_rate": .websiteScheduleRate
            case "website_start_trial_rate": .websiteStartTrialRate
            case "website_submit_application_rate": .websiteSubmitApplicationRate
            case "website_total_application_approval_value": .websiteTotalApplicationApprovalValue
            case "website_total_customize_product": .websiteTotalCustomizeProduct
            case "website_total_customize_product_value": .websiteTotalCustomizeProductValue
            case "website_total_engaged_session": .websiteTotalEngagedSession
            case "website_total_find_location": .websiteTotalFindLocation
            case "website_total_find_location_value": .websiteTotalFindLocationValue
            case "website_total_schedule": .websiteTotalSchedule
            case "website_total_schedule_value": .websiteTotalScheduleValue
            case "website_total_start_trial": .websiteTotalStartTrial
            case "website_total_start_trial_value": .websiteTotalStartTrialValue
            case "website_total_submit_application": .websiteTotalSubmitApplication
            case "website_total_submit_application_value": .websiteTotalSubmitApplicationValue
            case "website_value_per_application_approval": .websiteValuePerApplicationApproval
            case "website_value_per_customize_product": .websiteValuePerCustomizeProduct
            case "website_value_per_find_location": .websiteValuePerFindLocation
            case "website_value_per_schedule": .websiteValuePerSchedule
            case "website_value_per_start_trial": .websiteValuePerStartTrial
            case "website_value_per_submit_application": .websiteValuePerSubmitApplication
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achieveLevel: "achieve_level"
        case .achieveLevelRate: "achieve_level_rate"
        case .adImpressionAdRevenueDay0: "ad_impression_ad_revenue_day0"
        case .adImpressionAdRevenueDay2: "ad_impression_ad_revenue_day2"
        case .adImpressionAdRevenueRoasDay0: "ad_impression_ad_revenue_roas_day0"
        case .adImpressionAdRevenueRoasDay2: "ad_impression_ad_revenue_roas_day2"
        case .adImpressionAdRevenueRoasDay6: "ad_impression_ad_revenue_roas_day6"
        case .adMaterialId: "ad_material_id"
        case .addBilling: "add_billing"
        case .addBillingRate: "add_billing_rate"
        case .addPaymentInfo: "add_payment_info"
        case .addPaymentInfoRate: "add_payment_info_rate"
        case .addToWishlist: "add_to_wishlist"
        case .addToWishlistRate: "add_to_wishlist_rate"
        case .adsImpressionEvents: "ads_impression_events"
        case .anchorClickRate: "anchor_click_rate"
        case .anchorClicks: "anchor_clicks"
        case .appEventAddToCart: "app_event_add_to_cart"
        case .appEventAddToCartRate: "app_event_add_to_cart_rate"
        case .appInstall: "app_install"
        case .averageVideoPlay: "average_video_play"
        case .avgValuePerPageview: "avg_value_per_pageview"
        case .buttonClick: "button_click"
        case .buttonClickRate: "button_click_rate"
        case .checkout: "checkout"
        case .checkoutRate: "checkout_rate"
        case .clicks: "clicks"
        case .clicksOnHashtagChallenge: "clicks_on_hashtag_challenge"
        case .clicksOnMusicDisc: "clicks_on_music_disc"
        case .comments: "comments"
        case .completePayment: "complete_payment"
        case .completePaymentRate: "complete_payment_rate"
        case .completePaymentRoas: "complete_payment_roas"
        case .completeTutorial: "complete_tutorial"
        case .completeTutorialRate: "complete_tutorial_rate"
        case .conversion: "conversion"
        case .conversionRateV2: "conversion_rate_v2"
        case .costPerAchieveLevel: "cost_per_achieve_level"
        case .costPerAddBilling: "cost_per_add_billing"
        case .costPerAddPaymentInfo: "cost_per_add_payment_info"
        case .costPerAddToWishlist: "cost_per_add_to_wishlist"
        case .costPerAppEventAddToCart: "cost_per_app_event_add_to_cart"
        case .costPerAppInstall: "cost_per_app_install"
        case .costPerButtonClick: "cost_per_button_click"
        case .costPerCheckout: "cost_per_checkout"
        case .costPerCompletePayment: "cost_per_complete_payment"
        case .costPerCompleteTutorial: "cost_per_complete_tutorial"
        case .costPerConversion: "cost_per_conversion"
        case .costPerCreateGamerole: "cost_per_create_gamerole"
        case .costPerCreateGroup: "cost_per_create_group"
        case .costPerCtaAppInstall: "cost_per_cta_app_install"
        case .costPerCtaConversion: "cost_per_cta_conversion"
        case .costPerCtaPurchase: "cost_per_cta_purchase"
        case .costPerCtaRegistration: "cost_per_cta_registration"
        case .costPerCustomAppEvent: "cost_per_custom_app_event"
        case .costPerCustomPageEvent: "cost_per_custom_page_event"
        case .costPerDay7Retention: "cost_per_day7_retention"
        case .costPerDownloadStart: "cost_per_download_start"
        case .costPerEngagedViewThroughConversion: "cost_per_engaged_view_through_conversion"
        case .costPerEvtaAppInstall: "cost_per_evta_app_install"
        case .costPerEvtaPaymentsCompleted: "cost_per_evta_payments_completed"
        case .costPerEvtaPurchase: "cost_per_evta_purchase"
        case .costPerEvtaRegistration: "cost_per_evta_registration"
        case .costPerForm: "cost_per_form"
        case .costPerInAppAdClick: "cost_per_in_app_ad_click"
        case .costPerInAppAdImpr: "cost_per_in_app_ad_impr"
        case .costPerInitiateCheckout: "cost_per_initiate_checkout"
        case .costPerIxButtonClickCount: "cost_per_ix_button_click_count"
        case .costPerIxPageViewCount: "cost_per_ix_page_view_count"
        case .costPerIxProductClickCount: "cost_per_ix_product_click_count"
        case .costPerJoinGroup: "cost_per_join_group"
        case .costPerLandingPageView: "cost_per_landing_page_view"
        case .costPerLaunchApp: "cost_per_launch_app"
        case .costPerLoanApply: "cost_per_loan_apply"
        case .costPerLoanCredit: "cost_per_loan_credit"
        case .costPerLoanDisbursement: "cost_per_loan_disbursement"
        case .costPerLogin: "cost_per_login"
        case .costPerNextDayOpen: "cost_per_next_day_open"
        case .costPerOfflineAddPaymentInfoEvent: "cost_per_offline_add_payment_info_event"
        case .costPerOfflineAddToCartEvent: "cost_per_offline_add_to_cart_event"
        case .costPerOfflineAddToWishlistEvent: "cost_per_offline_add_to_wishlist_event"
        case .costPerOfflineClickButtonEvent: "cost_per_offline_click_button_event"
        case .costPerOfflineCompleteRegistrationEvent: "cost_per_offline_complete_registration_event"
        case .costPerOfflineContactEvent: "cost_per_offline_contact_event"
        case .costPerOfflineDownloadEvent: "cost_per_offline_download_event"
        case .costPerOfflineFormEvent: "cost_per_offline_form_event"
        case .costPerOfflineInitiateCheckoutEvent: "cost_per_offline_initiate_checkout_event"
        case .costPerOfflinePlaceOrderEvent: "cost_per_offline_place_order_event"
        case .costPerOfflineSearchEvent: "cost_per_offline_search_event"
        case .costPerOfflineShoppingEvent: "cost_per_offline_shopping_event"
        case .costPerOfflineSubscribeEvent: "cost_per_offline_subscribe_event"
        case .costPerOfflineViewContentEvent: "cost_per_offline_view_content_event"
        case .costPerOnWebAddToWishlist: "cost_per_on_web_add_to_wishlist"
        case .costPerOnWebOrder: "cost_per_on_web_order"
        case .costPerOnWebSubscribe: "cost_per_on_web_subscribe"
        case .costPerOnlineConsult: "cost_per_online_consult"
        case .costPerOnsiteAddBilling: "cost_per_onsite_add_billing"
        case .costPerOnsiteAddToWishlist: "cost_per_onsite_add_to_wishlist"
        case .costPerOnsiteDestinationVisit: "cost_per_onsite_destination_visit"
        case .costPerOnsiteDownloadStart: "cost_per_onsite_download_start"
        case .costPerOnsiteForm: "cost_per_onsite_form"
        case .costPerOnsiteInitiateCheckoutCount: "cost_per_onsite_initiate_checkout_count"
        case .costPerOnsiteOnWebCart: "cost_per_onsite_on_web_cart"
        case .costPerOnsiteOnWebDetail: "cost_per_onsite_on_web_detail"
        case .costPerOnsiteShopping: "cost_per_onsite_shopping"
        case .costPerPageContentViewEvent: "cost_per_page_content_view_event"
        case .costPerPageEventSearch: "cost_per_page_event_search"
        case .costPerPageview: "cost_per_pageview"
        case .costPerPurchase: "cost_per_purchase"
        case .costPerRatings: "cost_per_ratings"
        case .costPerRegistration: "cost_per_registration"
        case .costPerSalesLead: "cost_per_sales_lead"
        case .costPerSearch: "cost_per_search"
        case .costPerSpendCredits: "cost_per_spend_credits"
        case .costPerStartTrial: "cost_per_start_trial"
        case .costPerSubscribe: "cost_per_subscribe"
        case .costPerTotalAchieveLevel: "cost_per_total_achieve_level"
        case .costPerTotalAddToWishlist: "cost_per_total_add_to_wishlist"
        case .costPerTotalAppEventAddToCart: "cost_per_total_app_event_add_to_cart"
        case .costPerTotalCheckout: "cost_per_total_checkout"
        case .costPerTotalCompleteTutorial: "cost_per_total_complete_tutorial"
        case .costPerTotalCreateGamerole: "cost_per_total_create_gamerole"
        case .costPerTotalCreateGroup: "cost_per_total_create_group"
        case .costPerTotalDay7Retention: "cost_per_total_day7_retention"
        case .costPerTotalInAppAdClick: "cost_per_total_in_app_ad_click"
        case .costPerTotalInAppAdImpr: "cost_per_total_in_app_ad_impr"
        case .costPerTotalJoinGroup: "cost_per_total_join_group"
        case .costPerTotalLaunchApp: "cost_per_total_launch_app"
        case .costPerTotalLoanApply: "cost_per_total_loan_apply"
        case .costPerTotalLoanCredit: "cost_per_total_loan_credit"
        case .costPerTotalLoanDisbursement: "cost_per_total_loan_disbursement"
        case .costPerTotalLogin: "cost_per_total_login"
        case .costPerTotalNextDayOpen: "cost_per_total_next_day_open"
        case .costPerTotalPurchase: "cost_per_total_purchase"
        case .costPerTotalRatings: "cost_per_total_ratings"
        case .costPerTotalRegistration: "cost_per_total_registration"
        case .costPerTotalSalesLead: "cost_per_total_sales_lead"
        case .costPerTotalSearch: "cost_per_total_search"
        case .costPerTotalSpendCredits: "cost_per_total_spend_credits"
        case .costPerTotalStartTrial: "cost_per_total_start_trial"
        case .costPerTotalSubscribe: "cost_per_total_subscribe"
        case .costPerTotalUnlockAchievement: "cost_per_total_unlock_achievement"
        case .costPerTotalViewContent: "cost_per_total_view_content"
        case .costPerUniqueAdImpressionEvent: "cost_per_unique_ad_impression_event"
        case .costPerUniqueCustomAppEvent: "cost_per_unique_custom_app_event"
        case .costPerUnlockAchievement: "cost_per_unlock_achievement"
        case .costPerUserRegistration: "cost_per_user_registration"
        case .costPerViewContent: "cost_per_view_content"
        case .costPerVtaAppInstall: "cost_per_vta_app_install"
        case .costPerVtaConversion: "cost_per_vta_conversion"
        case .costPerVtaPaymentsCompleted: "cost_per_vta_payments_completed"
        case .costPerVtaPurchase: "cost_per_vta_purchase"
        case .costPerVtaRegistration: "cost_per_vta_registration"
        case .costPerWebEventAddToCart: "cost_per_web_event_add_to_cart"
        case .costPreAdImpressionEvent: "cost_pre_ad_impression_event"
        case .costTotalAddPaymentInfo: "cost_total_add_payment_info"
        case .countdownStickerRecallClicks: "countdown_sticker_recall_clicks"
        case .cpc: "cpc"
        case .cpm: "cpm"
        case .createGamerole: "create_gamerole"
        case .createGameroleRate: "create_gamerole_rate"
        case .createGroup: "create_group"
        case .createGroupRate: "create_group_rate"
        case .ctaAppInstall: "cta_app_install"
        case .ctaConversion: "cta_conversion"
        case .ctaPurchase: "cta_purchase"
        case .ctaRegistration: "cta_registration"
        case .ctr: "ctr"
        case .customAppEventRate: "custom_app_event_rate"
        case .customAppEvents: "custom_app_events"
        case .customAppEventsValue: "custom_app_events_value"
        case .customPageEventRate: "custom_page_event_rate"
        case .customPageEvents: "custom_page_events"
        case .customPageEventsValue: "custom_page_events_value"
        case .customizedAdImpressionEventRate: "customized_ad_impression_event_rate"
        case .day7Retention: "day7_retention"
        case .day7RetentionRate: "day7_retention_rate"
        case .downloadStart: "download_start"
        case .downloadStartRate: "download_start_rate"
        case .duetClicks: "duet_clicks"
        case .engagedView: "engaged_view"
        case .engagedView15S: "engaged_view_15s"
        case .engagedViewThroughConversions: "engaged_view_through_conversions"
        case .engagementRate: "engagement_rate"
        case .engagements: "engagements"
        case .evtaAppInstall: "evta_app_install"
        case .evtaPaymentsCompleted: "evta_payments_completed"
        case .evtaPurchase: "evta_purchase"
        case .evtaRegistration: "evta_registration"
        case .follows: "follows"
        case .form: "form"
        case .formRate: "form_rate"
        case .grossImpressions: "gross_impressions"
        case .impressions: "impressions"
        case .inAppAdClick: "in_app_ad_click"
        case .inAppAdClickRate: "in_app_ad_click_rate"
        case .inAppAdImpr: "in_app_ad_impr"
        case .inAppAdImprRate: "in_app_ad_impr_rate"
        case .initiateCheckout: "initiate_checkout"
        case .initiateCheckoutRate: "initiate_checkout_rate"
        case .interactiveAddOnActivityClicks: "interactive_add_on_activity_clicks"
        case .interactiveAddOnDestinationClicks: "interactive_add_on_destination_clicks"
        case .interactiveAddOnImpressions: "interactive_add_on_impressions"
        case .interactiveAddOnOptionAClicks: "interactive_add_on_option_a_clicks"
        case .interactiveAddOnOptionBClicks: "interactive_add_on_option_b_clicks"
        case .ixAverageVideoPlay: "ix_average_video_play"
        case .ixButtonClickCount: "ix_button_click_count"
        case .ixButtonClickCountRate: "ix_button_click_count_rate"
        case .ixPageDurationAvg: "ix_page_duration_avg"
        case .ixPageViewCount: "ix_page_view_count"
        case .ixPageViewCountRate: "ix_page_view_count_rate"
        case .ixPageViewrateAvg: "ix_page_viewrate_avg"
        case .ixProductClickCount: "ix_product_click_count"
        case .ixProductClickCountRate: "ix_product_click_count_rate"
        case .ixVideoViews: "ix_video_views"
        case .ixVideoViewsP100: "ix_video_views_p100"
        case .ixVideoViewsP25: "ix_video_views_p25"
        case .ixVideoViewsP50: "ix_video_views_p50"
        case .ixVideoViewsP75: "ix_video_views_p75"
        case .joinGroup: "join_group"
        case .joinGroupRate: "join_group_rate"
        case .landingPageViewRate: "landing_page_view_rate"
        case .launchApp: "launch_app"
        case .launchAppRate: "launch_app_rate"
        case .likes: "likes"
        case .liveEffectiveViews: "live_effective_views"
        case .liveProductClicks: "live_product_clicks"
        case .liveViews: "live_views"
        case .loanApply: "loan_apply"
        case .loanApplyRate: "loan_apply_rate"
        case .loanCredit: "loan_credit"
        case .loanCreditRate: "loan_credit_rate"
        case .loanDisbursement: "loan_disbursement"
        case .loanDisbursementRate: "loan_disbursement_rate"
        case .login: "login"
        case .loginRate: "login_rate"
        case .materialPrimaryStatus: "material_primary_status"
        case .materialSecondStatusList: "material_second_status_list"
        case .messagingConversationRateInstantMessagingApp: "messaging_conversation_rate_instant_messaging_app"
        case .messagingConversationRateTiktokDirectMessage: "messaging_conversation_rate_tiktok_direct_message"
        case .messagingCostPerConversationInstantMessagingApp: "messaging_cost_per_conversation_instant_messaging_app"
        case .messagingCostPerConversationTiktokDirectMessage: "messaging_cost_per_conversation_tiktok_direct_message"
        case .messagingTotalConversationInstantMessagingApp: "messaging_total_conversation_instant_messaging_app"
        case .messagingTotalConversationTiktokDirectMessage: "messaging_total_conversation_tiktok_direct_message"
        case .nextDayOpen: "next_day_open"
        case .nextDayOpenRate: "next_day_open_rate"
        case .offlineAddPaymentInfoEventRate: "offline_add_payment_info_event_rate"
        case .offlineAddPaymentInfoEvents: "offline_add_payment_info_events"
        case .offlineAddPaymentInfoEventsValue: "offline_add_payment_info_events_value"
        case .offlineAddToCartEventRate: "offline_add_to_cart_event_rate"
        case .offlineAddToCartEvents: "offline_add_to_cart_events"
        case .offlineAddToCartEventsValue: "offline_add_to_cart_events_value"
        case .offlineAddToWishlistEventRate: "offline_add_to_wishlist_event_rate"
        case .offlineAddToWishlistEvents: "offline_add_to_wishlist_events"
        case .offlineAddToWishlistEventsValue: "offline_add_to_wishlist_events_value"
        case .offlineApplicationApproval: "offline_application_approval"
        case .offlineApplicationApprovalRate: "offline_application_approval_rate"
        case .offlineClickButtonEventRate: "offline_click_button_event_rate"
        case .offlineClickButtonEvents: "offline_click_button_events"
        case .offlineClickButtonEventsValue: "offline_click_button_events_value"
        case .offlineCompleteRegistrationEventRate: "offline_complete_registration_event_rate"
        case .offlineCompleteRegistrationEvents: "offline_complete_registration_events"
        case .offlineCompleteRegistrationEventsValue: "offline_complete_registration_events_value"
        case .offlineContactEventRate: "offline_contact_event_rate"
        case .offlineContactEvents: "offline_contact_events"
        case .offlineContactEventsValue: "offline_contact_events_value"
        case .offlineCostPerApplicationApproval: "offline_cost_per_application_approval"
        case .offlineCostPerCrmEvent: "offline_cost_per_crm_event"
        case .offlineCostPerCustomEvent: "offline_cost_per_custom_event"
        case .offlineCostPerCustomizeProduct: "offline_cost_per_customize_product"
        case .offlineCostPerFindLocation: "offline_cost_per_find_location"
        case .offlineCostPerPreferredLead: "offline_cost_per_preferred_lead"
        case .offlineCostPerSchedule: "offline_cost_per_schedule"
        case .offlineCostPerStartTrial: "offline_cost_per_start_trial"
        case .offlineCostPerSubmitApplication: "offline_cost_per_submit_application"
        case .offlineCrmEventRate: "offline_crm_event_rate"
        case .offlineCrmEventValue: "offline_crm_event_value"
        case .offlineCustomEventRate: "offline_custom_event_rate"
        case .offlineCustomizeProductRate: "offline_customize_product_rate"
        case .offlineDownloadEventRate: "offline_download_event_rate"
        case .offlineDownloadEvents: "offline_download_events"
        case .offlineDownloadEventsValue: "offline_download_events_value"
        case .offlineFindLocationRate: "offline_find_location_rate"
        case .offlineFormEventRate: "offline_form_event_rate"
        case .offlineFormEvents: "offline_form_events"
        case .offlineFormEventsValue: "offline_form_events_value"
        case .offlineInitiateCheckoutEventRate: "offline_initiate_checkout_event_rate"
        case .offlineInitiateCheckoutEvents: "offline_initiate_checkout_events"
        case .offlineInitiateCheckoutEventsValue: "offline_initiate_checkout_events_value"
        case .offlinePlaceOrderEventRate: "offline_place_order_event_rate"
        case .offlinePlaceOrderEvents: "offline_place_order_events"
        case .offlinePlaceOrderEventsValue: "offline_place_order_events_value"
        case .offlinePreferredLeadRate: "offline_preferred_lead_rate"
        case .offlinePreferredLeads: "offline_preferred_leads"
        case .offlineScheduleRate: "offline_schedule_rate"
        case .offlineSearchEventRate: "offline_search_event_rate"
        case .offlineSearchEvents: "offline_search_events"
        case .offlineSearchEventsValue: "offline_search_events_value"
        case .offlineShoppingEventRate: "offline_shopping_event_rate"
        case .offlineShoppingEvents: "offline_shopping_events"
        case .offlineShoppingEventsRoas: "offline_shopping_events_roas"
        case .offlineShoppingEventsValue: "offline_shopping_events_value"
        case .offlineStartTrialRate: "offline_start_trial_rate"
        case .offlineSubmitApplicationRate: "offline_submit_application_rate"
        case .offlineSubscribeEventRate: "offline_subscribe_event_rate"
        case .offlineSubscribeEvents: "offline_subscribe_events"
        case .offlineSubscribeEventsValue: "offline_subscribe_events_value"
        case .offlineTotalApplicationApprovalValue: "offline_total_application_approval_value"
        case .offlineTotalCrmEvents: "offline_total_crm_events"
        case .offlineTotalCustomEventValue: "offline_total_custom_event_value"
        case .offlineTotalCustomEvents: "offline_total_custom_events"
        case .offlineTotalCustomizeProduct: "offline_total_customize_product"
        case .offlineTotalCustomizeProductValue: "offline_total_customize_product_value"
        case .offlineTotalFindLocation: "offline_total_find_location"
        case .offlineTotalFindLocationValue: "offline_total_find_location_value"
        case .offlineTotalSchedule: "offline_total_schedule"
        case .offlineTotalScheduleValue: "offline_total_schedule_value"
        case .offlineTotalStartTrial: "offline_total_start_trial"
        case .offlineTotalStartTrialValue: "offline_total_start_trial_value"
        case .offlineTotalSubmitApplication: "offline_total_submit_application"
        case .offlineTotalSubmitApplicationValue: "offline_total_submit_application_value"
        case .offlineValuePerApplicationApproval: "offline_value_per_application_approval"
        case .offlineValuePerCrmEvent: "offline_value_per_crm_event"
        case .offlineValuePerCustomEvent: "offline_value_per_custom_event"
        case .offlineValuePerCustomizeProduct: "offline_value_per_customize_product"
        case .offlineValuePerFindLocation: "offline_value_per_find_location"
        case .offlineValuePerSchedule: "offline_value_per_schedule"
        case .offlineValuePerStartTrial: "offline_value_per_start_trial"
        case .offlineValuePerSubmitApplication: "offline_value_per_submit_application"
        case .offlineViewContentEventRate: "offline_view_content_event_rate"
        case .offlineViewContentEvents: "offline_view_content_events"
        case .offlineViewContentEventsValue: "offline_view_content_events_value"
        case .onWebAddToWishlist: "on_web_add_to_wishlist"
        case .onWebAddToWishlistPerClick: "on_web_add_to_wishlist_per_click"
        case .onWebOrder: "on_web_order"
        case .onWebOrderRate: "on_web_order_rate"
        case .onWebSubscribe: "on_web_subscribe"
        case .onWebSubscribePerClick: "on_web_subscribe_per_click"
        case .onlineConsult: "online_consult"
        case .onlineConsultRate: "online_consult_rate"
        case .onsiteActiveByConversionTime: "onsite_active_by_conversion_time"
        case .onsiteAdImpressionAdRevenueCalendarDay0: "onsite_ad_impression_ad_revenue_calendar_day0"
        case .onsiteAdImpressionAdRevenueCalendarDay13: "onsite_ad_impression_ad_revenue_calendar_day13"
        case .onsiteAdImpressionAdRevenueCalendarDay6: "onsite_ad_impression_ad_revenue_calendar_day6"
        case .onsiteAdImpressionAdRevenueDay0: "onsite_ad_impression_ad_revenue_day0"
        case .onsiteAdImpressionAdRevenueDay13: "onsite_ad_impression_ad_revenue_day13"
        case .onsiteAdImpressionAdRevenueDay6: "onsite_ad_impression_ad_revenue_day6"
        case .onsiteAdImpressionAdRevenueRoasCalendarDay0: "onsite_ad_impression_ad_revenue_roas_calendar_day0"
        case .onsiteAdImpressionAdRevenueRoasCalendarDay13: "onsite_ad_impression_ad_revenue_roas_calendar_day13"
        case .onsiteAdImpressionAdRevenueRoasCalendarDay6: "onsite_ad_impression_ad_revenue_roas_calendar_day6"
        case .onsiteAdImpressionAdRevenueRoasDay0: "onsite_ad_impression_ad_revenue_roas_day0"
        case .onsiteAdImpressionAdRevenueRoasDay13: "onsite_ad_impression_ad_revenue_roas_day13"
        case .onsiteAdImpressionAdRevenueRoasDay6: "onsite_ad_impression_ad_revenue_roas_day6"
        case .onsiteAdImpressionRate: "onsite_ad_impression_rate"
        case .onsiteAddBilling: "onsite_add_billing"
        case .onsiteAddBillingRate: "onsite_add_billing_rate"
        case .onsiteAddToCartRate: "onsite_add_to_cart_rate"
        case .onsiteAddToWishlist: "onsite_add_to_wishlist"
        case .onsiteAddToWishlistRate: "onsite_add_to_wishlist_rate"
        case .onsiteCheckoutInitiationRate: "onsite_checkout_initiation_rate"
        case .onsiteCostPerActive: "onsite_cost_per_active"
        case .onsiteCostPerActiveByConversionTime: "onsite_cost_per_active_by_conversion_time"
        case .onsiteCostPerAddToCart: "onsite_cost_per_add_to_cart"
        case .onsiteCostPerCheckoutInitiation: "onsite_cost_per_checkout_initiation"
        case .onsiteCostPerProductDetailsPageView: "onsite_cost_per_product_details_page_view"
        case .onsiteCostPerPurchase: "onsite_cost_per_purchase"
        case .onsiteCostPerTotalAdImpression: "onsite_cost_per_total_ad_impression"
        case .onsiteCostPerTotalLaunch: "onsite_cost_per_total_launch"
        case .onsiteCostPerTotalRegistration: "onsite_cost_per_total_registration"
        case .onsiteCostPerUniqueAdImpression: "onsite_cost_per_unique_ad_impression"
        case .onsiteCostPerUniqueLaunch: "onsite_cost_per_unique_launch"
        case .onsiteCostPerUniquePurchase: "onsite_cost_per_unique_purchase"
        case .onsiteCostPerUniqueRegistration: "onsite_cost_per_unique_registration"
        case .onsiteDestinationVisitRate: "onsite_destination_visit_rate"
        case .onsiteDestinationVisits: "onsite_destination_visits"
        case .onsiteDownloadStart: "onsite_download_start"
        case .onsiteDownloadStartRate: "onsite_download_start_rate"
        case .onsiteForm: "onsite_form"
        case .onsiteFormRate: "onsite_form_rate"
        case .onsiteInitiateCheckoutCount: "onsite_initiate_checkout_count"
        case .onsiteInitiateCheckoutCountRate: "onsite_initiate_checkout_count_rate"
        case .onsiteLaunchRate: "onsite_launch_rate"
        case .onsiteOnWebCart: "onsite_on_web_cart"
        case .onsiteOnWebCartRate: "onsite_on_web_cart_rate"
        case .onsiteOnWebDetail: "onsite_on_web_detail"
        case .onsiteOnWebDetailRate: "onsite_on_web_detail_rate"
        case .onsiteProductDetailsPageViewRate: "onsite_product_details_page_view_rate"
        case .onsitePurchaseRate: "onsite_purchase_rate"
        case .onsitePurchaseRoasCalendarDay0: "onsite_purchase_roas_calendar_day0"
        case .onsitePurchaseRoasCalendarDay13: "onsite_purchase_roas_calendar_day13"
        case .onsitePurchaseRoasCalendarDay6: "onsite_purchase_roas_calendar_day6"
        case .onsitePurchaseRoasDay0: "onsite_purchase_roas_day0"
        case .onsitePurchaseRoasDay13: "onsite_purchase_roas_day13"
        case .onsitePurchaseRoasDay6: "onsite_purchase_roas_day6"
        case .onsitePurchaseValueCalendarDay0: "onsite_purchase_value_calendar_day0"
        case .onsitePurchaseValueCalendarDay13: "onsite_purchase_value_calendar_day13"
        case .onsitePurchaseValueCalendarDay6: "onsite_purchase_value_calendar_day6"
        case .onsitePurchaseValueDay0: "onsite_purchase_value_day0"
        case .onsitePurchaseValueDay13: "onsite_purchase_value_day13"
        case .onsitePurchaseValueDay6: "onsite_purchase_value_day6"
        case .onsitePurchasesRoas: "onsite_purchases_roas"
        case .onsiteRegistrationRate: "onsite_registration_rate"
        case .onsiteShopping: "onsite_shopping"
        case .onsiteShoppingRate: "onsite_shopping_rate"
        case .onsiteShoppingRoas: "onsite_shopping_roas"
        case .onsiteTotalActive: "onsite_total_active"
        case .onsiteTotalAdImpression: "onsite_total_ad_impression"
        case .onsiteTotalAdImpressionValue: "onsite_total_ad_impression_value"
        case .onsiteTotalAddToCart: "onsite_total_add_to_cart"
        case .onsiteTotalAddToCartValue: "onsite_total_add_to_cart_value"
        case .onsiteTotalCheckoutInitiation: "onsite_total_checkout_initiation"
        case .onsiteTotalCheckoutInitiationValue: "onsite_total_checkout_initiation_value"
        case .onsiteTotalFilteredOutFormSubmission: "onsite_total_filtered_out_form_submission"
        case .onsiteTotalLaunch: "onsite_total_launch"
        case .onsiteTotalProductDetailsPageView: "onsite_total_product_details_page_view"
        case .onsiteTotalProductDetailsPageViewValue: "onsite_total_product_details_page_view_value"
        case .onsiteTotalPurchase: "onsite_total_purchase"
        case .onsiteTotalPurchaseValue: "onsite_total_purchase_value"
        case .onsiteTotalRegistration: "onsite_total_registration"
        case .onsiteUniqueAdImpression: "onsite_unique_ad_impression"
        case .onsiteUniqueLaunch: "onsite_unique_launch"
        case .onsiteUniquePurchase: "onsite_unique_purchase"
        case .onsiteUniqueRegistration: "onsite_unique_registration"
        case .onsiteValuePerAdImpressionValue: "onsite_value_per_ad_impression_value"
        case .onsiteValuePerAddToCart: "onsite_value_per_add_to_cart"
        case .onsiteValuePerCheckoutInitiation: "onsite_value_per_checkout_initiation"
        case .onsiteValuePerProductDetailsPageView: "onsite_value_per_product_details_page_view"
        case .onsiteValuePerPurchase: "onsite_value_per_purchase"
        case .operationStatus: "operation_status"
        case .pageContentViewEventRate: "page_content_view_event_rate"
        case .pageContentViewEvents: "page_content_view_events"
        case .pageEventSearch: "page_event_search"
        case .pageEventSearchRate: "page_event_search_rate"
        case .pageviewRate: "pageview_rate"
        case .paidEngagedView: "paid_engaged_view"
        case .paidEngagedView15S: "paid_engaged_view_15s"
        case .paidEngagementEngagedView: "paid_engagement_engaged_view"
        case .paidEngagementEngagedView15S: "paid_engagement_engaged_view_15s"
        case .playableDownloadButtonClickCount: "playable_download_button_click_count"
        case .playableFirstSceneViewCount: "playable_first_scene_view_count"
        case .playablePageViewCount: "playable_page_view_count"
        case .playableSecondSceneViewCount: "playable_second_scene_view_count"
        case .playableThirdSceneViewCount: "playable_third_scene_view_count"
        case .productClicks: "product_clicks"
        case .productCta: "product_cta"
        case .productImpressions: "product_impressions"
        case .profileVisits: "profile_visits"
        case .profileVisitsRate: "profile_visits_rate"
        case .purchase: "purchase"
        case .purchaseRate: "purchase_rate"
        case .ratings: "ratings"
        case .ratingsRate: "ratings_rate"
        case .realTimeAppInstall: "real_time_app_install"
        case .realTimeAppInstallCost: "real_time_app_install_cost"
        case .realTimeConversion: "real_time_conversion"
        case .realTimeConversionRateV2: "real_time_conversion_rate_v2"
        case .realTimeCostPerConversion: "real_time_cost_per_conversion"
        case .registration: "registration"
        case .registrationRate: "registration_rate"
        case .salesLead: "sales_lead"
        case .salesLeadRate: "sales_lead_rate"
        case .search: "search"
        case .searchRate: "search_rate"
        case .shares: "shares"
        case .shopGrossRevenueByOrderSubmission: "shop_gross_revenue_by_order_submission"
        case .shopTotalItemsPurchased: "shop_total_items_purchased"
        case .shopTotalPurchaseByOrderSubmission: "shop_total_purchase_by_order_submission"
        case .singleImageCtr: "single_image_ctr"
        case .singleImageImpressionRate: "single_image_impression_rate"
        case .singleImageImpressions: "single_image_impressions"
        case .skanAchieveLevel: "skan_achieve_level"
        case .skanAchieveLevelRate: "skan_achieve_level_rate"
        case .skanAddPaymentInfo: "skan_add_payment_info"
        case .skanAddPaymentInfoRate: "skan_add_payment_info_rate"
        case .skanAddToCart: "skan_add_to_cart"
        case .skanAddToCartRate: "skan_add_to_cart_rate"
        case .skanAddToWishlist: "skan_add_to_wishlist"
        case .skanAddToWishlistRate: "skan_add_to_wishlist_rate"
        case .skanAppInstall: "skan_app_install"
        case .skanAppInstallWithheld: "skan_app_install_withheld"
        case .skanCheckout: "skan_checkout"
        case .skanCheckoutRate: "skan_checkout_rate"
        case .skanCompleteTutorial: "skan_complete_tutorial"
        case .skanCompleteTutorialRate: "skan_complete_tutorial_rate"
        case .skanConversion: "skan_conversion"
        case .skanConversionRateV2: "skan_conversion_rate_v2"
        case .skanCostPerAchieveLevel: "skan_cost_per_achieve_level"
        case .skanCostPerAddPaymentInfo: "skan_cost_per_add_payment_info"
        case .skanCostPerAddToCart: "skan_cost_per_add_to_cart"
        case .skanCostPerAddToWishlist: "skan_cost_per_add_to_wishlist"
        case .skanCostPerAppInstall: "skan_cost_per_app_install"
        case .skanCostPerCheckout: "skan_cost_per_checkout"
        case .skanCostPerCompleteTutorial: "skan_cost_per_complete_tutorial"
        case .skanCostPerConversion: "skan_cost_per_conversion"
        case .skanCostPerCreateGamerole: "skan_cost_per_create_gamerole"
        case .skanCostPerCreateGroup: "skan_cost_per_create_group"
        case .skanCostPerCtaAppInstall: "skan_cost_per_cta_app_install"
        case .skanCostPerCtaConversion: "skan_cost_per_cta_conversion"
        case .skanCostPerCtaPurchase: "skan_cost_per_cta_purchase"
        case .skanCostPerCtaRegistration: "skan_cost_per_cta_registration"
        case .skanCostPerInAppAdClick: "skan_cost_per_in_app_ad_click"
        case .skanCostPerInAppAdImpr: "skan_cost_per_in_app_ad_impr"
        case .skanCostPerJoinGroup: "skan_cost_per_join_group"
        case .skanCostPerLaunchApp: "skan_cost_per_launch_app"
        case .skanCostPerLoanApply: "skan_cost_per_loan_apply"
        case .skanCostPerLoanCredit: "skan_cost_per_loan_credit"
        case .skanCostPerLoanDisbursement: "skan_cost_per_loan_disbursement"
        case .skanCostPerLogin: "skan_cost_per_login"
        case .skanCostPerPurchase: "skan_cost_per_purchase"
        case .skanCostPerRatings: "skan_cost_per_ratings"
        case .skanCostPerRegistration: "skan_cost_per_registration"
        case .skanCostPerResult: "skan_cost_per_result"
        case .skanCostPerSalesLead: "skan_cost_per_sales_lead"
        case .skanCostPerSearch: "skan_cost_per_search"
        case .skanCostPerSpendCredits: "skan_cost_per_spend_credits"
        case .skanCostPerStartTrial: "skan_cost_per_start_trial"
        case .skanCostPerSubscribe: "skan_cost_per_subscribe"
        case .skanCostPerTotalAchieveLevel: "skan_cost_per_total_achieve_level"
        case .skanCostPerTotalAddToCart: "skan_cost_per_total_add_to_cart"
        case .skanCostPerTotalAddToWishlist: "skan_cost_per_total_add_to_wishlist"
        case .skanCostPerTotalCheckout: "skan_cost_per_total_checkout"
        case .skanCostPerTotalCompleteTutorial: "skan_cost_per_total_complete_tutorial"
        case .skanCostPerTotalCreateGamerole: "skan_cost_per_total_create_gamerole"
        case .skanCostPerTotalCreateGroup: "skan_cost_per_total_create_group"
        case .skanCostPerTotalInAppAdClick: "skan_cost_per_total_in_app_ad_click"
        case .skanCostPerTotalInAppAdImpr: "skan_cost_per_total_in_app_ad_impr"
        case .skanCostPerTotalJoinGroup: "skan_cost_per_total_join_group"
        case .skanCostPerTotalLaunchApp: "skan_cost_per_total_launch_app"
        case .skanCostPerTotalLoanApply: "skan_cost_per_total_loan_apply"
        case .skanCostPerTotalLoanCredit: "skan_cost_per_total_loan_credit"
        case .skanCostPerTotalLoanDisbursement: "skan_cost_per_total_loan_disbursement"
        case .skanCostPerTotalLogin: "skan_cost_per_total_login"
        case .skanCostPerTotalPurchase: "skan_cost_per_total_purchase"
        case .skanCostPerTotalRatings: "skan_cost_per_total_ratings"
        case .skanCostPerTotalRegistration: "skan_cost_per_total_registration"
        case .skanCostPerTotalSalesLead: "skan_cost_per_total_sales_lead"
        case .skanCostPerTotalSearch: "skan_cost_per_total_search"
        case .skanCostPerTotalSpendCredits: "skan_cost_per_total_spend_credits"
        case .skanCostPerTotalStartTrial: "skan_cost_per_total_start_trial"
        case .skanCostPerTotalSubscribe: "skan_cost_per_total_subscribe"
        case .skanCostPerTotalUnlockAchievement: "skan_cost_per_total_unlock_achievement"
        case .skanCostPerTotalViewContent: "skan_cost_per_total_view_content"
        case .skanCostPerUnlockAchievement: "skan_cost_per_unlock_achievement"
        case .skanCostPerViewContent: "skan_cost_per_view_content"
        case .skanCostPerVtaAppInstall: "skan_cost_per_vta_app_install"
        case .skanCostPerVtaConversion: "skan_cost_per_vta_conversion"
        case .skanCostPerVtaPurchase: "skan_cost_per_vta_purchase"
        case .skanCostPerVtaRegistration: "skan_cost_per_vta_registration"
        case .skanCostTotalAddPaymentInfo: "skan_cost_total_add_payment_info"
        case .skanCreateGamerole: "skan_create_gamerole"
        case .skanCreateGameroleRate: "skan_create_gamerole_rate"
        case .skanCreateGroup: "skan_create_group"
        case .skanCreateGroupRate: "skan_create_group_rate"
        case .skanCtaAppInstall: "skan_cta_app_install"
        case .skanCtaConversion: "skan_cta_conversion"
        case .skanCtaPurchase: "skan_cta_purchase"
        case .skanCtaRegistration: "skan_cta_registration"
        case .skanInAppAdClick: "skan_in_app_ad_click"
        case .skanInAppAdClickRate: "skan_in_app_ad_click_rate"
        case .skanInAppAdImpr: "skan_in_app_ad_impr"
        case .skanInAppAdImprRate: "skan_in_app_ad_impr_rate"
        case .skanJoinGroup: "skan_join_group"
        case .skanJoinGroupRate: "skan_join_group_rate"
        case .skanLaunchApp: "skan_launch_app"
        case .skanLaunchAppRate: "skan_launch_app_rate"
        case .skanLoanApply: "skan_loan_apply"
        case .skanLoanApplyRate: "skan_loan_apply_rate"
        case .skanLoanCredit: "skan_loan_credit"
        case .skanLoanCreditRate: "skan_loan_credit_rate"
        case .skanLoanDisbursement: "skan_loan_disbursement"
        case .skanLoanDisbursementRate: "skan_loan_disbursement_rate"
        case .skanLogin: "skan_login"
        case .skanLoginRate: "skan_login_rate"
        case .skanPurchase: "skan_purchase"
        case .skanPurchaseRate: "skan_purchase_rate"
        case .skanRatings: "skan_ratings"
        case .skanRatingsRate: "skan_ratings_rate"
        case .skanRegistration: "skan_registration"
        case .skanRegistrationRate: "skan_registration_rate"
        case .skanResult: "skan_result"
        case .skanResultRate: "skan_result_rate"
        case .skanSalesLead: "skan_sales_lead"
        case .skanSalesLeadRate: "skan_sales_lead_rate"
        case .skanSearch: "skan_search"
        case .skanSearchRate: "skan_search_rate"
        case .skanSpendCredits: "skan_spend_credits"
        case .skanSpendCreditsRate: "skan_spend_credits_rate"
        case .skanStartTrial: "skan_start_trial"
        case .skanStartTrialRate: "skan_start_trial_rate"
        case .skanSubscribe: "skan_subscribe"
        case .skanSubscribeRate: "skan_subscribe_rate"
        case .skanTotalAchieveLevel: "skan_total_achieve_level"
        case .skanTotalAchieveLevelValue: "skan_total_achieve_level_value"
        case .skanTotalAddPaymentInfo: "skan_total_add_payment_info"
        case .skanTotalAddToCart: "skan_total_add_to_cart"
        case .skanTotalAddToCartValue: "skan_total_add_to_cart_value"
        case .skanTotalAddToWishlist: "skan_total_add_to_wishlist"
        case .skanTotalAddToWishlistValue: "skan_total_add_to_wishlist_value"
        case .skanTotalCheckout: "skan_total_checkout"
        case .skanTotalCheckoutValue: "skan_total_checkout_value"
        case .skanTotalCompleteTutorial: "skan_total_complete_tutorial"
        case .skanTotalCompleteTutorialValue: "skan_total_complete_tutorial_value"
        case .skanTotalCreateGamerole: "skan_total_create_gamerole"
        case .skanTotalCreateGameroleValue: "skan_total_create_gamerole_value"
        case .skanTotalCreateGroup: "skan_total_create_group"
        case .skanTotalCreateGroupValue: "skan_total_create_group_value"
        case .skanTotalInAppAdClick: "skan_total_in_app_ad_click"
        case .skanTotalInAppAdClickValue: "skan_total_in_app_ad_click_value"
        case .skanTotalInAppAdImpr: "skan_total_in_app_ad_impr"
        case .skanTotalInAppAdImprValue: "skan_total_in_app_ad_impr_value"
        case .skanTotalJoinGroup: "skan_total_join_group"
        case .skanTotalJoinGroupValue: "skan_total_join_group_value"
        case .skanTotalLaunchApp: "skan_total_launch_app"
        case .skanTotalLoanApply: "skan_total_loan_apply"
        case .skanTotalLoanCredit: "skan_total_loan_credit"
        case .skanTotalLoanDisbursement: "skan_total_loan_disbursement"
        case .skanTotalLogin: "skan_total_login"
        case .skanTotalPurchase: "skan_total_purchase"
        case .skanTotalPurchaseValue: "skan_total_purchase_value"
        case .skanTotalRatings: "skan_total_ratings"
        case .skanTotalRatingsValue: "skan_total_ratings_value"
        case .skanTotalRegistration: "skan_total_registration"
        case .skanTotalRepetitiveActivePayRoas: "skan_total_repetitive_active_pay_roas"
        case .skanTotalSalesLead: "skan_total_sales_lead"
        case .skanTotalSalesLeadValue: "skan_total_sales_lead_value"
        case .skanTotalSearch: "skan_total_search"
        case .skanTotalSpendCredits: "skan_total_spend_credits"
        case .skanTotalSpendCreditsValue: "skan_total_spend_credits_value"
        case .skanTotalStartTrial: "skan_total_start_trial"
        case .skanTotalSubscribe: "skan_total_subscribe"
        case .skanTotalSubscribeValue: "skan_total_subscribe_value"
        case .skanTotalUnlockAchievement: "skan_total_unlock_achievement"
        case .skanTotalUnlockAchievementValue: "skan_total_unlock_achievement_value"
        case .skanTotalViewContent: "skan_total_view_content"
        case .skanTotalViewContentValue: "skan_total_view_content_value"
        case .skanUnlockAchievement: "skan_unlock_achievement"
        case .skanUnlockAchievementRate: "skan_unlock_achievement_rate"
        case .skanViewContent: "skan_view_content"
        case .skanViewContentRate: "skan_view_content_rate"
        case .skanVtaAppInstall: "skan_vta_app_install"
        case .skanVtaConversion: "skan_vta_conversion"
        case .skanVtaPurchase: "skan_vta_purchase"
        case .skanVtaRegistration: "skan_vta_registration"
        case .soundUsageClicks: "sound_usage_clicks"
        case .spend: "spend"
        case .spendCredits: "spend_credits"
        case .spendCreditsRate: "spend_credits_rate"
        case .startTrial: "start_trial"
        case .startTrialRate: "start_trial_rate"
        case .stitchClicks: "stitch_clicks"
        case .subscribe: "subscribe"
        case .subscribeRate: "subscribe_rate"
        case .totalAchieveLevel: "total_achieve_level"
        case .totalAchieveLevelValue: "total_achieve_level_value"
        case .totalActivePayRoas: "total_active_pay_roas"
        case .totalAdImpressionEventsValue: "total_ad_impression_events_value"
        case .totalAdImpressionRoas: "total_ad_impression_roas"
        case .totalAddBillingValue: "total_add_billing_value"
        case .totalAddPaymentInfo: "total_add_payment_info"
        case .totalAddToWishlist: "total_add_to_wishlist"
        case .totalAddToWishlistValue: "total_add_to_wishlist_value"
        case .totalAppEventAddToCart: "total_app_event_add_to_cart"
        case .totalAppEventAddToCartValue: "total_app_event_add_to_cart_value"
        case .totalButtonClickValue: "total_button_click_value"
        case .totalCheckout: "total_checkout"
        case .totalCheckoutValue: "total_checkout_value"
        case .totalCompletePaymentRate: "total_complete_payment_rate"
        case .totalCompleteTutorial: "total_complete_tutorial"
        case .totalCompleteTutorialValue: "total_complete_tutorial_value"
        case .totalCreateGamerole: "total_create_gamerole"
        case .totalCreateGameroleValue: "total_create_gamerole_value"
        case .totalCreateGroup: "total_create_group"
        case .totalCreateGroupValue: "total_create_group_value"
        case .totalDay7Retention: "total_day7_retention"
        case .totalDay7RetentionValue: "total_day7_retention_value"
        case .totalDownloadStartValue: "total_download_start_value"
        case .totalFormValue: "total_form_value"
        case .totalInAppAdClick: "total_in_app_ad_click"
        case .totalInAppAdClickValue: "total_in_app_ad_click_value"
        case .totalInAppAdImpr: "total_in_app_ad_impr"
        case .totalInAppAdImprValue: "total_in_app_ad_impr_value"
        case .totalInitiateCheckoutValue: "total_initiate_checkout_value"
        case .totalJoinGroup: "total_join_group"
        case .totalJoinGroupValue: "total_join_group_value"
        case .totalLandingPageView: "total_landing_page_view"
        case .totalLaunchApp: "total_launch_app"
        case .totalLoanApply: "total_loan_apply"
        case .totalLoanCredit: "total_loan_credit"
        case .totalLoanDisbursement: "total_loan_disbursement"
        case .totalLogin: "total_login"
        case .totalNextDayOpen: "total_next_day_open"
        case .totalOnWebAddToWishlistValue: "total_on_web_add_to_wishlist_value"
        case .totalOnWebOrderValue: "total_on_web_order_value"
        case .totalOnWebSubscribeValue: "total_on_web_subscribe_value"
        case .totalOnlineConsultValue: "total_online_consult_value"
        case .totalOnsiteAddBillingValue: "total_onsite_add_billing_value"
        case .totalOnsiteAddToWishlistValue: "total_onsite_add_to_wishlist_value"
        case .totalOnsiteFormValue: "total_onsite_form_value"
        case .totalOnsiteInitiateCheckoutCountValue: "total_onsite_initiate_checkout_count_value"
        case .totalOnsiteOnWebCartValue: "total_onsite_on_web_cart_value"
        case .totalOnsiteOnWebDetailValue: "total_onsite_on_web_detail_value"
        case .totalOnsiteShoppingValue: "total_onsite_shopping_value"
        case .totalPageEventSearchValue: "total_page_event_search_value"
        case .totalPageViewContentEventsValue: "total_page_view_content_events_value"
        case .totalPageview: "total_pageview"
        case .totalPurchase: "total_purchase"
        case .totalPurchaseRoasDay0: "total_purchase_roas_day0"
        case .totalPurchaseRoasDay2: "total_purchase_roas_day2"
        case .totalPurchaseRoasDay6: "total_purchase_roas_day6"
        case .totalPurchaseValue: "total_purchase_value"
        case .totalPurchaseValueDay0: "total_purchase_value_day0"
        case .totalPurchaseValueDay2: "total_purchase_value_day2"
        case .totalPurchaseValueDay6: "total_purchase_value_day6"
        case .totalRatings: "total_ratings"
        case .totalRatingsValue: "total_ratings_value"
        case .totalRegistration: "total_registration"
        case .totalSalesLead: "total_sales_lead"
        case .totalSalesLeadValue: "total_sales_lead_value"
        case .totalSearch: "total_search"
        case .totalSpendCredits: "total_spend_credits"
        case .totalSpendCreditsValue: "total_spend_credits_value"
        case .totalStartTrial: "total_start_trial"
        case .totalSubscribe: "total_subscribe"
        case .totalSubscribeValue: "total_subscribe_value"
        case .totalUnlockAchievement: "total_unlock_achievement"
        case .totalUnlockAchievementValue: "total_unlock_achievement_value"
        case .totalUserRegistrationValue: "total_user_registration_value"
        case .totalValuePerPageview: "total_value_per_pageview"
        case .totalViewContent: "total_view_content"
        case .totalViewContentValue: "total_view_content_value"
        case .totalWebEventAddToCartValue: "total_web_event_add_to_cart_value"
        case .ttPlaylistVisit: "tt_playlist_visit"
        case .ttPlaylistVisitRate: "tt_playlist_visit_rate"
        case .uniqueAdImpressionEvents: "unique_ad_impression_events"
        case .uniqueCustomAppEvents: "unique_custom_app_events"
        case .unlockAchievement: "unlock_achievement"
        case .unlockAchievementRate: "unlock_achievement_rate"
        case .userRegistration: "user_registration"
        case .userRegistrationRate: "user_registration_rate"
        case .valuePerAdImpressionEvent: "value_per_ad_impression_event"
        case .valuePerAddBilling: "value_per_add_billing"
        case .valuePerButtonClick: "value_per_button_click"
        case .valuePerCheckout: "value_per_checkout"
        case .valuePerCompletePayment: "value_per_complete_payment"
        case .valuePerCustomAppEvent: "value_per_custom_app_event"
        case .valuePerCustomPageEvent: "value_per_custom_page_event"
        case .valuePerDownloadStart: "value_per_download_start"
        case .valuePerForm: "value_per_form"
        case .valuePerInitiateCheckout: "value_per_initiate_checkout"
        case .valuePerOfflineAddPaymentInfoEvent: "value_per_offline_add_payment_info_event"
        case .valuePerOfflineAddToCartEvent: "value_per_offline_add_to_cart_event"
        case .valuePerOfflineAddToWishlistEvent: "value_per_offline_add_to_wishlist_event"
        case .valuePerOfflineClickButtonEvent: "value_per_offline_click_button_event"
        case .valuePerOfflineCompleteRegistrationEvent: "value_per_offline_complete_registration_event"
        case .valuePerOfflineContactEvent: "value_per_offline_contact_event"
        case .valuePerOfflineDownloadEvent: "value_per_offline_download_event"
        case .valuePerOfflineFormEvent: "value_per_offline_form_event"
        case .valuePerOfflineInitiateCheckoutEvent: "value_per_offline_initiate_checkout_event"
        case .valuePerOfflinePlaceOrderEvent: "value_per_offline_place_order_event"
        case .valuePerOfflineSearchEvent: "value_per_offline_search_event"
        case .valuePerOfflineShoppingEvent: "value_per_offline_shopping_event"
        case .valuePerOfflineSubscribeEvent: "value_per_offline_subscribe_event"
        case .valuePerOfflineViewContentEvent: "value_per_offline_view_content_event"
        case .valuePerOnWebAddToWishlist: "value_per_on_web_add_to_wishlist"
        case .valuePerOnWebOrder: "value_per_on_web_order"
        case .valuePerOnWebSubscribe: "value_per_on_web_subscribe"
        case .valuePerOnlineConsult: "value_per_online_consult"
        case .valuePerOnsiteAddBilling: "value_per_onsite_add_billing"
        case .valuePerOnsiteAddToWishlist: "value_per_onsite_add_to_wishlist"
        case .valuePerOnsiteForm: "value_per_onsite_form"
        case .valuePerOnsiteInitiateCheckoutCount: "value_per_onsite_initiate_checkout_count"
        case .valuePerOnsiteOnWebCart: "value_per_onsite_on_web_cart"
        case .valuePerOnsiteOnWebDetail: "value_per_onsite_on_web_detail"
        case .valuePerOnsiteShopping: "value_per_onsite_shopping"
        case .valuePerPageContentViewEvent: "value_per_page_content_view_event"
        case .valuePerPageEventSearch: "value_per_page_event_search"
        case .valuePerTotalAchieveLevel: "value_per_total_achieve_level"
        case .valuePerTotalAddToWishlist: "value_per_total_add_to_wishlist"
        case .valuePerTotalAppEventAddToCart: "value_per_total_app_event_add_to_cart"
        case .valuePerTotalCompleteTutorial: "value_per_total_complete_tutorial"
        case .valuePerTotalCreateGamerole: "value_per_total_create_gamerole"
        case .valuePerTotalCreateGroup: "value_per_total_create_group"
        case .valuePerTotalDay7Retention: "value_per_total_day7_retention"
        case .valuePerTotalInAppAdClick: "value_per_total_in_app_ad_click"
        case .valuePerTotalInAppAdImpr: "value_per_total_in_app_ad_impr"
        case .valuePerTotalJoinGroup: "value_per_total_join_group"
        case .valuePerTotalPurchase: "value_per_total_purchase"
        case .valuePerTotalRatings: "value_per_total_ratings"
        case .valuePerTotalSalesLead: "value_per_total_sales_lead"
        case .valuePerTotalSpendCredits: "value_per_total_spend_credits"
        case .valuePerTotalSubscribe: "value_per_total_subscribe"
        case .valuePerTotalUnlockAchievement: "value_per_total_unlock_achievement"
        case .valuePerTotalViewContent: "value_per_total_view_content"
        case .valuePerUserRegistration: "value_per_user_registration"
        case .valuePerWebEventAddToCart: "value_per_web_event_add_to_cart"
        case .videoPlayActions: "video_play_actions"
        case .videoViewsP100: "video_views_p100"
        case .videoViewsP25: "video_views_p25"
        case .videoViewsP50: "video_views_p50"
        case .videoViewsP75: "video_views_p75"
        case .videoWatched2S: "video_watched_2s"
        case .videoWatched6S: "video_watched_6s"
        case .viewContent: "view_content"
        case .viewContentRate: "view_content_rate"
        case .vtaAppInstall: "vta_app_install"
        case .vtaCompletePayment: "vta_complete_payment"
        case .vtaCompletePaymentRoas: "vta_complete_payment_roas"
        case .vtaCompletePaymentValue: "vta_complete_payment_value"
        case .vtaConversion: "vta_conversion"
        case .vtaPurchase: "vta_purchase"
        case .vtaRegistration: "vta_registration"
        case .webEventAddToCart: "web_event_add_to_cart"
        case .webEventAddToCartRate: "web_event_add_to_cart_rate"
        case .websiteApplicationApproval: "website_application_approval"
        case .websiteApplicationApprovalRate: "website_application_approval_rate"
        case .websiteCostPerApplicationApproval: "website_cost_per_application_approval"
        case .websiteCostPerCtaPurchase: "website_cost_per_cta_purchase"
        case .websiteCostPerCustomizeProduct: "website_cost_per_customize_product"
        case .websiteCostPerEngagedSession: "website_cost_per_engaged_session"
        case .websiteCostPerFindLocation: "website_cost_per_find_location"
        case .websiteCostPerSchedule: "website_cost_per_schedule"
        case .websiteCostPerStartTrial: "website_cost_per_start_trial"
        case .websiteCostPerSubmitApplication: "website_cost_per_submit_application"
        case .websiteCtaPurchase: "website_cta_purchase"
        case .websiteCtaPurchaseRoas: "website_cta_purchase_roas"
        case .websiteCtaPurchaseValue: "website_cta_purchase_value"
        case .websiteCustomizeProductRate: "website_customize_product_rate"
        case .websiteEngagedSessionRate: "website_engaged_session_rate"
        case .websiteFindLocationRate: "website_find_location_rate"
        case .websiteScheduleRate: "website_schedule_rate"
        case .websiteStartTrialRate: "website_start_trial_rate"
        case .websiteSubmitApplicationRate: "website_submit_application_rate"
        case .websiteTotalApplicationApprovalValue: "website_total_application_approval_value"
        case .websiteTotalCustomizeProduct: "website_total_customize_product"
        case .websiteTotalCustomizeProductValue: "website_total_customize_product_value"
        case .websiteTotalEngagedSession: "website_total_engaged_session"
        case .websiteTotalFindLocation: "website_total_find_location"
        case .websiteTotalFindLocationValue: "website_total_find_location_value"
        case .websiteTotalSchedule: "website_total_schedule"
        case .websiteTotalScheduleValue: "website_total_schedule_value"
        case .websiteTotalStartTrial: "website_total_start_trial"
        case .websiteTotalStartTrialValue: "website_total_start_trial_value"
        case .websiteTotalSubmitApplication: "website_total_submit_application"
        case .websiteTotalSubmitApplicationValue: "website_total_submit_application_value"
        case .websiteValuePerApplicationApproval: "website_value_per_application_approval"
        case .websiteValuePerCustomizeProduct: "website_value_per_customize_product"
        case .websiteValuePerFindLocation: "website_value_per_find_location"
        case .websiteValuePerSchedule: "website_value_per_schedule"
        case .websiteValuePerStartTrial: "website_value_per_start_trial"
        case .websiteValuePerSubmitApplication: "website_value_per_submit_application"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Filtering.MainMaterialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAROUSEL_NON_SPARK_ADS": .carouselNonSparkAds
            case "CAROUSEL_SPARK_ADS": .carouselSparkAds
            case "CATALOG_CAROUSEL": .catalogCarousel
            case "CATALOG_MULTI_SHOW": .catalogMultiShow
            case "CATALOG_VIDEO": .catalogVideo
            case "CATALOG_VIDEO_TEMPLATE": .catalogVideoTemplate
            case "SINGLE_IMAGE_NON_SPARK_ADS": .singleImageNonSparkAds
            case "VIDEO_NON_SPARK_ADS": .videoNonSparkAds
            case "VIDEO_SPARK_ADS": .videoSparkAds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carouselNonSparkAds: "CAROUSEL_NON_SPARK_ADS"
        case .carouselSparkAds: "CAROUSEL_SPARK_ADS"
        case .catalogCarousel: "CATALOG_CAROUSEL"
        case .catalogMultiShow: "CATALOG_MULTI_SHOW"
        case .catalogVideo: "CATALOG_VIDEO"
        case .catalogVideoTemplate: "CATALOG_VIDEO_TEMPLATE"
        case .singleImageNonSparkAds: "SINGLE_IMAGE_NON_SPARK_ADS"
        case .videoNonSparkAds: "VIDEO_NON_SPARK_ADS"
        case .videoSparkAds: "VIDEO_SPARK_ADS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Filtering {
    public enum MainMaterialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carouselNonSparkAds
        case carouselSparkAds
        case catalogCarousel
        case catalogMultiShow
        case catalogVideo
        case catalogVideoTemplate
        case singleImageNonSparkAds
        case videoNonSparkAds
        case videoSparkAds
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.SortField {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.SortType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery {
    public enum Dimensions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adTextEntityId
        case adgroupId
        case advertiserId
        case callToActionEntityId
        case campaignId
        case interactiveAddOnEntityId
        case mainMaterialId
        case smartPlusAdId
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery {
    public enum Metrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achieveLevel
        case achieveLevelRate
        case adImpressionAdRevenueDay0
        case adImpressionAdRevenueDay2
        case adImpressionAdRevenueRoasDay0
        case adImpressionAdRevenueRoasDay2
        case adImpressionAdRevenueRoasDay6
        case adMaterialId
        case addBilling
        case addBillingRate
        case addPaymentInfo
        case addPaymentInfoRate
        case addToWishlist
        case addToWishlistRate
        case adsImpressionEvents
        case anchorClickRate
        case anchorClicks
        case appEventAddToCart
        case appEventAddToCartRate
        case appInstall
        case averageVideoPlay
        case avgValuePerPageview
        case buttonClick
        case buttonClickRate
        case checkout
        case checkoutRate
        case clicks
        case clicksOnHashtagChallenge
        case clicksOnMusicDisc
        case comments
        case completePayment
        case completePaymentRate
        case completePaymentRoas
        case completeTutorial
        case completeTutorialRate
        case conversion
        case conversionRateV2
        case costPerAchieveLevel
        case costPerAddBilling
        case costPerAddPaymentInfo
        case costPerAddToWishlist
        case costPerAppEventAddToCart
        case costPerAppInstall
        case costPerButtonClick
        case costPerCheckout
        case costPerCompletePayment
        case costPerCompleteTutorial
        case costPerConversion
        case costPerCreateGamerole
        case costPerCreateGroup
        case costPerCtaAppInstall
        case costPerCtaConversion
        case costPerCtaPurchase
        case costPerCtaRegistration
        case costPerCustomAppEvent
        case costPerCustomPageEvent
        case costPerDay7Retention
        case costPerDownloadStart
        case costPerEngagedViewThroughConversion
        case costPerEvtaAppInstall
        case costPerEvtaPaymentsCompleted
        case costPerEvtaPurchase
        case costPerEvtaRegistration
        case costPerForm
        case costPerInAppAdClick
        case costPerInAppAdImpr
        case costPerInitiateCheckout
        case costPerIxButtonClickCount
        case costPerIxPageViewCount
        case costPerIxProductClickCount
        case costPerJoinGroup
        case costPerLandingPageView
        case costPerLaunchApp
        case costPerLoanApply
        case costPerLoanCredit
        case costPerLoanDisbursement
        case costPerLogin
        case costPerNextDayOpen
        case costPerOfflineAddPaymentInfoEvent
        case costPerOfflineAddToCartEvent
        case costPerOfflineAddToWishlistEvent
        case costPerOfflineClickButtonEvent
        case costPerOfflineCompleteRegistrationEvent
        case costPerOfflineContactEvent
        case costPerOfflineDownloadEvent
        case costPerOfflineFormEvent
        case costPerOfflineInitiateCheckoutEvent
        case costPerOfflinePlaceOrderEvent
        case costPerOfflineSearchEvent
        case costPerOfflineShoppingEvent
        case costPerOfflineSubscribeEvent
        case costPerOfflineViewContentEvent
        case costPerOnWebAddToWishlist
        case costPerOnWebOrder
        case costPerOnWebSubscribe
        case costPerOnlineConsult
        case costPerOnsiteAddBilling
        case costPerOnsiteAddToWishlist
        case costPerOnsiteDestinationVisit
        case costPerOnsiteDownloadStart
        case costPerOnsiteForm
        case costPerOnsiteInitiateCheckoutCount
        case costPerOnsiteOnWebCart
        case costPerOnsiteOnWebDetail
        case costPerOnsiteShopping
        case costPerPageContentViewEvent
        case costPerPageEventSearch
        case costPerPageview
        case costPerPurchase
        case costPerRatings
        case costPerRegistration
        case costPerSalesLead
        case costPerSearch
        case costPerSpendCredits
        case costPerStartTrial
        case costPerSubscribe
        case costPerTotalAchieveLevel
        case costPerTotalAddToWishlist
        case costPerTotalAppEventAddToCart
        case costPerTotalCheckout
        case costPerTotalCompleteTutorial
        case costPerTotalCreateGamerole
        case costPerTotalCreateGroup
        case costPerTotalDay7Retention
        case costPerTotalInAppAdClick
        case costPerTotalInAppAdImpr
        case costPerTotalJoinGroup
        case costPerTotalLaunchApp
        case costPerTotalLoanApply
        case costPerTotalLoanCredit
        case costPerTotalLoanDisbursement
        case costPerTotalLogin
        case costPerTotalNextDayOpen
        case costPerTotalPurchase
        case costPerTotalRatings
        case costPerTotalRegistration
        case costPerTotalSalesLead
        case costPerTotalSearch
        case costPerTotalSpendCredits
        case costPerTotalStartTrial
        case costPerTotalSubscribe
        case costPerTotalUnlockAchievement
        case costPerTotalViewContent
        case costPerUniqueAdImpressionEvent
        case costPerUniqueCustomAppEvent
        case costPerUnlockAchievement
        case costPerUserRegistration
        case costPerViewContent
        case costPerVtaAppInstall
        case costPerVtaConversion
        case costPerVtaPaymentsCompleted
        case costPerVtaPurchase
        case costPerVtaRegistration
        case costPerWebEventAddToCart
        case costPreAdImpressionEvent
        case costTotalAddPaymentInfo
        case countdownStickerRecallClicks
        case cpc
        case cpm
        case createGamerole
        case createGameroleRate
        case createGroup
        case createGroupRate
        case ctaAppInstall
        case ctaConversion
        case ctaPurchase
        case ctaRegistration
        case ctr
        case customAppEventRate
        case customAppEvents
        case customAppEventsValue
        case customPageEventRate
        case customPageEvents
        case customPageEventsValue
        case customizedAdImpressionEventRate
        case day7Retention
        case day7RetentionRate
        case downloadStart
        case downloadStartRate
        case duetClicks
        case engagedView
        case engagedView15S
        case engagedViewThroughConversions
        case engagementRate
        case engagements
        case evtaAppInstall
        case evtaPaymentsCompleted
        case evtaPurchase
        case evtaRegistration
        case follows
        case form
        case formRate
        case grossImpressions
        case impressions
        case inAppAdClick
        case inAppAdClickRate
        case inAppAdImpr
        case inAppAdImprRate
        case initiateCheckout
        case initiateCheckoutRate
        case interactiveAddOnActivityClicks
        case interactiveAddOnDestinationClicks
        case interactiveAddOnImpressions
        case interactiveAddOnOptionAClicks
        case interactiveAddOnOptionBClicks
        case ixAverageVideoPlay
        case ixButtonClickCount
        case ixButtonClickCountRate
        case ixPageDurationAvg
        case ixPageViewCount
        case ixPageViewCountRate
        case ixPageViewrateAvg
        case ixProductClickCount
        case ixProductClickCountRate
        case ixVideoViews
        case ixVideoViewsP100
        case ixVideoViewsP25
        case ixVideoViewsP50
        case ixVideoViewsP75
        case joinGroup
        case joinGroupRate
        case landingPageViewRate
        case launchApp
        case launchAppRate
        case likes
        case liveEffectiveViews
        case liveProductClicks
        case liveViews
        case loanApply
        case loanApplyRate
        case loanCredit
        case loanCreditRate
        case loanDisbursement
        case loanDisbursementRate
        case login
        case loginRate
        case materialPrimaryStatus
        case materialSecondStatusList
        case messagingConversationRateInstantMessagingApp
        case messagingConversationRateTiktokDirectMessage
        case messagingCostPerConversationInstantMessagingApp
        case messagingCostPerConversationTiktokDirectMessage
        case messagingTotalConversationInstantMessagingApp
        case messagingTotalConversationTiktokDirectMessage
        case nextDayOpen
        case nextDayOpenRate
        case offlineAddPaymentInfoEventRate
        case offlineAddPaymentInfoEvents
        case offlineAddPaymentInfoEventsValue
        case offlineAddToCartEventRate
        case offlineAddToCartEvents
        case offlineAddToCartEventsValue
        case offlineAddToWishlistEventRate
        case offlineAddToWishlistEvents
        case offlineAddToWishlistEventsValue
        case offlineApplicationApproval
        case offlineApplicationApprovalRate
        case offlineClickButtonEventRate
        case offlineClickButtonEvents
        case offlineClickButtonEventsValue
        case offlineCompleteRegistrationEventRate
        case offlineCompleteRegistrationEvents
        case offlineCompleteRegistrationEventsValue
        case offlineContactEventRate
        case offlineContactEvents
        case offlineContactEventsValue
        case offlineCostPerApplicationApproval
        case offlineCostPerCrmEvent
        case offlineCostPerCustomEvent
        case offlineCostPerCustomizeProduct
        case offlineCostPerFindLocation
        case offlineCostPerPreferredLead
        case offlineCostPerSchedule
        case offlineCostPerStartTrial
        case offlineCostPerSubmitApplication
        case offlineCrmEventRate
        case offlineCrmEventValue
        case offlineCustomEventRate
        case offlineCustomizeProductRate
        case offlineDownloadEventRate
        case offlineDownloadEvents
        case offlineDownloadEventsValue
        case offlineFindLocationRate
        case offlineFormEventRate
        case offlineFormEvents
        case offlineFormEventsValue
        case offlineInitiateCheckoutEventRate
        case offlineInitiateCheckoutEvents
        case offlineInitiateCheckoutEventsValue
        case offlinePlaceOrderEventRate
        case offlinePlaceOrderEvents
        case offlinePlaceOrderEventsValue
        case offlinePreferredLeadRate
        case offlinePreferredLeads
        case offlineScheduleRate
        case offlineSearchEventRate
        case offlineSearchEvents
        case offlineSearchEventsValue
        case offlineShoppingEventRate
        case offlineShoppingEvents
        case offlineShoppingEventsRoas
        case offlineShoppingEventsValue
        case offlineStartTrialRate
        case offlineSubmitApplicationRate
        case offlineSubscribeEventRate
        case offlineSubscribeEvents
        case offlineSubscribeEventsValue
        case offlineTotalApplicationApprovalValue
        case offlineTotalCrmEvents
        case offlineTotalCustomEventValue
        case offlineTotalCustomEvents
        case offlineTotalCustomizeProduct
        case offlineTotalCustomizeProductValue
        case offlineTotalFindLocation
        case offlineTotalFindLocationValue
        case offlineTotalSchedule
        case offlineTotalScheduleValue
        case offlineTotalStartTrial
        case offlineTotalStartTrialValue
        case offlineTotalSubmitApplication
        case offlineTotalSubmitApplicationValue
        case offlineValuePerApplicationApproval
        case offlineValuePerCrmEvent
        case offlineValuePerCustomEvent
        case offlineValuePerCustomizeProduct
        case offlineValuePerFindLocation
        case offlineValuePerSchedule
        case offlineValuePerStartTrial
        case offlineValuePerSubmitApplication
        case offlineViewContentEventRate
        case offlineViewContentEvents
        case offlineViewContentEventsValue
        case onWebAddToWishlist
        case onWebAddToWishlistPerClick
        case onWebOrder
        case onWebOrderRate
        case onWebSubscribe
        case onWebSubscribePerClick
        case onlineConsult
        case onlineConsultRate
        case onsiteActiveByConversionTime
        case onsiteAdImpressionAdRevenueCalendarDay0
        case onsiteAdImpressionAdRevenueCalendarDay13
        case onsiteAdImpressionAdRevenueCalendarDay6
        case onsiteAdImpressionAdRevenueDay0
        case onsiteAdImpressionAdRevenueDay13
        case onsiteAdImpressionAdRevenueDay6
        case onsiteAdImpressionAdRevenueRoasCalendarDay0
        case onsiteAdImpressionAdRevenueRoasCalendarDay13
        case onsiteAdImpressionAdRevenueRoasCalendarDay6
        case onsiteAdImpressionAdRevenueRoasDay0
        case onsiteAdImpressionAdRevenueRoasDay13
        case onsiteAdImpressionAdRevenueRoasDay6
        case onsiteAdImpressionRate
        case onsiteAddBilling
        case onsiteAddBillingRate
        case onsiteAddToCartRate
        case onsiteAddToWishlist
        case onsiteAddToWishlistRate
        case onsiteCheckoutInitiationRate
        case onsiteCostPerActive
        case onsiteCostPerActiveByConversionTime
        case onsiteCostPerAddToCart
        case onsiteCostPerCheckoutInitiation
        case onsiteCostPerProductDetailsPageView
        case onsiteCostPerPurchase
        case onsiteCostPerTotalAdImpression
        case onsiteCostPerTotalLaunch
        case onsiteCostPerTotalRegistration
        case onsiteCostPerUniqueAdImpression
        case onsiteCostPerUniqueLaunch
        case onsiteCostPerUniquePurchase
        case onsiteCostPerUniqueRegistration
        case onsiteDestinationVisitRate
        case onsiteDestinationVisits
        case onsiteDownloadStart
        case onsiteDownloadStartRate
        case onsiteForm
        case onsiteFormRate
        case onsiteInitiateCheckoutCount
        case onsiteInitiateCheckoutCountRate
        case onsiteLaunchRate
        case onsiteOnWebCart
        case onsiteOnWebCartRate
        case onsiteOnWebDetail
        case onsiteOnWebDetailRate
        case onsiteProductDetailsPageViewRate
        case onsitePurchaseRate
        case onsitePurchaseRoasCalendarDay0
        case onsitePurchaseRoasCalendarDay13
        case onsitePurchaseRoasCalendarDay6
        case onsitePurchaseRoasDay0
        case onsitePurchaseRoasDay13
        case onsitePurchaseRoasDay6
        case onsitePurchaseValueCalendarDay0
        case onsitePurchaseValueCalendarDay13
        case onsitePurchaseValueCalendarDay6
        case onsitePurchaseValueDay0
        case onsitePurchaseValueDay13
        case onsitePurchaseValueDay6
        case onsitePurchasesRoas
        case onsiteRegistrationRate
        case onsiteShopping
        case onsiteShoppingRate
        case onsiteShoppingRoas
        case onsiteTotalActive
        case onsiteTotalAdImpression
        case onsiteTotalAdImpressionValue
        case onsiteTotalAddToCart
        case onsiteTotalAddToCartValue
        case onsiteTotalCheckoutInitiation
        case onsiteTotalCheckoutInitiationValue
        case onsiteTotalFilteredOutFormSubmission
        case onsiteTotalLaunch
        case onsiteTotalProductDetailsPageView
        case onsiteTotalProductDetailsPageViewValue
        case onsiteTotalPurchase
        case onsiteTotalPurchaseValue
        case onsiteTotalRegistration
        case onsiteUniqueAdImpression
        case onsiteUniqueLaunch
        case onsiteUniquePurchase
        case onsiteUniqueRegistration
        case onsiteValuePerAdImpressionValue
        case onsiteValuePerAddToCart
        case onsiteValuePerCheckoutInitiation
        case onsiteValuePerProductDetailsPageView
        case onsiteValuePerPurchase
        case operationStatus
        case pageContentViewEventRate
        case pageContentViewEvents
        case pageEventSearch
        case pageEventSearchRate
        case pageviewRate
        case paidEngagedView
        case paidEngagedView15S
        case paidEngagementEngagedView
        case paidEngagementEngagedView15S
        case playableDownloadButtonClickCount
        case playableFirstSceneViewCount
        case playablePageViewCount
        case playableSecondSceneViewCount
        case playableThirdSceneViewCount
        case productClicks
        case productCta
        case productImpressions
        case profileVisits
        case profileVisitsRate
        case purchase
        case purchaseRate
        case ratings
        case ratingsRate
        case realTimeAppInstall
        case realTimeAppInstallCost
        case realTimeConversion
        case realTimeConversionRateV2
        case realTimeCostPerConversion
        case registration
        case registrationRate
        case salesLead
        case salesLeadRate
        case search
        case searchRate
        case shares
        case shopGrossRevenueByOrderSubmission
        case shopTotalItemsPurchased
        case shopTotalPurchaseByOrderSubmission
        case singleImageCtr
        case singleImageImpressionRate
        case singleImageImpressions
        case skanAchieveLevel
        case skanAchieveLevelRate
        case skanAddPaymentInfo
        case skanAddPaymentInfoRate
        case skanAddToCart
        case skanAddToCartRate
        case skanAddToWishlist
        case skanAddToWishlistRate
        case skanAppInstall
        case skanAppInstallWithheld
        case skanCheckout
        case skanCheckoutRate
        case skanCompleteTutorial
        case skanCompleteTutorialRate
        case skanConversion
        case skanConversionRateV2
        case skanCostPerAchieveLevel
        case skanCostPerAddPaymentInfo
        case skanCostPerAddToCart
        case skanCostPerAddToWishlist
        case skanCostPerAppInstall
        case skanCostPerCheckout
        case skanCostPerCompleteTutorial
        case skanCostPerConversion
        case skanCostPerCreateGamerole
        case skanCostPerCreateGroup
        case skanCostPerCtaAppInstall
        case skanCostPerCtaConversion
        case skanCostPerCtaPurchase
        case skanCostPerCtaRegistration
        case skanCostPerInAppAdClick
        case skanCostPerInAppAdImpr
        case skanCostPerJoinGroup
        case skanCostPerLaunchApp
        case skanCostPerLoanApply
        case skanCostPerLoanCredit
        case skanCostPerLoanDisbursement
        case skanCostPerLogin
        case skanCostPerPurchase
        case skanCostPerRatings
        case skanCostPerRegistration
        case skanCostPerResult
        case skanCostPerSalesLead
        case skanCostPerSearch
        case skanCostPerSpendCredits
        case skanCostPerStartTrial
        case skanCostPerSubscribe
        case skanCostPerTotalAchieveLevel
        case skanCostPerTotalAddToCart
        case skanCostPerTotalAddToWishlist
        case skanCostPerTotalCheckout
        case skanCostPerTotalCompleteTutorial
        case skanCostPerTotalCreateGamerole
        case skanCostPerTotalCreateGroup
        case skanCostPerTotalInAppAdClick
        case skanCostPerTotalInAppAdImpr
        case skanCostPerTotalJoinGroup
        case skanCostPerTotalLaunchApp
        case skanCostPerTotalLoanApply
        case skanCostPerTotalLoanCredit
        case skanCostPerTotalLoanDisbursement
        case skanCostPerTotalLogin
        case skanCostPerTotalPurchase
        case skanCostPerTotalRatings
        case skanCostPerTotalRegistration
        case skanCostPerTotalSalesLead
        case skanCostPerTotalSearch
        case skanCostPerTotalSpendCredits
        case skanCostPerTotalStartTrial
        case skanCostPerTotalSubscribe
        case skanCostPerTotalUnlockAchievement
        case skanCostPerTotalViewContent
        case skanCostPerUnlockAchievement
        case skanCostPerViewContent
        case skanCostPerVtaAppInstall
        case skanCostPerVtaConversion
        case skanCostPerVtaPurchase
        case skanCostPerVtaRegistration
        case skanCostTotalAddPaymentInfo
        case skanCreateGamerole
        case skanCreateGameroleRate
        case skanCreateGroup
        case skanCreateGroupRate
        case skanCtaAppInstall
        case skanCtaConversion
        case skanCtaPurchase
        case skanCtaRegistration
        case skanInAppAdClick
        case skanInAppAdClickRate
        case skanInAppAdImpr
        case skanInAppAdImprRate
        case skanJoinGroup
        case skanJoinGroupRate
        case skanLaunchApp
        case skanLaunchAppRate
        case skanLoanApply
        case skanLoanApplyRate
        case skanLoanCredit
        case skanLoanCreditRate
        case skanLoanDisbursement
        case skanLoanDisbursementRate
        case skanLogin
        case skanLoginRate
        case skanPurchase
        case skanPurchaseRate
        case skanRatings
        case skanRatingsRate
        case skanRegistration
        case skanRegistrationRate
        case skanResult
        case skanResultRate
        case skanSalesLead
        case skanSalesLeadRate
        case skanSearch
        case skanSearchRate
        case skanSpendCredits
        case skanSpendCreditsRate
        case skanStartTrial
        case skanStartTrialRate
        case skanSubscribe
        case skanSubscribeRate
        case skanTotalAchieveLevel
        case skanTotalAchieveLevelValue
        case skanTotalAddPaymentInfo
        case skanTotalAddToCart
        case skanTotalAddToCartValue
        case skanTotalAddToWishlist
        case skanTotalAddToWishlistValue
        case skanTotalCheckout
        case skanTotalCheckoutValue
        case skanTotalCompleteTutorial
        case skanTotalCompleteTutorialValue
        case skanTotalCreateGamerole
        case skanTotalCreateGameroleValue
        case skanTotalCreateGroup
        case skanTotalCreateGroupValue
        case skanTotalInAppAdClick
        case skanTotalInAppAdClickValue
        case skanTotalInAppAdImpr
        case skanTotalInAppAdImprValue
        case skanTotalJoinGroup
        case skanTotalJoinGroupValue
        case skanTotalLaunchApp
        case skanTotalLoanApply
        case skanTotalLoanCredit
        case skanTotalLoanDisbursement
        case skanTotalLogin
        case skanTotalPurchase
        case skanTotalPurchaseValue
        case skanTotalRatings
        case skanTotalRatingsValue
        case skanTotalRegistration
        case skanTotalRepetitiveActivePayRoas
        case skanTotalSalesLead
        case skanTotalSalesLeadValue
        case skanTotalSearch
        case skanTotalSpendCredits
        case skanTotalSpendCreditsValue
        case skanTotalStartTrial
        case skanTotalSubscribe
        case skanTotalSubscribeValue
        case skanTotalUnlockAchievement
        case skanTotalUnlockAchievementValue
        case skanTotalViewContent
        case skanTotalViewContentValue
        case skanUnlockAchievement
        case skanUnlockAchievementRate
        case skanViewContent
        case skanViewContentRate
        case skanVtaAppInstall
        case skanVtaConversion
        case skanVtaPurchase
        case skanVtaRegistration
        case soundUsageClicks
        case spend
        case spendCredits
        case spendCreditsRate
        case startTrial
        case startTrialRate
        case stitchClicks
        case subscribe
        case subscribeRate
        case totalAchieveLevel
        case totalAchieveLevelValue
        case totalActivePayRoas
        case totalAdImpressionEventsValue
        case totalAdImpressionRoas
        case totalAddBillingValue
        case totalAddPaymentInfo
        case totalAddToWishlist
        case totalAddToWishlistValue
        case totalAppEventAddToCart
        case totalAppEventAddToCartValue
        case totalButtonClickValue
        case totalCheckout
        case totalCheckoutValue
        case totalCompletePaymentRate
        case totalCompleteTutorial
        case totalCompleteTutorialValue
        case totalCreateGamerole
        case totalCreateGameroleValue
        case totalCreateGroup
        case totalCreateGroupValue
        case totalDay7Retention
        case totalDay7RetentionValue
        case totalDownloadStartValue
        case totalFormValue
        case totalInAppAdClick
        case totalInAppAdClickValue
        case totalInAppAdImpr
        case totalInAppAdImprValue
        case totalInitiateCheckoutValue
        case totalJoinGroup
        case totalJoinGroupValue
        case totalLandingPageView
        case totalLaunchApp
        case totalLoanApply
        case totalLoanCredit
        case totalLoanDisbursement
        case totalLogin
        case totalNextDayOpen
        case totalOnWebAddToWishlistValue
        case totalOnWebOrderValue
        case totalOnWebSubscribeValue
        case totalOnlineConsultValue
        case totalOnsiteAddBillingValue
        case totalOnsiteAddToWishlistValue
        case totalOnsiteFormValue
        case totalOnsiteInitiateCheckoutCountValue
        case totalOnsiteOnWebCartValue
        case totalOnsiteOnWebDetailValue
        case totalOnsiteShoppingValue
        case totalPageEventSearchValue
        case totalPageViewContentEventsValue
        case totalPageview
        case totalPurchase
        case totalPurchaseRoasDay0
        case totalPurchaseRoasDay2
        case totalPurchaseRoasDay6
        case totalPurchaseValue
        case totalPurchaseValueDay0
        case totalPurchaseValueDay2
        case totalPurchaseValueDay6
        case totalRatings
        case totalRatingsValue
        case totalRegistration
        case totalSalesLead
        case totalSalesLeadValue
        case totalSearch
        case totalSpendCredits
        case totalSpendCreditsValue
        case totalStartTrial
        case totalSubscribe
        case totalSubscribeValue
        case totalUnlockAchievement
        case totalUnlockAchievementValue
        case totalUserRegistrationValue
        case totalValuePerPageview
        case totalViewContent
        case totalViewContentValue
        case totalWebEventAddToCartValue
        case ttPlaylistVisit
        case ttPlaylistVisitRate
        case uniqueAdImpressionEvents
        case uniqueCustomAppEvents
        case unlockAchievement
        case unlockAchievementRate
        case userRegistration
        case userRegistrationRate
        case valuePerAdImpressionEvent
        case valuePerAddBilling
        case valuePerButtonClick
        case valuePerCheckout
        case valuePerCompletePayment
        case valuePerCustomAppEvent
        case valuePerCustomPageEvent
        case valuePerDownloadStart
        case valuePerForm
        case valuePerInitiateCheckout
        case valuePerOfflineAddPaymentInfoEvent
        case valuePerOfflineAddToCartEvent
        case valuePerOfflineAddToWishlistEvent
        case valuePerOfflineClickButtonEvent
        case valuePerOfflineCompleteRegistrationEvent
        case valuePerOfflineContactEvent
        case valuePerOfflineDownloadEvent
        case valuePerOfflineFormEvent
        case valuePerOfflineInitiateCheckoutEvent
        case valuePerOfflinePlaceOrderEvent
        case valuePerOfflineSearchEvent
        case valuePerOfflineShoppingEvent
        case valuePerOfflineSubscribeEvent
        case valuePerOfflineViewContentEvent
        case valuePerOnWebAddToWishlist
        case valuePerOnWebOrder
        case valuePerOnWebSubscribe
        case valuePerOnlineConsult
        case valuePerOnsiteAddBilling
        case valuePerOnsiteAddToWishlist
        case valuePerOnsiteForm
        case valuePerOnsiteInitiateCheckoutCount
        case valuePerOnsiteOnWebCart
        case valuePerOnsiteOnWebDetail
        case valuePerOnsiteShopping
        case valuePerPageContentViewEvent
        case valuePerPageEventSearch
        case valuePerTotalAchieveLevel
        case valuePerTotalAddToWishlist
        case valuePerTotalAppEventAddToCart
        case valuePerTotalCompleteTutorial
        case valuePerTotalCreateGamerole
        case valuePerTotalCreateGroup
        case valuePerTotalDay7Retention
        case valuePerTotalInAppAdClick
        case valuePerTotalInAppAdImpr
        case valuePerTotalJoinGroup
        case valuePerTotalPurchase
        case valuePerTotalRatings
        case valuePerTotalSalesLead
        case valuePerTotalSpendCredits
        case valuePerTotalSubscribe
        case valuePerTotalUnlockAchievement
        case valuePerTotalViewContent
        case valuePerUserRegistration
        case valuePerWebEventAddToCart
        case videoPlayActions
        case videoViewsP100
        case videoViewsP25
        case videoViewsP50
        case videoViewsP75
        case videoWatched2S
        case videoWatched6S
        case viewContent
        case viewContentRate
        case vtaAppInstall
        case vtaCompletePayment
        case vtaCompletePaymentRoas
        case vtaCompletePaymentValue
        case vtaConversion
        case vtaPurchase
        case vtaRegistration
        case webEventAddToCart
        case webEventAddToCartRate
        case websiteApplicationApproval
        case websiteApplicationApprovalRate
        case websiteCostPerApplicationApproval
        case websiteCostPerCtaPurchase
        case websiteCostPerCustomizeProduct
        case websiteCostPerEngagedSession
        case websiteCostPerFindLocation
        case websiteCostPerSchedule
        case websiteCostPerStartTrial
        case websiteCostPerSubmitApplication
        case websiteCtaPurchase
        case websiteCtaPurchaseRoas
        case websiteCtaPurchaseValue
        case websiteCustomizeProductRate
        case websiteEngagedSessionRate
        case websiteFindLocationRate
        case websiteScheduleRate
        case websiteStartTrialRate
        case websiteSubmitApplicationRate
        case websiteTotalApplicationApprovalValue
        case websiteTotalCustomizeProduct
        case websiteTotalCustomizeProductValue
        case websiteTotalEngagedSession
        case websiteTotalFindLocation
        case websiteTotalFindLocationValue
        case websiteTotalSchedule
        case websiteTotalScheduleValue
        case websiteTotalStartTrial
        case websiteTotalStartTrialValue
        case websiteTotalSubmitApplication
        case websiteTotalSubmitApplicationValue
        case websiteValuePerApplicationApproval
        case websiteValuePerCustomizeProduct
        case websiteValuePerFindLocation
        case websiteValuePerSchedule
        case websiteValuePerStartTrial
        case websiteValuePerSubmitApplication
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var adTextEntityIds: [String]?
        public var adgroupIds: [String]?
        public var callToActionEntityIds: [String]?
        public var campaignIds: [String]?
        public var interactiveAddOnEntityIds: [String]?
        public var mainMaterialIds: [String]?
        public var mainMaterialTypes: [TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Filtering.MainMaterialTypes]?
        public var smartPlusAdIds: [String]?

        public init(
            adTextEntityIds: [String]? = nil,
            adgroupIds: [String]? = nil,
            callToActionEntityIds: [String]? = nil,
            campaignIds: [String]? = nil,
            interactiveAddOnEntityIds: [String]? = nil,
            mainMaterialIds: [String]? = nil,
            mainMaterialTypes: [TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Filtering.MainMaterialTypes]? = nil,
            smartPlusAdIds: [String]? = nil
        ) {
            self.adTextEntityIds = adTextEntityIds
            self.adgroupIds = adgroupIds
            self.callToActionEntityIds = callToActionEntityIds
            self.campaignIds = campaignIds
            self.interactiveAddOnEntityIds = interactiveAddOnEntityIds
            self.mainMaterialIds = mainMaterialIds
            self.mainMaterialTypes = mainMaterialTypes
            self.smartPlusAdIds = smartPlusAdIds
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case achieveLevel = "achieve_level"
        case achieveLevelRate = "achieve_level_rate"
        case adImpressionAdRevenueDay0 = "ad_impression_ad_revenue_day0"
        case adImpressionAdRevenueDay2 = "ad_impression_ad_revenue_day2"
        case adImpressionAdRevenueRoasDay0 = "ad_impression_ad_revenue_roas_day0"
        case adImpressionAdRevenueRoasDay2 = "ad_impression_ad_revenue_roas_day2"
        case adImpressionAdRevenueRoasDay6 = "ad_impression_ad_revenue_roas_day6"
        case addBilling = "add_billing"
        case addBillingRate = "add_billing_rate"
        case addPaymentInfo = "add_payment_info"
        case addPaymentInfoRate = "add_payment_info_rate"
        case addToWishlist = "add_to_wishlist"
        case addToWishlistRate = "add_to_wishlist_rate"
        case adsImpressionEvents = "ads_impression_events"
        case anchorClickRate = "anchor_click_rate"
        case anchorClicks = "anchor_clicks"
        case appEventAddToCart = "app_event_add_to_cart"
        case appEventAddToCartRate = "app_event_add_to_cart_rate"
        case appInstall = "app_install"
        case averageVideoPlay = "average_video_play"
        case avgValuePerPageview = "avg_value_per_pageview"
        case buttonClick = "button_click"
        case buttonClickRate = "button_click_rate"
        case checkout
        case checkoutRate = "checkout_rate"
        case clicks
        case clicksOnHashtagChallenge = "clicks_on_hashtag_challenge"
        case clicksOnMusicDisc = "clicks_on_music_disc"
        case comments
        case completePayment = "complete_payment"
        case completePaymentRate = "complete_payment_rate"
        case completePaymentRoas = "complete_payment_roas"
        case completeTutorial = "complete_tutorial"
        case completeTutorialRate = "complete_tutorial_rate"
        case conversion
        case conversionRateV2 = "conversion_rate_v2"
        case costPerAchieveLevel = "cost_per_achieve_level"
        case costPerAddBilling = "cost_per_add_billing"
        case costPerAddPaymentInfo = "cost_per_add_payment_info"
        case costPerAddToWishlist = "cost_per_add_to_wishlist"
        case costPerAppEventAddToCart = "cost_per_app_event_add_to_cart"
        case costPerAppInstall = "cost_per_app_install"
        case costPerButtonClick = "cost_per_button_click"
        case costPerCheckout = "cost_per_checkout"
        case costPerCompletePayment = "cost_per_complete_payment"
        case costPerCompleteTutorial = "cost_per_complete_tutorial"
        case costPerConversion = "cost_per_conversion"
        case costPerCreateGamerole = "cost_per_create_gamerole"
        case costPerCreateGroup = "cost_per_create_group"
        case costPerCtaAppInstall = "cost_per_cta_app_install"
        case costPerCtaConversion = "cost_per_cta_conversion"
        case costPerCtaPurchase = "cost_per_cta_purchase"
        case costPerCtaRegistration = "cost_per_cta_registration"
        case costPerCustomAppEvent = "cost_per_custom_app_event"
        case costPerCustomPageEvent = "cost_per_custom_page_event"
        case costPerDay7Retention = "cost_per_day7_retention"
        case costPerDownloadStart = "cost_per_download_start"
        case costPerEngagedViewThroughConversion = "cost_per_engaged_view_through_conversion"
        case costPerEvtaAppInstall = "cost_per_evta_app_install"
        case costPerEvtaPaymentsCompleted = "cost_per_evta_payments_completed"
        case costPerEvtaPurchase = "cost_per_evta_purchase"
        case costPerEvtaRegistration = "cost_per_evta_registration"
        case costPerForm = "cost_per_form"
        case costPerInAppAdClick = "cost_per_in_app_ad_click"
        case costPerInAppAdImpr = "cost_per_in_app_ad_impr"
        case costPerInitiateCheckout = "cost_per_initiate_checkout"
        case costPerIxButtonClickCount = "cost_per_ix_button_click_count"
        case costPerIxPageViewCount = "cost_per_ix_page_view_count"
        case costPerIxProductClickCount = "cost_per_ix_product_click_count"
        case costPerJoinGroup = "cost_per_join_group"
        case costPerLandingPageView = "cost_per_landing_page_view"
        case costPerLaunchApp = "cost_per_launch_app"
        case costPerLoanApply = "cost_per_loan_apply"
        case costPerLoanCredit = "cost_per_loan_credit"
        case costPerLoanDisbursement = "cost_per_loan_disbursement"
        case costPerLogin = "cost_per_login"
        case costPerNextDayOpen = "cost_per_next_day_open"
        case costPerOfflineAddPaymentInfoEvent = "cost_per_offline_add_payment_info_event"
        case costPerOfflineAddToCartEvent = "cost_per_offline_add_to_cart_event"
        case costPerOfflineAddToWishlistEvent = "cost_per_offline_add_to_wishlist_event"
        case costPerOfflineClickButtonEvent = "cost_per_offline_click_button_event"
        case costPerOfflineCompleteRegistrationEvent = "cost_per_offline_complete_registration_event"
        case costPerOfflineContactEvent = "cost_per_offline_contact_event"
        case costPerOfflineDownloadEvent = "cost_per_offline_download_event"
        case costPerOfflineFormEvent = "cost_per_offline_form_event"
        case costPerOfflineInitiateCheckoutEvent = "cost_per_offline_initiate_checkout_event"
        case costPerOfflinePlaceOrderEvent = "cost_per_offline_place_order_event"
        case costPerOfflineSearchEvent = "cost_per_offline_search_event"
        case costPerOfflineShoppingEvent = "cost_per_offline_shopping_event"
        case costPerOfflineSubscribeEvent = "cost_per_offline_subscribe_event"
        case costPerOfflineViewContentEvent = "cost_per_offline_view_content_event"
        case costPerOnWebAddToWishlist = "cost_per_on_web_add_to_wishlist"
        case costPerOnWebOrder = "cost_per_on_web_order"
        case costPerOnWebSubscribe = "cost_per_on_web_subscribe"
        case costPerOnlineConsult = "cost_per_online_consult"
        case costPerOnsiteAddBilling = "cost_per_onsite_add_billing"
        case costPerOnsiteAddToWishlist = "cost_per_onsite_add_to_wishlist"
        case costPerOnsiteDestinationVisit = "cost_per_onsite_destination_visit"
        case costPerOnsiteDownloadStart = "cost_per_onsite_download_start"
        case costPerOnsiteForm = "cost_per_onsite_form"
        case costPerOnsiteInitiateCheckoutCount = "cost_per_onsite_initiate_checkout_count"
        case costPerOnsiteOnWebCart = "cost_per_onsite_on_web_cart"
        case costPerOnsiteOnWebDetail = "cost_per_onsite_on_web_detail"
        case costPerOnsiteShopping = "cost_per_onsite_shopping"
        case costPerPageContentViewEvent = "cost_per_page_content_view_event"
        case costPerPageEventSearch = "cost_per_page_event_search"
        case costPerPageview = "cost_per_pageview"
        case costPerPurchase = "cost_per_purchase"
        case costPerRatings = "cost_per_ratings"
        case costPerRegistration = "cost_per_registration"
        case costPerSalesLead = "cost_per_sales_lead"
        case costPerSearch = "cost_per_search"
        case costPerSpendCredits = "cost_per_spend_credits"
        case costPerStartTrial = "cost_per_start_trial"
        case costPerSubscribe = "cost_per_subscribe"
        case costPerTotalAchieveLevel = "cost_per_total_achieve_level"
        case costPerTotalAddToWishlist = "cost_per_total_add_to_wishlist"
        case costPerTotalAppEventAddToCart = "cost_per_total_app_event_add_to_cart"
        case costPerTotalCheckout = "cost_per_total_checkout"
        case costPerTotalCompleteTutorial = "cost_per_total_complete_tutorial"
        case costPerTotalCreateGamerole = "cost_per_total_create_gamerole"
        case costPerTotalCreateGroup = "cost_per_total_create_group"
        case costPerTotalDay7Retention = "cost_per_total_day7_retention"
        case costPerTotalInAppAdClick = "cost_per_total_in_app_ad_click"
        case costPerTotalInAppAdImpr = "cost_per_total_in_app_ad_impr"
        case costPerTotalJoinGroup = "cost_per_total_join_group"
        case costPerTotalLaunchApp = "cost_per_total_launch_app"
        case costPerTotalLoanApply = "cost_per_total_loan_apply"
        case costPerTotalLoanCredit = "cost_per_total_loan_credit"
        case costPerTotalLoanDisbursement = "cost_per_total_loan_disbursement"
        case costPerTotalLogin = "cost_per_total_login"
        case costPerTotalNextDayOpen = "cost_per_total_next_day_open"
        case costPerTotalPurchase = "cost_per_total_purchase"
        case costPerTotalRatings = "cost_per_total_ratings"
        case costPerTotalRegistration = "cost_per_total_registration"
        case costPerTotalSalesLead = "cost_per_total_sales_lead"
        case costPerTotalSearch = "cost_per_total_search"
        case costPerTotalSpendCredits = "cost_per_total_spend_credits"
        case costPerTotalStartTrial = "cost_per_total_start_trial"
        case costPerTotalSubscribe = "cost_per_total_subscribe"
        case costPerTotalUnlockAchievement = "cost_per_total_unlock_achievement"
        case costPerTotalViewContent = "cost_per_total_view_content"
        case costPerUniqueAdImpressionEvent = "cost_per_unique_ad_impression_event"
        case costPerUniqueCustomAppEvent = "cost_per_unique_custom_app_event"
        case costPerUnlockAchievement = "cost_per_unlock_achievement"
        case costPerUserRegistration = "cost_per_user_registration"
        case costPerViewContent = "cost_per_view_content"
        case costPerVtaAppInstall = "cost_per_vta_app_install"
        case costPerVtaConversion = "cost_per_vta_conversion"
        case costPerVtaPaymentsCompleted = "cost_per_vta_payments_completed"
        case costPerVtaPurchase = "cost_per_vta_purchase"
        case costPerVtaRegistration = "cost_per_vta_registration"
        case costPerWebEventAddToCart = "cost_per_web_event_add_to_cart"
        case costPreAdImpressionEvent = "cost_pre_ad_impression_event"
        case costTotalAddPaymentInfo = "cost_total_add_payment_info"
        case countdownStickerRecallClicks = "countdown_sticker_recall_clicks"
        case cpc
        case cpm
        case createGamerole = "create_gamerole"
        case createGameroleRate = "create_gamerole_rate"
        case createGroup = "create_group"
        case createGroupRate = "create_group_rate"
        case ctaAppInstall = "cta_app_install"
        case ctaConversion = "cta_conversion"
        case ctaPurchase = "cta_purchase"
        case ctaRegistration = "cta_registration"
        case ctr
        case customAppEventRate = "custom_app_event_rate"
        case customAppEvents = "custom_app_events"
        case customAppEventsValue = "custom_app_events_value"
        case customPageEventRate = "custom_page_event_rate"
        case customPageEvents = "custom_page_events"
        case customPageEventsValue = "custom_page_events_value"
        case customizedAdImpressionEventRate = "customized_ad_impression_event_rate"
        case day7Retention = "day7_retention"
        case day7RetentionRate = "day7_retention_rate"
        case downloadStart = "download_start"
        case downloadStartRate = "download_start_rate"
        case duetClicks = "duet_clicks"
        case engagedView = "engaged_view"
        case engagedView15S = "engaged_view_15s"
        case engagedViewThroughConversions = "engaged_view_through_conversions"
        case engagementRate = "engagement_rate"
        case engagements
        case evtaAppInstall = "evta_app_install"
        case evtaPaymentsCompleted = "evta_payments_completed"
        case evtaPurchase = "evta_purchase"
        case evtaRegistration = "evta_registration"
        case follows
        case form
        case formRate = "form_rate"
        case grossImpressions = "gross_impressions"
        case impressions
        case inAppAdClick = "in_app_ad_click"
        case inAppAdClickRate = "in_app_ad_click_rate"
        case inAppAdImpr = "in_app_ad_impr"
        case inAppAdImprRate = "in_app_ad_impr_rate"
        case initiateCheckout = "initiate_checkout"
        case initiateCheckoutRate = "initiate_checkout_rate"
        case interactiveAddOnActivityClicks = "interactive_add_on_activity_clicks"
        case interactiveAddOnDestinationClicks = "interactive_add_on_destination_clicks"
        case interactiveAddOnImpressions = "interactive_add_on_impressions"
        case interactiveAddOnOptionAClicks = "interactive_add_on_option_a_clicks"
        case interactiveAddOnOptionBClicks = "interactive_add_on_option_b_clicks"
        case ixAverageVideoPlay = "ix_average_video_play"
        case ixButtonClickCount = "ix_button_click_count"
        case ixButtonClickCountRate = "ix_button_click_count_rate"
        case ixPageDurationAvg = "ix_page_duration_avg"
        case ixPageViewCount = "ix_page_view_count"
        case ixPageViewCountRate = "ix_page_view_count_rate"
        case ixPageViewrateAvg = "ix_page_viewrate_avg"
        case ixProductClickCount = "ix_product_click_count"
        case ixProductClickCountRate = "ix_product_click_count_rate"
        case ixVideoViews = "ix_video_views"
        case ixVideoViewsP100 = "ix_video_views_p100"
        case ixVideoViewsP25 = "ix_video_views_p25"
        case ixVideoViewsP50 = "ix_video_views_p50"
        case ixVideoViewsP75 = "ix_video_views_p75"
        case joinGroup = "join_group"
        case joinGroupRate = "join_group_rate"
        case landingPageViewRate = "landing_page_view_rate"
        case launchApp = "launch_app"
        case launchAppRate = "launch_app_rate"
        case likes
        case liveEffectiveViews = "live_effective_views"
        case liveProductClicks = "live_product_clicks"
        case liveViews = "live_views"
        case loanApply = "loan_apply"
        case loanApplyRate = "loan_apply_rate"
        case loanCredit = "loan_credit"
        case loanCreditRate = "loan_credit_rate"
        case loanDisbursement = "loan_disbursement"
        case loanDisbursementRate = "loan_disbursement_rate"
        case login
        case loginRate = "login_rate"
        case messagingConversationRateInstantMessagingApp = "messaging_conversation_rate_instant_messaging_app"
        case messagingConversationRateTiktokDirectMessage = "messaging_conversation_rate_tiktok_direct_message"
        case messagingCostPerConversationInstantMessagingApp = "messaging_cost_per_conversation_instant_messaging_app"
        case messagingCostPerConversationTiktokDirectMessage = "messaging_cost_per_conversation_tiktok_direct_message"
        case messagingTotalConversationInstantMessagingApp = "messaging_total_conversation_instant_messaging_app"
        case messagingTotalConversationTiktokDirectMessage = "messaging_total_conversation_tiktok_direct_message"
        case nextDayOpen = "next_day_open"
        case nextDayOpenRate = "next_day_open_rate"
        case offlineAddPaymentInfoEventRate = "offline_add_payment_info_event_rate"
        case offlineAddPaymentInfoEvents = "offline_add_payment_info_events"
        case offlineAddPaymentInfoEventsValue = "offline_add_payment_info_events_value"
        case offlineAddToCartEventRate = "offline_add_to_cart_event_rate"
        case offlineAddToCartEvents = "offline_add_to_cart_events"
        case offlineAddToCartEventsValue = "offline_add_to_cart_events_value"
        case offlineAddToWishlistEventRate = "offline_add_to_wishlist_event_rate"
        case offlineAddToWishlistEvents = "offline_add_to_wishlist_events"
        case offlineAddToWishlistEventsValue = "offline_add_to_wishlist_events_value"
        case offlineApplicationApproval = "offline_application_approval"
        case offlineApplicationApprovalRate = "offline_application_approval_rate"
        case offlineClickButtonEventRate = "offline_click_button_event_rate"
        case offlineClickButtonEvents = "offline_click_button_events"
        case offlineClickButtonEventsValue = "offline_click_button_events_value"
        case offlineCompleteRegistrationEventRate = "offline_complete_registration_event_rate"
        case offlineCompleteRegistrationEvents = "offline_complete_registration_events"
        case offlineCompleteRegistrationEventsValue = "offline_complete_registration_events_value"
        case offlineContactEventRate = "offline_contact_event_rate"
        case offlineContactEvents = "offline_contact_events"
        case offlineContactEventsValue = "offline_contact_events_value"
        case offlineCostPerApplicationApproval = "offline_cost_per_application_approval"
        case offlineCostPerCrmEvent = "offline_cost_per_crm_event"
        case offlineCostPerCustomEvent = "offline_cost_per_custom_event"
        case offlineCostPerCustomizeProduct = "offline_cost_per_customize_product"
        case offlineCostPerFindLocation = "offline_cost_per_find_location"
        case offlineCostPerPreferredLead = "offline_cost_per_preferred_lead"
        case offlineCostPerSchedule = "offline_cost_per_schedule"
        case offlineCostPerStartTrial = "offline_cost_per_start_trial"
        case offlineCostPerSubmitApplication = "offline_cost_per_submit_application"
        case offlineCrmEventRate = "offline_crm_event_rate"
        case offlineCrmEventValue = "offline_crm_event_value"
        case offlineCustomEventRate = "offline_custom_event_rate"
        case offlineCustomizeProductRate = "offline_customize_product_rate"
        case offlineDownloadEventRate = "offline_download_event_rate"
        case offlineDownloadEvents = "offline_download_events"
        case offlineDownloadEventsValue = "offline_download_events_value"
        case offlineFindLocationRate = "offline_find_location_rate"
        case offlineFormEventRate = "offline_form_event_rate"
        case offlineFormEvents = "offline_form_events"
        case offlineFormEventsValue = "offline_form_events_value"
        case offlineInitiateCheckoutEventRate = "offline_initiate_checkout_event_rate"
        case offlineInitiateCheckoutEvents = "offline_initiate_checkout_events"
        case offlineInitiateCheckoutEventsValue = "offline_initiate_checkout_events_value"
        case offlinePlaceOrderEventRate = "offline_place_order_event_rate"
        case offlinePlaceOrderEvents = "offline_place_order_events"
        case offlinePlaceOrderEventsValue = "offline_place_order_events_value"
        case offlinePreferredLeadRate = "offline_preferred_lead_rate"
        case offlinePreferredLeads = "offline_preferred_leads"
        case offlineScheduleRate = "offline_schedule_rate"
        case offlineSearchEventRate = "offline_search_event_rate"
        case offlineSearchEvents = "offline_search_events"
        case offlineSearchEventsValue = "offline_search_events_value"
        case offlineShoppingEventRate = "offline_shopping_event_rate"
        case offlineShoppingEvents = "offline_shopping_events"
        case offlineShoppingEventsRoas = "offline_shopping_events_roas"
        case offlineShoppingEventsValue = "offline_shopping_events_value"
        case offlineStartTrialRate = "offline_start_trial_rate"
        case offlineSubmitApplicationRate = "offline_submit_application_rate"
        case offlineSubscribeEventRate = "offline_subscribe_event_rate"
        case offlineSubscribeEvents = "offline_subscribe_events"
        case offlineSubscribeEventsValue = "offline_subscribe_events_value"
        case offlineTotalApplicationApprovalValue = "offline_total_application_approval_value"
        case offlineTotalCrmEvents = "offline_total_crm_events"
        case offlineTotalCustomEventValue = "offline_total_custom_event_value"
        case offlineTotalCustomEvents = "offline_total_custom_events"
        case offlineTotalCustomizeProduct = "offline_total_customize_product"
        case offlineTotalCustomizeProductValue = "offline_total_customize_product_value"
        case offlineTotalFindLocation = "offline_total_find_location"
        case offlineTotalFindLocationValue = "offline_total_find_location_value"
        case offlineTotalSchedule = "offline_total_schedule"
        case offlineTotalScheduleValue = "offline_total_schedule_value"
        case offlineTotalStartTrial = "offline_total_start_trial"
        case offlineTotalStartTrialValue = "offline_total_start_trial_value"
        case offlineTotalSubmitApplication = "offline_total_submit_application"
        case offlineTotalSubmitApplicationValue = "offline_total_submit_application_value"
        case offlineValuePerApplicationApproval = "offline_value_per_application_approval"
        case offlineValuePerCrmEvent = "offline_value_per_crm_event"
        case offlineValuePerCustomEvent = "offline_value_per_custom_event"
        case offlineValuePerCustomizeProduct = "offline_value_per_customize_product"
        case offlineValuePerFindLocation = "offline_value_per_find_location"
        case offlineValuePerSchedule = "offline_value_per_schedule"
        case offlineValuePerStartTrial = "offline_value_per_start_trial"
        case offlineValuePerSubmitApplication = "offline_value_per_submit_application"
        case offlineViewContentEventRate = "offline_view_content_event_rate"
        case offlineViewContentEvents = "offline_view_content_events"
        case offlineViewContentEventsValue = "offline_view_content_events_value"
        case onWebAddToWishlist = "on_web_add_to_wishlist"
        case onWebAddToWishlistPerClick = "on_web_add_to_wishlist_per_click"
        case onWebOrder = "on_web_order"
        case onWebOrderRate = "on_web_order_rate"
        case onWebSubscribe = "on_web_subscribe"
        case onWebSubscribePerClick = "on_web_subscribe_per_click"
        case onlineConsult = "online_consult"
        case onlineConsultRate = "online_consult_rate"
        case onsiteActiveByConversionTime = "onsite_active_by_conversion_time"
        case onsiteAdImpressionAdRevenueCalendarDay0 = "onsite_ad_impression_ad_revenue_calendar_day0"
        case onsiteAdImpressionAdRevenueCalendarDay13 = "onsite_ad_impression_ad_revenue_calendar_day13"
        case onsiteAdImpressionAdRevenueCalendarDay6 = "onsite_ad_impression_ad_revenue_calendar_day6"
        case onsiteAdImpressionAdRevenueDay0 = "onsite_ad_impression_ad_revenue_day0"
        case onsiteAdImpressionAdRevenueDay13 = "onsite_ad_impression_ad_revenue_day13"
        case onsiteAdImpressionAdRevenueDay6 = "onsite_ad_impression_ad_revenue_day6"
        case onsiteAdImpressionAdRevenueRoasCalendarDay0 = "onsite_ad_impression_ad_revenue_roas_calendar_day0"
        case onsiteAdImpressionAdRevenueRoasCalendarDay13 = "onsite_ad_impression_ad_revenue_roas_calendar_day13"
        case onsiteAdImpressionAdRevenueRoasCalendarDay6 = "onsite_ad_impression_ad_revenue_roas_calendar_day6"
        case onsiteAdImpressionAdRevenueRoasDay0 = "onsite_ad_impression_ad_revenue_roas_day0"
        case onsiteAdImpressionAdRevenueRoasDay13 = "onsite_ad_impression_ad_revenue_roas_day13"
        case onsiteAdImpressionAdRevenueRoasDay6 = "onsite_ad_impression_ad_revenue_roas_day6"
        case onsiteAdImpressionRate = "onsite_ad_impression_rate"
        case onsiteAddBilling = "onsite_add_billing"
        case onsiteAddBillingRate = "onsite_add_billing_rate"
        case onsiteAddToCartRate = "onsite_add_to_cart_rate"
        case onsiteAddToWishlist = "onsite_add_to_wishlist"
        case onsiteAddToWishlistRate = "onsite_add_to_wishlist_rate"
        case onsiteCheckoutInitiationRate = "onsite_checkout_initiation_rate"
        case onsiteCostPerActive = "onsite_cost_per_active"
        case onsiteCostPerActiveByConversionTime = "onsite_cost_per_active_by_conversion_time"
        case onsiteCostPerAddToCart = "onsite_cost_per_add_to_cart"
        case onsiteCostPerCheckoutInitiation = "onsite_cost_per_checkout_initiation"
        case onsiteCostPerProductDetailsPageView = "onsite_cost_per_product_details_page_view"
        case onsiteCostPerPurchase = "onsite_cost_per_purchase"
        case onsiteCostPerTotalAdImpression = "onsite_cost_per_total_ad_impression"
        case onsiteCostPerTotalLaunch = "onsite_cost_per_total_launch"
        case onsiteCostPerTotalRegistration = "onsite_cost_per_total_registration"
        case onsiteCostPerUniqueAdImpression = "onsite_cost_per_unique_ad_impression"
        case onsiteCostPerUniqueLaunch = "onsite_cost_per_unique_launch"
        case onsiteCostPerUniquePurchase = "onsite_cost_per_unique_purchase"
        case onsiteCostPerUniqueRegistration = "onsite_cost_per_unique_registration"
        case onsiteDestinationVisitRate = "onsite_destination_visit_rate"
        case onsiteDestinationVisits = "onsite_destination_visits"
        case onsiteDownloadStart = "onsite_download_start"
        case onsiteDownloadStartRate = "onsite_download_start_rate"
        case onsiteForm = "onsite_form"
        case onsiteFormRate = "onsite_form_rate"
        case onsiteInitiateCheckoutCount = "onsite_initiate_checkout_count"
        case onsiteInitiateCheckoutCountRate = "onsite_initiate_checkout_count_rate"
        case onsiteLaunchRate = "onsite_launch_rate"
        case onsiteOnWebCart = "onsite_on_web_cart"
        case onsiteOnWebCartRate = "onsite_on_web_cart_rate"
        case onsiteOnWebDetail = "onsite_on_web_detail"
        case onsiteOnWebDetailRate = "onsite_on_web_detail_rate"
        case onsiteProductDetailsPageViewRate = "onsite_product_details_page_view_rate"
        case onsitePurchaseRate = "onsite_purchase_rate"
        case onsitePurchaseRoasCalendarDay0 = "onsite_purchase_roas_calendar_day0"
        case onsitePurchaseRoasCalendarDay13 = "onsite_purchase_roas_calendar_day13"
        case onsitePurchaseRoasCalendarDay6 = "onsite_purchase_roas_calendar_day6"
        case onsitePurchaseRoasDay0 = "onsite_purchase_roas_day0"
        case onsitePurchaseRoasDay13 = "onsite_purchase_roas_day13"
        case onsitePurchaseRoasDay6 = "onsite_purchase_roas_day6"
        case onsitePurchaseValueCalendarDay0 = "onsite_purchase_value_calendar_day0"
        case onsitePurchaseValueCalendarDay13 = "onsite_purchase_value_calendar_day13"
        case onsitePurchaseValueCalendarDay6 = "onsite_purchase_value_calendar_day6"
        case onsitePurchaseValueDay0 = "onsite_purchase_value_day0"
        case onsitePurchaseValueDay13 = "onsite_purchase_value_day13"
        case onsitePurchaseValueDay6 = "onsite_purchase_value_day6"
        case onsitePurchasesRoas = "onsite_purchases_roas"
        case onsiteRegistrationRate = "onsite_registration_rate"
        case onsiteShopping = "onsite_shopping"
        case onsiteShoppingRate = "onsite_shopping_rate"
        case onsiteShoppingRoas = "onsite_shopping_roas"
        case onsiteTotalActive = "onsite_total_active"
        case onsiteTotalAdImpression = "onsite_total_ad_impression"
        case onsiteTotalAdImpressionValue = "onsite_total_ad_impression_value"
        case onsiteTotalAddToCart = "onsite_total_add_to_cart"
        case onsiteTotalAddToCartValue = "onsite_total_add_to_cart_value"
        case onsiteTotalCheckoutInitiation = "onsite_total_checkout_initiation"
        case onsiteTotalCheckoutInitiationValue = "onsite_total_checkout_initiation_value"
        case onsiteTotalFilteredOutFormSubmission = "onsite_total_filtered_out_form_submission"
        case onsiteTotalLaunch = "onsite_total_launch"
        case onsiteTotalProductDetailsPageView = "onsite_total_product_details_page_view"
        case onsiteTotalProductDetailsPageViewValue = "onsite_total_product_details_page_view_value"
        case onsiteTotalPurchase = "onsite_total_purchase"
        case onsiteTotalPurchaseValue = "onsite_total_purchase_value"
        case onsiteTotalRegistration = "onsite_total_registration"
        case onsiteUniqueAdImpression = "onsite_unique_ad_impression"
        case onsiteUniqueLaunch = "onsite_unique_launch"
        case onsiteUniquePurchase = "onsite_unique_purchase"
        case onsiteUniqueRegistration = "onsite_unique_registration"
        case onsiteValuePerAdImpressionValue = "onsite_value_per_ad_impression_value"
        case onsiteValuePerAddToCart = "onsite_value_per_add_to_cart"
        case onsiteValuePerCheckoutInitiation = "onsite_value_per_checkout_initiation"
        case onsiteValuePerProductDetailsPageView = "onsite_value_per_product_details_page_view"
        case onsiteValuePerPurchase = "onsite_value_per_purchase"
        case pageContentViewEventRate = "page_content_view_event_rate"
        case pageContentViewEvents = "page_content_view_events"
        case pageEventSearch = "page_event_search"
        case pageEventSearchRate = "page_event_search_rate"
        case pageviewRate = "pageview_rate"
        case paidEngagedView = "paid_engaged_view"
        case paidEngagedView15S = "paid_engaged_view_15s"
        case paidEngagementEngagedView = "paid_engagement_engaged_view"
        case paidEngagementEngagedView15S = "paid_engagement_engaged_view_15s"
        case playableDownloadButtonClickCount = "playable_download_button_click_count"
        case playableFirstSceneViewCount = "playable_first_scene_view_count"
        case playablePageViewCount = "playable_page_view_count"
        case playableSecondSceneViewCount = "playable_second_scene_view_count"
        case playableThirdSceneViewCount = "playable_third_scene_view_count"
        case productClicks = "product_clicks"
        case productCta = "product_cta"
        case productImpressions = "product_impressions"
        case profileVisits = "profile_visits"
        case profileVisitsRate = "profile_visits_rate"
        case purchase
        case purchaseRate = "purchase_rate"
        case ratings
        case ratingsRate = "ratings_rate"
        case realTimeAppInstall = "real_time_app_install"
        case realTimeAppInstallCost = "real_time_app_install_cost"
        case realTimeConversion = "real_time_conversion"
        case realTimeConversionRateV2 = "real_time_conversion_rate_v2"
        case realTimeCostPerConversion = "real_time_cost_per_conversion"
        case registration
        case registrationRate = "registration_rate"
        case salesLead = "sales_lead"
        case salesLeadRate = "sales_lead_rate"
        case search
        case searchRate = "search_rate"
        case shares
        case shopGrossRevenueByOrderSubmission = "shop_gross_revenue_by_order_submission"
        case shopTotalItemsPurchased = "shop_total_items_purchased"
        case shopTotalPurchaseByOrderSubmission = "shop_total_purchase_by_order_submission"
        case singleImageCtr = "single_image_ctr"
        case singleImageImpressionRate = "single_image_impression_rate"
        case singleImageImpressions = "single_image_impressions"
        case skanAchieveLevel = "skan_achieve_level"
        case skanAchieveLevelRate = "skan_achieve_level_rate"
        case skanAddPaymentInfo = "skan_add_payment_info"
        case skanAddPaymentInfoRate = "skan_add_payment_info_rate"
        case skanAddToCart = "skan_add_to_cart"
        case skanAddToCartRate = "skan_add_to_cart_rate"
        case skanAddToWishlist = "skan_add_to_wishlist"
        case skanAddToWishlistRate = "skan_add_to_wishlist_rate"
        case skanAppInstall = "skan_app_install"
        case skanAppInstallWithheld = "skan_app_install_withheld"
        case skanCheckout = "skan_checkout"
        case skanCheckoutRate = "skan_checkout_rate"
        case skanCompleteTutorial = "skan_complete_tutorial"
        case skanCompleteTutorialRate = "skan_complete_tutorial_rate"
        case skanConversion = "skan_conversion"
        case skanConversionRateV2 = "skan_conversion_rate_v2"
        case skanCostPerAchieveLevel = "skan_cost_per_achieve_level"
        case skanCostPerAddPaymentInfo = "skan_cost_per_add_payment_info"
        case skanCostPerAddToCart = "skan_cost_per_add_to_cart"
        case skanCostPerAddToWishlist = "skan_cost_per_add_to_wishlist"
        case skanCostPerAppInstall = "skan_cost_per_app_install"
        case skanCostPerCheckout = "skan_cost_per_checkout"
        case skanCostPerCompleteTutorial = "skan_cost_per_complete_tutorial"
        case skanCostPerConversion = "skan_cost_per_conversion"
        case skanCostPerCreateGamerole = "skan_cost_per_create_gamerole"
        case skanCostPerCreateGroup = "skan_cost_per_create_group"
        case skanCostPerCtaAppInstall = "skan_cost_per_cta_app_install"
        case skanCostPerCtaConversion = "skan_cost_per_cta_conversion"
        case skanCostPerCtaPurchase = "skan_cost_per_cta_purchase"
        case skanCostPerCtaRegistration = "skan_cost_per_cta_registration"
        case skanCostPerInAppAdClick = "skan_cost_per_in_app_ad_click"
        case skanCostPerInAppAdImpr = "skan_cost_per_in_app_ad_impr"
        case skanCostPerJoinGroup = "skan_cost_per_join_group"
        case skanCostPerLaunchApp = "skan_cost_per_launch_app"
        case skanCostPerLoanApply = "skan_cost_per_loan_apply"
        case skanCostPerLoanCredit = "skan_cost_per_loan_credit"
        case skanCostPerLoanDisbursement = "skan_cost_per_loan_disbursement"
        case skanCostPerLogin = "skan_cost_per_login"
        case skanCostPerPurchase = "skan_cost_per_purchase"
        case skanCostPerRatings = "skan_cost_per_ratings"
        case skanCostPerRegistration = "skan_cost_per_registration"
        case skanCostPerResult = "skan_cost_per_result"
        case skanCostPerSalesLead = "skan_cost_per_sales_lead"
        case skanCostPerSearch = "skan_cost_per_search"
        case skanCostPerSpendCredits = "skan_cost_per_spend_credits"
        case skanCostPerStartTrial = "skan_cost_per_start_trial"
        case skanCostPerSubscribe = "skan_cost_per_subscribe"
        case skanCostPerTotalAchieveLevel = "skan_cost_per_total_achieve_level"
        case skanCostPerTotalAddToCart = "skan_cost_per_total_add_to_cart"
        case skanCostPerTotalAddToWishlist = "skan_cost_per_total_add_to_wishlist"
        case skanCostPerTotalCheckout = "skan_cost_per_total_checkout"
        case skanCostPerTotalCompleteTutorial = "skan_cost_per_total_complete_tutorial"
        case skanCostPerTotalCreateGamerole = "skan_cost_per_total_create_gamerole"
        case skanCostPerTotalCreateGroup = "skan_cost_per_total_create_group"
        case skanCostPerTotalInAppAdClick = "skan_cost_per_total_in_app_ad_click"
        case skanCostPerTotalInAppAdImpr = "skan_cost_per_total_in_app_ad_impr"
        case skanCostPerTotalJoinGroup = "skan_cost_per_total_join_group"
        case skanCostPerTotalLaunchApp = "skan_cost_per_total_launch_app"
        case skanCostPerTotalLoanApply = "skan_cost_per_total_loan_apply"
        case skanCostPerTotalLoanCredit = "skan_cost_per_total_loan_credit"
        case skanCostPerTotalLoanDisbursement = "skan_cost_per_total_loan_disbursement"
        case skanCostPerTotalLogin = "skan_cost_per_total_login"
        case skanCostPerTotalPurchase = "skan_cost_per_total_purchase"
        case skanCostPerTotalRatings = "skan_cost_per_total_ratings"
        case skanCostPerTotalRegistration = "skan_cost_per_total_registration"
        case skanCostPerTotalSalesLead = "skan_cost_per_total_sales_lead"
        case skanCostPerTotalSearch = "skan_cost_per_total_search"
        case skanCostPerTotalSpendCredits = "skan_cost_per_total_spend_credits"
        case skanCostPerTotalStartTrial = "skan_cost_per_total_start_trial"
        case skanCostPerTotalSubscribe = "skan_cost_per_total_subscribe"
        case skanCostPerTotalUnlockAchievement = "skan_cost_per_total_unlock_achievement"
        case skanCostPerTotalViewContent = "skan_cost_per_total_view_content"
        case skanCostPerUnlockAchievement = "skan_cost_per_unlock_achievement"
        case skanCostPerViewContent = "skan_cost_per_view_content"
        case skanCostPerVtaAppInstall = "skan_cost_per_vta_app_install"
        case skanCostPerVtaConversion = "skan_cost_per_vta_conversion"
        case skanCostPerVtaPurchase = "skan_cost_per_vta_purchase"
        case skanCostPerVtaRegistration = "skan_cost_per_vta_registration"
        case skanCostTotalAddPaymentInfo = "skan_cost_total_add_payment_info"
        case skanCreateGamerole = "skan_create_gamerole"
        case skanCreateGameroleRate = "skan_create_gamerole_rate"
        case skanCreateGroup = "skan_create_group"
        case skanCreateGroupRate = "skan_create_group_rate"
        case skanCtaAppInstall = "skan_cta_app_install"
        case skanCtaConversion = "skan_cta_conversion"
        case skanCtaPurchase = "skan_cta_purchase"
        case skanCtaRegistration = "skan_cta_registration"
        case skanInAppAdClick = "skan_in_app_ad_click"
        case skanInAppAdClickRate = "skan_in_app_ad_click_rate"
        case skanInAppAdImpr = "skan_in_app_ad_impr"
        case skanInAppAdImprRate = "skan_in_app_ad_impr_rate"
        case skanJoinGroup = "skan_join_group"
        case skanJoinGroupRate = "skan_join_group_rate"
        case skanLaunchApp = "skan_launch_app"
        case skanLaunchAppRate = "skan_launch_app_rate"
        case skanLoanApply = "skan_loan_apply"
        case skanLoanApplyRate = "skan_loan_apply_rate"
        case skanLoanCredit = "skan_loan_credit"
        case skanLoanCreditRate = "skan_loan_credit_rate"
        case skanLoanDisbursement = "skan_loan_disbursement"
        case skanLoanDisbursementRate = "skan_loan_disbursement_rate"
        case skanLogin = "skan_login"
        case skanLoginRate = "skan_login_rate"
        case skanPurchase = "skan_purchase"
        case skanPurchaseRate = "skan_purchase_rate"
        case skanRatings = "skan_ratings"
        case skanRatingsRate = "skan_ratings_rate"
        case skanRegistration = "skan_registration"
        case skanRegistrationRate = "skan_registration_rate"
        case skanResult = "skan_result"
        case skanResultRate = "skan_result_rate"
        case skanSalesLead = "skan_sales_lead"
        case skanSalesLeadRate = "skan_sales_lead_rate"
        case skanSearch = "skan_search"
        case skanSearchRate = "skan_search_rate"
        case skanSpendCredits = "skan_spend_credits"
        case skanSpendCreditsRate = "skan_spend_credits_rate"
        case skanStartTrial = "skan_start_trial"
        case skanStartTrialRate = "skan_start_trial_rate"
        case skanSubscribe = "skan_subscribe"
        case skanSubscribeRate = "skan_subscribe_rate"
        case skanTotalAchieveLevel = "skan_total_achieve_level"
        case skanTotalAchieveLevelValue = "skan_total_achieve_level_value"
        case skanTotalAddPaymentInfo = "skan_total_add_payment_info"
        case skanTotalAddToCart = "skan_total_add_to_cart"
        case skanTotalAddToCartValue = "skan_total_add_to_cart_value"
        case skanTotalAddToWishlist = "skan_total_add_to_wishlist"
        case skanTotalAddToWishlistValue = "skan_total_add_to_wishlist_value"
        case skanTotalCheckout = "skan_total_checkout"
        case skanTotalCheckoutValue = "skan_total_checkout_value"
        case skanTotalCompleteTutorial = "skan_total_complete_tutorial"
        case skanTotalCompleteTutorialValue = "skan_total_complete_tutorial_value"
        case skanTotalCreateGamerole = "skan_total_create_gamerole"
        case skanTotalCreateGameroleValue = "skan_total_create_gamerole_value"
        case skanTotalCreateGroup = "skan_total_create_group"
        case skanTotalCreateGroupValue = "skan_total_create_group_value"
        case skanTotalInAppAdClick = "skan_total_in_app_ad_click"
        case skanTotalInAppAdClickValue = "skan_total_in_app_ad_click_value"
        case skanTotalInAppAdImpr = "skan_total_in_app_ad_impr"
        case skanTotalInAppAdImprValue = "skan_total_in_app_ad_impr_value"
        case skanTotalJoinGroup = "skan_total_join_group"
        case skanTotalJoinGroupValue = "skan_total_join_group_value"
        case skanTotalLaunchApp = "skan_total_launch_app"
        case skanTotalLoanApply = "skan_total_loan_apply"
        case skanTotalLoanCredit = "skan_total_loan_credit"
        case skanTotalLoanDisbursement = "skan_total_loan_disbursement"
        case skanTotalLogin = "skan_total_login"
        case skanTotalPurchase = "skan_total_purchase"
        case skanTotalPurchaseValue = "skan_total_purchase_value"
        case skanTotalRatings = "skan_total_ratings"
        case skanTotalRatingsValue = "skan_total_ratings_value"
        case skanTotalRegistration = "skan_total_registration"
        case skanTotalRepetitiveActivePayRoas = "skan_total_repetitive_active_pay_roas"
        case skanTotalSalesLead = "skan_total_sales_lead"
        case skanTotalSalesLeadValue = "skan_total_sales_lead_value"
        case skanTotalSearch = "skan_total_search"
        case skanTotalSpendCredits = "skan_total_spend_credits"
        case skanTotalSpendCreditsValue = "skan_total_spend_credits_value"
        case skanTotalStartTrial = "skan_total_start_trial"
        case skanTotalSubscribe = "skan_total_subscribe"
        case skanTotalSubscribeValue = "skan_total_subscribe_value"
        case skanTotalUnlockAchievement = "skan_total_unlock_achievement"
        case skanTotalUnlockAchievementValue = "skan_total_unlock_achievement_value"
        case skanTotalViewContent = "skan_total_view_content"
        case skanTotalViewContentValue = "skan_total_view_content_value"
        case skanUnlockAchievement = "skan_unlock_achievement"
        case skanUnlockAchievementRate = "skan_unlock_achievement_rate"
        case skanViewContent = "skan_view_content"
        case skanViewContentRate = "skan_view_content_rate"
        case skanVtaAppInstall = "skan_vta_app_install"
        case skanVtaConversion = "skan_vta_conversion"
        case skanVtaPurchase = "skan_vta_purchase"
        case skanVtaRegistration = "skan_vta_registration"
        case soundUsageClicks = "sound_usage_clicks"
        case spend
        case spendCredits = "spend_credits"
        case spendCreditsRate = "spend_credits_rate"
        case startTrial = "start_trial"
        case startTrialRate = "start_trial_rate"
        case stitchClicks = "stitch_clicks"
        case subscribe
        case subscribeRate = "subscribe_rate"
        case totalAchieveLevel = "total_achieve_level"
        case totalAchieveLevelValue = "total_achieve_level_value"
        case totalActivePayRoas = "total_active_pay_roas"
        case totalAdImpressionEventsValue = "total_ad_impression_events_value"
        case totalAdImpressionRoas = "total_ad_impression_roas"
        case totalAddBillingValue = "total_add_billing_value"
        case totalAddPaymentInfo = "total_add_payment_info"
        case totalAddToWishlist = "total_add_to_wishlist"
        case totalAddToWishlistValue = "total_add_to_wishlist_value"
        case totalAppEventAddToCart = "total_app_event_add_to_cart"
        case totalAppEventAddToCartValue = "total_app_event_add_to_cart_value"
        case totalButtonClickValue = "total_button_click_value"
        case totalCheckout = "total_checkout"
        case totalCheckoutValue = "total_checkout_value"
        case totalCompletePaymentRate = "total_complete_payment_rate"
        case totalCompleteTutorial = "total_complete_tutorial"
        case totalCompleteTutorialValue = "total_complete_tutorial_value"
        case totalCreateGamerole = "total_create_gamerole"
        case totalCreateGameroleValue = "total_create_gamerole_value"
        case totalCreateGroup = "total_create_group"
        case totalCreateGroupValue = "total_create_group_value"
        case totalDay7Retention = "total_day7_retention"
        case totalDay7RetentionValue = "total_day7_retention_value"
        case totalDownloadStartValue = "total_download_start_value"
        case totalFormValue = "total_form_value"
        case totalInAppAdClick = "total_in_app_ad_click"
        case totalInAppAdClickValue = "total_in_app_ad_click_value"
        case totalInAppAdImpr = "total_in_app_ad_impr"
        case totalInAppAdImprValue = "total_in_app_ad_impr_value"
        case totalInitiateCheckoutValue = "total_initiate_checkout_value"
        case totalJoinGroup = "total_join_group"
        case totalJoinGroupValue = "total_join_group_value"
        case totalLandingPageView = "total_landing_page_view"
        case totalLaunchApp = "total_launch_app"
        case totalLoanApply = "total_loan_apply"
        case totalLoanCredit = "total_loan_credit"
        case totalLoanDisbursement = "total_loan_disbursement"
        case totalLogin = "total_login"
        case totalNextDayOpen = "total_next_day_open"
        case totalOnWebAddToWishlistValue = "total_on_web_add_to_wishlist_value"
        case totalOnWebOrderValue = "total_on_web_order_value"
        case totalOnWebSubscribeValue = "total_on_web_subscribe_value"
        case totalOnlineConsultValue = "total_online_consult_value"
        case totalOnsiteAddBillingValue = "total_onsite_add_billing_value"
        case totalOnsiteAddToWishlistValue = "total_onsite_add_to_wishlist_value"
        case totalOnsiteFormValue = "total_onsite_form_value"
        case totalOnsiteInitiateCheckoutCountValue = "total_onsite_initiate_checkout_count_value"
        case totalOnsiteOnWebCartValue = "total_onsite_on_web_cart_value"
        case totalOnsiteOnWebDetailValue = "total_onsite_on_web_detail_value"
        case totalOnsiteShoppingValue = "total_onsite_shopping_value"
        case totalPageEventSearchValue = "total_page_event_search_value"
        case totalPageViewContentEventsValue = "total_page_view_content_events_value"
        case totalPageview = "total_pageview"
        case totalPurchase = "total_purchase"
        case totalPurchaseRoasDay0 = "total_purchase_roas_day0"
        case totalPurchaseRoasDay2 = "total_purchase_roas_day2"
        case totalPurchaseRoasDay6 = "total_purchase_roas_day6"
        case totalPurchaseValue = "total_purchase_value"
        case totalPurchaseValueDay0 = "total_purchase_value_day0"
        case totalPurchaseValueDay2 = "total_purchase_value_day2"
        case totalPurchaseValueDay6 = "total_purchase_value_day6"
        case totalRatings = "total_ratings"
        case totalRatingsValue = "total_ratings_value"
        case totalRegistration = "total_registration"
        case totalSalesLead = "total_sales_lead"
        case totalSalesLeadValue = "total_sales_lead_value"
        case totalSearch = "total_search"
        case totalSpendCredits = "total_spend_credits"
        case totalSpendCreditsValue = "total_spend_credits_value"
        case totalStartTrial = "total_start_trial"
        case totalSubscribe = "total_subscribe"
        case totalSubscribeValue = "total_subscribe_value"
        case totalUnlockAchievement = "total_unlock_achievement"
        case totalUnlockAchievementValue = "total_unlock_achievement_value"
        case totalUserRegistrationValue = "total_user_registration_value"
        case totalValuePerPageview = "total_value_per_pageview"
        case totalViewContent = "total_view_content"
        case totalViewContentValue = "total_view_content_value"
        case totalWebEventAddToCartValue = "total_web_event_add_to_cart_value"
        case ttPlaylistVisit = "tt_playlist_visit"
        case ttPlaylistVisitRate = "tt_playlist_visit_rate"
        case uniqueAdImpressionEvents = "unique_ad_impression_events"
        case uniqueCustomAppEvents = "unique_custom_app_events"
        case unlockAchievement = "unlock_achievement"
        case unlockAchievementRate = "unlock_achievement_rate"
        case userRegistration = "user_registration"
        case userRegistrationRate = "user_registration_rate"
        case valuePerAdImpressionEvent = "value_per_ad_impression_event"
        case valuePerAddBilling = "value_per_add_billing"
        case valuePerButtonClick = "value_per_button_click"
        case valuePerCheckout = "value_per_checkout"
        case valuePerCompletePayment = "value_per_complete_payment"
        case valuePerCustomAppEvent = "value_per_custom_app_event"
        case valuePerCustomPageEvent = "value_per_custom_page_event"
        case valuePerDownloadStart = "value_per_download_start"
        case valuePerForm = "value_per_form"
        case valuePerInitiateCheckout = "value_per_initiate_checkout"
        case valuePerOfflineAddPaymentInfoEvent = "value_per_offline_add_payment_info_event"
        case valuePerOfflineAddToCartEvent = "value_per_offline_add_to_cart_event"
        case valuePerOfflineAddToWishlistEvent = "value_per_offline_add_to_wishlist_event"
        case valuePerOfflineClickButtonEvent = "value_per_offline_click_button_event"
        case valuePerOfflineCompleteRegistrationEvent = "value_per_offline_complete_registration_event"
        case valuePerOfflineContactEvent = "value_per_offline_contact_event"
        case valuePerOfflineDownloadEvent = "value_per_offline_download_event"
        case valuePerOfflineFormEvent = "value_per_offline_form_event"
        case valuePerOfflineInitiateCheckoutEvent = "value_per_offline_initiate_checkout_event"
        case valuePerOfflinePlaceOrderEvent = "value_per_offline_place_order_event"
        case valuePerOfflineSearchEvent = "value_per_offline_search_event"
        case valuePerOfflineShoppingEvent = "value_per_offline_shopping_event"
        case valuePerOfflineSubscribeEvent = "value_per_offline_subscribe_event"
        case valuePerOfflineViewContentEvent = "value_per_offline_view_content_event"
        case valuePerOnWebAddToWishlist = "value_per_on_web_add_to_wishlist"
        case valuePerOnWebOrder = "value_per_on_web_order"
        case valuePerOnWebSubscribe = "value_per_on_web_subscribe"
        case valuePerOnlineConsult = "value_per_online_consult"
        case valuePerOnsiteAddBilling = "value_per_onsite_add_billing"
        case valuePerOnsiteAddToWishlist = "value_per_onsite_add_to_wishlist"
        case valuePerOnsiteForm = "value_per_onsite_form"
        case valuePerOnsiteInitiateCheckoutCount = "value_per_onsite_initiate_checkout_count"
        case valuePerOnsiteOnWebCart = "value_per_onsite_on_web_cart"
        case valuePerOnsiteOnWebDetail = "value_per_onsite_on_web_detail"
        case valuePerOnsiteShopping = "value_per_onsite_shopping"
        case valuePerPageContentViewEvent = "value_per_page_content_view_event"
        case valuePerPageEventSearch = "value_per_page_event_search"
        case valuePerTotalAchieveLevel = "value_per_total_achieve_level"
        case valuePerTotalAddToWishlist = "value_per_total_add_to_wishlist"
        case valuePerTotalAppEventAddToCart = "value_per_total_app_event_add_to_cart"
        case valuePerTotalCompleteTutorial = "value_per_total_complete_tutorial"
        case valuePerTotalCreateGamerole = "value_per_total_create_gamerole"
        case valuePerTotalCreateGroup = "value_per_total_create_group"
        case valuePerTotalDay7Retention = "value_per_total_day7_retention"
        case valuePerTotalInAppAdClick = "value_per_total_in_app_ad_click"
        case valuePerTotalInAppAdImpr = "value_per_total_in_app_ad_impr"
        case valuePerTotalJoinGroup = "value_per_total_join_group"
        case valuePerTotalPurchase = "value_per_total_purchase"
        case valuePerTotalRatings = "value_per_total_ratings"
        case valuePerTotalSalesLead = "value_per_total_sales_lead"
        case valuePerTotalSpendCredits = "value_per_total_spend_credits"
        case valuePerTotalSubscribe = "value_per_total_subscribe"
        case valuePerTotalUnlockAchievement = "value_per_total_unlock_achievement"
        case valuePerTotalViewContent = "value_per_total_view_content"
        case valuePerUserRegistration = "value_per_user_registration"
        case valuePerWebEventAddToCart = "value_per_web_event_add_to_cart"
        case videoPlayActions = "video_play_actions"
        case videoViewsP100 = "video_views_p100"
        case videoViewsP25 = "video_views_p25"
        case videoViewsP50 = "video_views_p50"
        case videoViewsP75 = "video_views_p75"
        case videoWatched2S = "video_watched_2s"
        case videoWatched6S = "video_watched_6s"
        case viewContent = "view_content"
        case viewContentRate = "view_content_rate"
        case vtaAppInstall = "vta_app_install"
        case vtaCompletePayment = "vta_complete_payment"
        case vtaCompletePaymentRoas = "vta_complete_payment_roas"
        case vtaCompletePaymentValue = "vta_complete_payment_value"
        case vtaConversion = "vta_conversion"
        case vtaPurchase = "vta_purchase"
        case vtaRegistration = "vta_registration"
        case webEventAddToCart = "web_event_add_to_cart"
        case webEventAddToCartRate = "web_event_add_to_cart_rate"
        case websiteApplicationApproval = "website_application_approval"
        case websiteApplicationApprovalRate = "website_application_approval_rate"
        case websiteCostPerApplicationApproval = "website_cost_per_application_approval"
        case websiteCostPerCtaPurchase = "website_cost_per_cta_purchase"
        case websiteCostPerCustomizeProduct = "website_cost_per_customize_product"
        case websiteCostPerEngagedSession = "website_cost_per_engaged_session"
        case websiteCostPerFindLocation = "website_cost_per_find_location"
        case websiteCostPerSchedule = "website_cost_per_schedule"
        case websiteCostPerStartTrial = "website_cost_per_start_trial"
        case websiteCostPerSubmitApplication = "website_cost_per_submit_application"
        case websiteCtaPurchase = "website_cta_purchase"
        case websiteCtaPurchaseRoas = "website_cta_purchase_roas"
        case websiteCtaPurchaseValue = "website_cta_purchase_value"
        case websiteCustomizeProductRate = "website_customize_product_rate"
        case websiteEngagedSessionRate = "website_engaged_session_rate"
        case websiteFindLocationRate = "website_find_location_rate"
        case websiteScheduleRate = "website_schedule_rate"
        case websiteStartTrialRate = "website_start_trial_rate"
        case websiteSubmitApplicationRate = "website_submit_application_rate"
        case websiteTotalApplicationApprovalValue = "website_total_application_approval_value"
        case websiteTotalCustomizeProduct = "website_total_customize_product"
        case websiteTotalCustomizeProductValue = "website_total_customize_product_value"
        case websiteTotalEngagedSession = "website_total_engaged_session"
        case websiteTotalFindLocation = "website_total_find_location"
        case websiteTotalFindLocationValue = "website_total_find_location_value"
        case websiteTotalSchedule = "website_total_schedule"
        case websiteTotalScheduleValue = "website_total_schedule_value"
        case websiteTotalStartTrial = "website_total_start_trial"
        case websiteTotalStartTrialValue = "website_total_start_trial_value"
        case websiteTotalSubmitApplication = "website_total_submit_application"
        case websiteTotalSubmitApplicationValue = "website_total_submit_application_value"
        case websiteValuePerApplicationApproval = "website_value_per_application_approval"
        case websiteValuePerCustomizeProduct = "website_value_per_customize_product"
        case websiteValuePerFindLocation = "website_value_per_find_location"
        case websiteValuePerSchedule = "website_value_per_schedule"
        case websiteValuePerStartTrial = "website_value_per_start_trial"
        case websiteValuePerSubmitApplication = "website_value_per_submit_application"
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery {
    public enum SortType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Overview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}
