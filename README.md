# tiktok-business

An unofficial interface for the TikTok API. Not affiliated with or endorsed by TikTok.

TikTok's API for Business (the Marketing API v1.3) in Swift.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/tiktok-business", branch: "main")`
- `.product(name: "TikTok Business", package: "tiktok-business")`
- `.product(name: "TikTok Business HTTP Client", package: "tiktok-business")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "TikTok Business Test Support", package: "tiktok-business")`

## Products

- `TikTok Business` (library)
- `TikTok Business HTTP Client` (library)
- `TikTok Business Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `TikTokBusinessContracts1.Ad`

- `create(_:)`: `POST /open_api/v1.3/ad/create/`
- `get(_:)`: `GET /open_api/v1.3/ad/get/`
- `update(_:)`: `POST /open_api/v1.3/ad/update/`

### `TikTokBusinessContracts1.Ad.Aco`

- `create(_:)`: `POST /open_api/v1.3/ad/aco/create/`
- `get(_:)`: `GET /open_api/v1.3/ad/aco/get/`
- `update(_:)`: `POST /open_api/v1.3/ad/aco/update/`

### `TikTokBusinessContracts1.Ad.Aco.MaterialStatus`

- `update(_:)`: `POST /open_api/v1.3/ad/aco/material_status/update/`

### `TikTokBusinessContracts1.Ad.Status`

- `update(_:)`: `POST /open_api/v1.3/ad/status/update/`

### `TikTokBusinessContracts1.Adgroup`

- `create(_:)`: `POST /open_api/v1.3/adgroup/create/`
- `get(_:)`: `GET /open_api/v1.3/adgroup/get/`
- `update(_:)`: `POST /open_api/v1.3/adgroup/update/`
- `quota(_:)`: `GET /open_api/v1.3/adgroup/quota/`

### `TikTokBusinessContracts1.Adgroup.Status`

- `update(_:)`: `POST /open_api/v1.3/adgroup/status/update/`

### `TikTokBusinessContracts1.Advertiser`

- `info(_:)`: `GET /open_api/v1.3/advertiser/info/`
- `update(_:)`: `POST /open_api/v1.3/advertiser/update/`

### `TikTokBusinessContracts1.Advertiser.Balance`

- `get(_:)`: `GET /open_api/v1.3/advertiser/balance/get/`

### `TikTokBusinessContracts1.Advertiser.Transaction`

- `get(_:)`: `GET /open_api/v1.3/advertiser/transaction/get/`

### `TikTokBusinessContracts1.Bc`

- `create(_:)`: `POST /open_api/v1.3/bc/create/`
- `get(_:)`: `GET /open_api/v1.3/bc/get/`
- `transfer(_:)`: `POST /open_api/v1.3/bc/transfer/`

### `TikTokBusinessContracts1.Bc.Account.Transaction`

- `get(_:)`: `GET /open_api/v1.3/bc/account/transaction/get/`

### `TikTokBusinessContracts1.Bc.Advertiser`

- `create(_:)`: `POST /open_api/v1.3/bc/advertiser/create/`

### `TikTokBusinessContracts1.Bc.Asset`

- `assign(_:)`: `POST /open_api/v1.3/bc/asset/assign/`
- `get(_:)`: `GET /open_api/v1.3/bc/asset/get/`
- `unassign(_:)`: `POST /open_api/v1.3/bc/asset/unassign/`

### `TikTokBusinessContracts1.Bc.Asset.Admin`

- `delete(_:)`: `POST /open_api/v1.3/bc/asset/admin/delete/`
- `get(_:)`: `GET /open_api/v1.3/bc/asset/admin/get/`

### `TikTokBusinessContracts1.Bc.Asset.Member`

- `get(_:)`: `GET /open_api/v1.3/bc/asset/member/get/`

### `TikTokBusinessContracts1.Bc.Asset.Partner`

- `get(_:)`: `GET /open_api/v1.3/bc/asset/partner/get/`

### `TikTokBusinessContracts1.Bc.AssetGroup`

- `create(_:)`: `POST /open_api/v1.3/bc/asset_group/create/`
- `delete(_:)`: `POST /open_api/v1.3/bc/asset_group/delete/`
- `get(_:)`: `GET /open_api/v1.3/bc/asset_group/get/`
- `list(_:)`: `GET /open_api/v1.3/bc/asset_group/list/`
- `update(_:)`: `POST /open_api/v1.3/bc/asset_group/update/`

### `TikTokBusinessContracts1.Bc.Balance`

- `get(_:)`: `GET /open_api/v1.3/bc/balance/get/`

### `TikTokBusinessContracts1.Bc.BillingGroup`

- `create(_:)`: `POST /open_api/v1.3/bc/billing_group/create/`
- `get(_:)`: `GET /open_api/v1.3/bc/billing_group/get/`
- `update(_:)`: `POST /open_api/v1.3/bc/billing_group/update/`

### `TikTokBusinessContracts1.Bc.Image`

- `upload(_:)`: `POST /open_api/v1.3/bc/image/upload/`

### `TikTokBusinessContracts1.Bc.Invoice.Unpaid`

- `get(_:)`: `GET /open_api/v1.3/bc/invoice/unpaid/get/`

### `TikTokBusinessContracts1.Bc.Member`

- `assign(_:)`: `POST /open_api/v1.3/bc/member/assign/`
- `delete(_:)`: `POST /open_api/v1.3/bc/member/delete/`
- `get(_:)`: `GET /open_api/v1.3/bc/member/get/`
- `invite(_:)`: `POST /open_api/v1.3/bc/member/invite/`
- `update(_:)`: `POST /open_api/v1.3/bc/member/update/`

### `TikTokBusinessContracts1.Bc.Partner`

- `add(_:)`: `POST /open_api/v1.3/bc/partner/add/`
- `delete(_:)`: `POST /open_api/v1.3/bc/partner/delete/`
- `get(_:)`: `GET /open_api/v1.3/bc/partner/get/`

### `TikTokBusinessContracts1.Bc.Partner.Asset`

- `delete(_:)`: `POST /open_api/v1.3/bc/partner/asset/delete/`
- `get(_:)`: `GET /open_api/v1.3/bc/partner/asset/get/`

### `TikTokBusinessContracts1.Bc.Pixel`

- `transfer(_:)`: `POST /open_api/v1.3/bc/pixel/transfer/`

### `TikTokBusinessContracts1.Bc.Pixel.Link`

- `get(_:)`: `GET /open_api/v1.3/bc/pixel/link/get/`
- `update(_:)`: `POST /open_api/v1.3/bc/pixel/link/update/`

### `TikTokBusinessContracts1.Bc.Transaction`

- `get(_:)`: `GET /open_api/v1.3/bc/transaction/get/`

### `TikTokBusinessContracts1.Campaign`

- `create(_:)`: `POST /open_api/v1.3/campaign/create/`
- `get(_:)`: `GET /open_api/v1.3/campaign/get/`
- `update(_:)`: `POST /open_api/v1.3/campaign/update/`

### `TikTokBusinessContracts1.Campaign.GmvMax`

- `create(_:)`: `POST /open_api/v1.3/campaign/gmv_max/create/`
- `info(_:)`: `GET /open_api/v1.3/campaign/gmv_max/info/`
- `update(_:)`: `POST /open_api/v1.3/campaign/gmv_max/update/`

### `TikTokBusinessContracts1.Campaign.GmvMax.Session`

- `create(_:)`: `POST /open_api/v1.3/campaign/gmv_max/session/create/`
- `delete(_:)`: `POST /open_api/v1.3/campaign/gmv_max/session/delete/`
- `get(_:)`: `GET /open_api/v1.3/campaign/gmv_max/session/get/`
- `list(_:)`: `GET /open_api/v1.3/campaign/gmv_max/session/list/`
- `update(_:)`: `POST /open_api/v1.3/campaign/gmv_max/session/update/`

### `TikTokBusinessContracts1.Campaign.Status`

- `update(_:)`: `POST /open_api/v1.3/campaign/status/update/`

### `TikTokBusinessContracts1.File.Image.Ad`

- `info(_:)`: `GET /open_api/v1.3/file/image/ad/info/`
- `upload(_:)`: `POST /open_api/v1.3/file/image/ad/upload/`

### `TikTokBusinessContracts1.File.Video.Ad`

- `info(_:)`: `GET /open_api/v1.3/file/video/ad/info/`
- `search(_:)`: `GET /open_api/v1.3/file/video/ad/search/`
- `upload(_:)`: `POST /open_api/v1.3/file/video/ad/upload/`

### `TikTokBusinessContracts1.Identity`

- `create(_:)`: `POST /open_api/v1.3/identity/create/`
- `get(_:)`: `GET /open_api/v1.3/identity/get/`

### `TikTokBusinessContracts1.Identity.Video`

- `info(_:)`: `GET /open_api/v1.3/identity/video/info/`

### `TikTokBusinessContracts1.Oauth2`

- `accessToken(_:)`: `POST /open_api/v1.3/oauth2/access_token/`

### `TikTokBusinessContracts1.Oauth2.Advertiser`

- `get(_:)`: `GET /open_api/v1.3/oauth2/advertiser/get/`

### `TikTokBusinessContracts1.Pixel`

- `batch(_:)`: `POST /open_api/v1.3/pixel/batch/`
- `track(_:)`: `POST /open_api/v1.3/pixel/track/`
- `create(_:)`: `POST /open_api/v1.3/pixel/create/`
- `list(_:)`: `GET /open_api/v1.3/pixel/list/`
- `update(_:)`: `POST /open_api/v1.3/pixel/update/`

### `TikTokBusinessContracts1.Pixel.Event`

- `create(_:)`: `POST /open_api/v1.3/pixel/event/create/`
- `delete(_:)`: `POST /open_api/v1.3/pixel/event/delete/`
- `stats(_:)`: `GET /open_api/v1.3/pixel/event/stats/`
- `update(_:)`: `POST /open_api/v1.3/pixel/event/update/`

### `TikTokBusinessContracts1.Tool`

- `deviceModel(_:)`: `GET /open_api/v1.3/tool/device_model/`
- `interestCategory(_:)`: `GET /open_api/v1.3/tool/interest_category/`
- `language(_:)`: `GET /open_api/v1.3/tool/language/`
- `region(_:)`: `GET /open_api/v1.3/tool/region/`
- `actionCategory(_:)`: `GET /open_api/v1.3/tool/action_category/`
- `carrier(_:)`: `GET /open_api/v1.3/tool/carrier/`
- `openUrl(_:)`: `GET /open_api/v1.3/tool/open_url/`
- `osVersion(_:)`: `GET /open_api/v1.3/tool/os_version/`
- `phoneRegionCode(_:)`: `GET /open_api/v1.3/tool/phone_region_code/`
- `timezone(_:)`: `GET /open_api/v1.3/tool/timezone/`
- `urlValidate(_:)`: `GET /open_api/v1.3/tool/url_validate/`
- `vboStatus(_:)`: `GET /open_api/v1.3/tool/vbo_status/`

### `TikTokBusinessContracts1.Tool.Bid`

- `recommend(_:)`: `POST /open_api/v1.3/tool/bid/recommend/`

### `TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize`

- `status(_:)`: `GET /open_api/v1.3/tool/brand_safety/partner/authorize/status/`

### `TikTokBusinessContracts1.Tool.ContextualTag`

- `get(_:)`: `GET /open_api/v1.3/tool/contextual_tag/get/`
- `info(_:)`: `GET /open_api/v1.3/tool/contextual_tag/info/`

### `TikTokBusinessContracts1.Tool.Diagnosis.Search`

- `health(_:)`: `GET /open_api/v1.3/tool/diagnosis/search/health/`

### `TikTokBusinessContracts1.Tool.Hashtag`

- `get(_:)`: `GET /open_api/v1.3/tool/hashtag/get/`
- `recommend(_:)`: `GET /open_api/v1.3/tool/hashtag/recommend/`

### `TikTokBusinessContracts1.Tool.InterestKeyword`

- `recommend(_:)`: `GET /open_api/v1.3/tool/interest_keyword/recommend/`
- `get(_:)`: `GET /open_api/v1.3/tool/interest_keyword/get/`

### `TikTokBusinessContracts1.Tool.Targeting`

- `info(_:)`: `POST /open_api/v1.3/tool/targeting/info/`
- `list(_:)`: `GET /open_api/v1.3/tool/targeting/list/`
- `search(_:)`: `POST /open_api/v1.3/tool/targeting/search/`

### `TikTokBusinessContracts1.Tool.TargetingCategory`

- `recommend(_:)`: `POST /open_api/v1.3/tool/targeting_category/recommend/`

### `TikTokBusinessContracts2.App`

- `create(_:)`: `POST /open_api/v1.3/app/create/`
- `info(_:)`: `GET /open_api/v1.3/app/info/`
- `list(_:)`: `GET /open_api/v1.3/app/list/`
- `update(_:)`: `POST /open_api/v1.3/app/update/`

### `TikTokBusinessContracts2.App.OptimizationEvent`

- `callAsFunction(_:)`: `GET /open_api/v1.3/app/optimization_event/`
- `retargeting(_:)`: `GET /open_api/v1.3/app/optimization_event/retargeting/`

### `TikTokBusinessContracts2.Audience.Insight`

- `overlap(_:)`: `GET /open_api/v1.3/audience/insight/overlap/`

### `TikTokBusinessContracts2.Blockedword`

- `check(_:)`: `GET /open_api/v1.3/blockedword/check/`
- `create(_:)`: `POST /open_api/v1.3/blockedword/create/`
- `delete(_:)`: `POST /open_api/v1.3/blockedword/delete/`
- `list(_:)`: `GET /open_api/v1.3/blockedword/list/`
- `update(_:)`: `POST /open_api/v1.3/blockedword/update/`

### `TikTokBusinessContracts2.Blockedword.Task`

- `check(_:)`: `GET /open_api/v1.3/blockedword/task/check/`
- `create(_:)`: `POST /open_api/v1.3/blockedword/task/create/`

### `TikTokBusinessContracts2.Catalog`

- `capitalize(_:)`: `POST /open_api/v1.3/catalog/capitalize/`
- `create(_:)`: `POST /open_api/v1.3/catalog/create/`
- `delete(_:)`: `POST /open_api/v1.3/catalog/delete/`
- `get(_:)`: `GET /open_api/v1.3/catalog/get/`
- `overview(_:)`: `GET /open_api/v1.3/catalog/overview/`
- `update(_:)`: `POST /open_api/v1.3/catalog/update/`

### `TikTokBusinessContracts2.Catalog.AvailableCountry`

- `get(_:)`: `GET /open_api/v1.3/catalog/available_country/get/`

### `TikTokBusinessContracts2.Catalog.Eventsource`

- `bind(_:)`: `POST /open_api/v1.3/catalog/eventsource/bind/`
- `unbind(_:)`: `POST /open_api/v1.3/catalog/eventsource/unbind/`

### `TikTokBusinessContracts2.Catalog.EventsourceBind`

- `get(_:)`: `GET /open_api/v1.3/catalog/eventsource_bind/get/`

### `TikTokBusinessContracts2.Catalog.Feed`

- `create(_:)`: `POST /open_api/v1.3/catalog/feed/create/`
- `delete(_:)`: `POST /open_api/v1.3/catalog/feed/delete/`
- `get(_:)`: `GET /open_api/v1.3/catalog/feed/get/`
- `log(_:)`: `GET /open_api/v1.3/catalog/feed/log/`
- `update(_:)`: `POST /open_api/v1.3/catalog/feed/update/`

### `TikTokBusinessContracts2.Catalog.Lexicon`

- `get(_:)`: `GET /open_api/v1.3/catalog/lexicon/get/`

### `TikTokBusinessContracts2.Catalog.LocationCurrency`

- `get()`: `GET /open_api/v1.3/catalog/location_currency/get/`

### `TikTokBusinessContracts2.Catalog.ProductValue`

- `delete(_:)`: `POST /open_api/v1.3/catalog/product/delete/`
- `file(_:)`: `POST /open_api/v1.3/catalog/product/file/`
- `log(_:)`: `GET /open_api/v1.3/catalog/product/log/`

### `TikTokBusinessContracts2.Catalog.Set`

- `delete(_:)`: `POST /open_api/v1.3/catalog/set/delete/`
- `get(_:)`: `GET /open_api/v1.3/catalog/set/get/`
- `update(_:)`: `POST /open_api/v1.3/catalog/set/update/`

### `TikTokBusinessContracts2.Catalog.Set.ProductValue`

- `get(_:)`: `GET /open_api/v1.3/catalog/set/product/get/`

### `TikTokBusinessContracts2.Catalog.Video`

- `delete(_:)`: `POST /open_api/v1.3/catalog/video/delete/`
- `file(_:)`: `POST /open_api/v1.3/catalog/video/file/`
- `get(_:)`: `GET /open_api/v1.3/catalog/video/get/`

### `TikTokBusinessContracts2.Comment`

- `delete(_:)`: `POST /open_api/v1.3/comment/delete/`
- `list(_:)`: `GET /open_api/v1.3/comment/list/`
- `post(_:)`: `POST /open_api/v1.3/comment/post/`
- `reference(_:)`: `GET /open_api/v1.3/comment/reference/`

### `TikTokBusinessContracts2.Comment.Status`

- `update(_:)`: `POST /open_api/v1.3/comment/status/update/`

### `TikTokBusinessContracts2.Comment.Task`

- `check(_:)`: `GET /open_api/v1.3/comment/task/check/`
- `create(_:)`: `POST /open_api/v1.3/comment/task/create/`

### `TikTokBusinessContracts2.Creative.Asset`

- `delete(_:)`: `POST /open_api/v1.3/creative/asset/delete/`
- `share(_:)`: `POST /open_api/v1.3/creative/asset/share/`

### `TikTokBusinessContracts2.Creative.Image`

- `edit(_:)`: `POST /open_api/v1.3/creative/image/edit/`

### `TikTokBusinessContracts2.Creative.Portfolio`

- `create(_:)`: `POST /open_api/v1.3/creative/portfolio/create/`
- `get(_:)`: `GET /open_api/v1.3/creative/portfolio/get/`
- `list(_:)`: `GET /open_api/v1.3/creative/portfolio/list/`

### `TikTokBusinessContracts2.Creative.ShareableLink`

- `create(_:)`: `POST /open_api/v1.3/creative/shareable_link/create/`

### `TikTokBusinessContracts2.Creative.SmartText`

- `generate(_:)`: `POST /open_api/v1.3/creative/smart_text/generate/`

### `TikTokBusinessContracts2.Discovery`

- `detail(_:)`: `GET /open_api/v1.3/discovery/detail/`
- `trendingList(_:)`: `GET /open_api/v1.3/discovery/trending_list/`

### `TikTokBusinessContracts2.Dmp.CustomAudience`

- `create(_:)`: `POST /open_api/v1.3/dmp/custom_audience/create/`
- `delete(_:)`: `POST /open_api/v1.3/dmp/custom_audience/delete/`
- `get(_:)`: `GET /open_api/v1.3/dmp/custom_audience/get/`
- `list(_:)`: `GET /open_api/v1.3/dmp/custom_audience/list/`
- `update(_:)`: `POST /open_api/v1.3/dmp/custom_audience/update/`

### `TikTokBusinessContracts2.Dmp.CustomAudience.Apply`

- `callAsFunction(_:)`: `POST /open_api/v1.3/dmp/custom_audience/apply/`
- `log(_:)`: `GET /open_api/v1.3/dmp/custom_audience/apply/log/`

### `TikTokBusinessContracts2.Dmp.CustomAudience.File`

- `upload(_:)`: `POST /open_api/v1.3/dmp/custom_audience/file/upload/`

### `TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike`

- `create(_:)`: `POST /open_api/v1.3/dmp/custom_audience/lookalike/create/`
- `update(_:)`: `POST /open_api/v1.3/dmp/custom_audience/lookalike/update/`

### `TikTokBusinessContracts2.Dmp.CustomAudience.Rule`

- `create(_:)`: `POST /open_api/v1.3/dmp/custom_audience/rule/create/`

### `TikTokBusinessContracts2.Dmp.CustomAudience.Share`

- `callAsFunction(_:)`: `POST /open_api/v1.3/dmp/custom_audience/share/`
- `cancel(_:)`: `POST /open_api/v1.3/dmp/custom_audience/share/cancel/`
- `log(_:)`: `GET /open_api/v1.3/dmp/custom_audience/share/log/`

### `TikTokBusinessContracts2.Dmp.SavedAudience`

- `create(_:)`: `POST /open_api/v1.3/dmp/saved_audience/create/`
- `delete(_:)`: `POST /open_api/v1.3/dmp/saved_audience/delete/`
- `list(_:)`: `GET /open_api/v1.3/dmp/saved_audience/list/`

### `TikTokBusinessContracts2.GmvMax.Bid`

- `recommend(_:)`: `GET /open_api/v1.3/gmv_max/bid/recommend/`

### `TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList`

- `get(_:)`: `GET /open_api/v1.3/gmv_max/custom_anchor_video_list/get/`

### `TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization`

- `create(_:)`: `POST /open_api/v1.3/gmv_max/exclusive_authorization/create/`
- `get(_:)`: `GET /open_api/v1.3/gmv_max/exclusive_authorization/get/`

### `TikTokBusinessContracts2.GmvMax.Identity`

- `get(_:)`: `GET /open_api/v1.3/gmv_max/identity/get/`

### `TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds`

- `list(_:)`: `GET /open_api/v1.3/gmv_max/occupied_custom_shop_ads/list/`

### `TikTokBusinessContracts2.GmvMax.Report`

- `get(_:)`: `GET /open_api/v1.3/gmv_max/report/get/`

### `TikTokBusinessContracts2.GmvMax.Store`

- `list(_:)`: `GET /open_api/v1.3/gmv_max/store/list/`
- `shopAdUsageCheck(_:)`: `GET /open_api/v1.3/gmv_max/store/shop_ad_usage_check/`

### `TikTokBusinessContracts2.GmvMax.Video`

- `get(_:)`: `GET /open_api/v1.3/gmv_max/video/get/`

### `TikTokBusinessContracts2.Offline`

- `create(_:)`: `POST /open_api/v1.3/offline/create/`
- `delete(_:)`: `POST /open_api/v1.3/offline/delete/`
- `get(_:)`: `GET /open_api/v1.3/offline/get/`
- `update(_:)`: `POST /open_api/v1.3/offline/update/`

### `TikTokBusinessContracts2.Optimizer.Rule`

- `batchBind(_:)`: `POST /open_api/v1.3/optimizer/rule/batch_bind/`
- `create(_:)`: `POST /open_api/v1.3/optimizer/rule/create/`
- `get(_:)`: `GET /open_api/v1.3/optimizer/rule/get/`
- `list(_:)`: `GET /open_api/v1.3/optimizer/rule/list/`
- `update(_:)`: `POST /open_api/v1.3/optimizer/rule/update/`

### `TikTokBusinessContracts2.Optimizer.Rule.Result`

- `get(_:)`: `GET /open_api/v1.3/optimizer/rule/result/get/`
- `list(_:)`: `GET /open_api/v1.3/optimizer/rule/result/list/`

### `TikTokBusinessContracts2.PangleAudiencePackage`

- `get(_:)`: `GET /open_api/v1.3/pangle_audience_package/get/`

### `TikTokBusinessContracts2.PangleBlockList`

- `get(_:)`: `GET /open_api/v1.3/pangle_block_list/get/`
- `update(_:)`: `POST /open_api/v1.3/pangle_block_list/update/`

### `TikTokBusinessContracts3.Playable`

- `delete(_:)`: `POST /open_api/v1.3/playable/delete/`
- `get(_:)`: `GET /open_api/v1.3/playable/get/`
- `save(_:)`: `POST /open_api/v1.3/playable/save/`
- `upload(_:)`: `POST /open_api/v1.3/playable/upload/`
- `validate(_:)`: `GET /open_api/v1.3/playable/validate/`

### `TikTokBusinessContracts3.Report.Integrated`

- `get(_:)`: `GET /open_api/v1.3/report/integrated/get/`

### `TikTokBusinessContracts3.Report.Task`

- `cancel(_:)`: `POST /open_api/v1.3/report/task/cancel/`
- `check(_:)`: `GET /open_api/v1.3/report/task/check/`
- `create(_:)`: `POST /open_api/v1.3/report/task/create/`

### `TikTokBusinessContracts3.Search`

- `region(_:)`: `GET /open_api/v1.3/search/region/`

### `TikTokBusinessContracts3.SmartPlus.Ad`

- `appeal(_:)`: `POST /open_api/v1.3/smart_plus/ad/appeal/`
- `create(_:)`: `POST /open_api/v1.3/smart_plus/ad/create/`
- `get(_:)`: `GET /open_api/v1.3/smart_plus/ad/get/`
- `reviewInfo(_:)`: `GET /open_api/v1.3/smart_plus/ad/review_info/`
- `update(_:)`: `POST /open_api/v1.3/smart_plus/ad/update/`

### `TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus`

- `update(_:)`: `POST /open_api/v1.3/smart_plus/ad/material_status/update/`

### `TikTokBusinessContracts3.SmartPlus.Ad.Status`

- `update(_:)`: `POST /open_api/v1.3/smart_plus/ad/status/update/`

### `TikTokBusinessContracts3.SmartPlus.Adgroup`

- `create(_:)`: `POST /open_api/v1.3/smart_plus/adgroup/create/`
- `get(_:)`: `GET /open_api/v1.3/smart_plus/adgroup/get/`
- `update(_:)`: `POST /open_api/v1.3/smart_plus/adgroup/update/`

### `TikTokBusinessContracts3.SmartPlus.Adgroup.Status`

- `update(_:)`: `POST /open_api/v1.3/smart_plus/adgroup/status/update/`

### `TikTokBusinessContracts3.SmartPlus.Campaign`

- `create(_:)`: `POST /open_api/v1.3/smart_plus/campaign/create/`
- `get(_:)`: `GET /open_api/v1.3/smart_plus/campaign/get/`
- `update(_:)`: `POST /open_api/v1.3/smart_plus/campaign/update/`

### `TikTokBusinessContracts3.SmartPlus.Campaign.Status`

- `update(_:)`: `POST /open_api/v1.3/smart_plus/campaign/status/update/`

### `TikTokBusinessContracts3.SmartPlus.Material`

- `reviewInfo(_:)`: `GET /open_api/v1.3/smart_plus/material/review_info/`

### `TikTokBusinessContracts3.SmartPlus.MaterialReport`

- `breakdown(_:)`: `GET /open_api/v1.3/smart_plus/material_report/breakdown/`
- `overview(_:)`: `GET /open_api/v1.3/smart_plus/material_report/overview/`

### `TikTokBusinessContracts3.Term`

- `check(_:)`: `GET /open_api/v1.3/term/check/`
- `confirm(_:)`: `POST /open_api/v1.3/term/confirm/`
- `get(_:)`: `GET /open_api/v1.3/term/get/`

## Laws

- `TikTok.Business.API.Laws.reads(_:)`

## Left out

- The address where a user gives an app access, and the call that ends an access token (`/oauth2/revoke_token/`): TikTok's repository holds neither. TikTok shows the first in the settings of the app; `oauth2.accessToken(appId:authCode:secret:)` then trades the code it gives for a token.
- TikTok's Organic API (accounts, mentions, creators), except the two `discovery` calls, and its Business Messaging API: TikTok publishes no description of them under an open licence.
- The calls for leads. They are not in TikTok's repository.
- What TikTok added after 27 February 2026, the date of the newest commit of that repository. Its documentation has moved on since.
- The types of what a reply holds. The descriptions give none, so `data` is JSON. For 162 of the 240 calls they do name its members: there `data` has a property for each name, whose value is JSON, and `additional` holds every other member. For the other 78 `data` is one JSON value, and for the token call it has `accessToken` and `refreshToken`.
- A type for barcodes. `/catalog/product/delete/` takes lists of ids and no barcode: the field `gtin` stands only in TikTok's own rules for a list that its server fills in by itself.
- Waiting and trying again after `limited`. TikTok's answer does not say how long to wait.

## Notice

### Calls that spend or move money

These act on a real advertiser's money as soon as they are sent. TikTok's status update of a campaign, an ad group or an ad starts or stops its spending.

- `campaign`, `adgroup`, `ad`: `create`, `update`, `status.update`; `ad.aco`: `create`, `update`, `materialStatus.update`.
- `smartPlus.campaign`, `smartPlus.adgroup`, `smartPlus.ad`: `create`, `update`, `status.update`; `smartPlus.ad.materialStatus.update`.
- `campaign.gmvMax`: `create`, `update`; `campaign.gmvMax.session`: `create`, `update`, `delete`.
- `bc.transfer`: moves money between accounts.
- `bc.billingGroup`: `create`, `update`; `bc.advertiser.create`; `advertiser.update`, which also sets the budgets of advertisers.
- `optimizer.rule`: `create`, `update`, `batchBind`. A rule can raise a budget by itself.

A call that failed as `unreachable` or `unreadable` may still have been carried out. Look before you send it again.

### Manual campaigns from 1 January 2027

From 1 January 2027 `campaign.create`, `adgroup.create` and `ad.create`, and TikTok's calls that copy them, no longer accept the older manual campaigns (TikTok's name: non-Search Legacy Manual Flow) for Sales, App Promotion and Lead Generation. Upgraded Smart+ takes their place: `smartPlus.campaign.create`, `smartPlus.adgroup.create` and `smartPlus.ad.create`. This was read on 27 December 2026 in a search engine's extract of TikTok's documentation, not on the page itself. The calls stay in this package.

### Tokens and failures

`TikTok.Business.client(token:over:)` sends the access token in the header `Access-Token`, to `https://business-api.tiktok.com` alone. `TikTok.Business.client(over:)` sends none, for the call that asks for one. The token, the app's secret, the authorization code and the reply to that call are not printed. `oauth2.advertiser.get` sends the app's secret in its address, because TikTok asks for it there: keep that address out of logs.

TikTok answers a refused call with status 200 and a code. Each is thrown as `TikTok.Business.Failure`: `limited` where the code is 40100 (too many calls), `partial` where it is 20001 (a part was done; `data` says which), and `refused` with every other code, TikTok's words and the id of the request. `failed` is a status without TikTok's answer.

### TikTok's descriptions

The 202 files in `Tests/Fixtures/tiktok-business-api-sdk` are TikTok's own, copied unchanged from [tiktok/tiktok-business-api-sdk](https://github.com/tiktok/tiktok-business-api-sdk/tree/f809c396520df2d7b201a9ccc5378d822b728ed3/yml_files). They keep their own licence, the MIT License in `Tests/Fixtures/LICENSE`, Copyright 2023 TikTok Pte. Ltd. `Tests/Fixtures/sdk.json` describes 38 further calls, among them those that create campaigns, ad groups and ads; it was written for this package from the source of TikTok's SDKs in the same repository, under the same licence. The licences of this package cover only what we add. This package is independent of TikTok, which neither makes nor endorses it.

`Tests/Fixtures/NOTICE.md` lists what is corrected and from which source. `swift run --traits Generator "TikTok Business Generator" generate --description Tests/Fixtures/sdk.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
