# Notice

## TikTok's own files

The 202 files in `tiktok-business-api-sdk` are TikTok's descriptions of its API for Business, copied from the folder
`yml_files` of https://github.com/tiktok/tiktok-business-api-sdk. The weekly update (`.github/workflows/update.yml`) copies them
again, from the addresses in `source.json`, so the history of each file says when its copy was made. A file that TikTok
adds there is not taken until it is named in `source.json` and in `profile.json`. They are licensed under the MIT
License, Copyright 2023 TikTok Pte. Ltd., the text of which is in `LICENSE`, unchanged from `LICENSE.md` there; the
update stops when that text changes.

The files were not changed by us.

## The file written for this package

`sdk.json` is not TikTok's. It was written for this package on 28 December 2026 and describes the 38 calls that stand in
TikTok's three SDKs (Java, JavaScript, Python) and in none of its description files. Everything in it comes from the
source of those SDKs, in the same repository, under the same licence, as it was at commit
`f809c396520df2d7b201a9ccc5378d822b728ed3` (27 February 2026):

| In `sdk.json` | Source |
|---|---|
| address, method, parameters, media type | `java_sdk/src/main/java/io/swagger/client/api` |
| fields of a body, their types, defaults, words and which are required | `java_sdk/src/main/java/business_api_client` |
| values of a field | the words that stand beside the field there |
| lists and objects in a query are sent as JSON | `python_sdk/business_api_client/api_client.py` |

The three SDKs were compared by method and address (237 in each, the same ones) and, for these 38 calls, by field, type
and required field: they do not differ. Marked by us, and not by TikTok, are the secret, the authorization code and the
reply of the token call as `x-sensitive`, so that they are not printed.

## Corrections

The generator reads all files with the corrections of `profile.json`. The sources are in the same repository.

| Correction | Source |
|---|---|
| Every call goes to `https://business-api.tiktok.com/open_api/v1.3`. The files give a host without a scheme or a path, and two of them (`dmp_custom_audience_rule_create.yml`, `dmp_custom_audience_update.yml`) another host | `python_sdk/business_api_client/configuration.py`, and the addresses in its `api` folder |
| `Access-Token` is a header, which the package sets itself (`omitted`). 201 files call it a query parameter | `localVarHeaderParams` in the Java SDK |
| The values of an enumeration are those of `x-open-enum` that are marked `is_valid` | the files themselves |
| The values of `operator` of `/tool/hashtag/recommend/` and of `field` in a rule of `/dmp/custom_audience/rule/create/` | `x-open-validate` in the files |
| `asset_type` of `/bc/partner/add/` and `asset_ids` of `/bc/member/invite/` are required | `x-open-rules` in the files and the models of the SDK, which agree |
| Four lists in a query that the files do not mark as JSON are JSON: `comparison_custom_audience_ids`, `catalog_video_ids`, `rule_ids`, `result_detail` | `python_sdk/business_api_client/api_client.py` |
| Four parameters that point to a file that is not there (`openapi.yaml`) have the fields of the SDK's class of that name | `java_sdk/src/main/java/business_api_client` |
| `/smart_plus/adgroup/update/` also takes `movie_premiere_date` | `x-open-rules` in the file and `SmartPlusAdgroupUpdateBody` |
| Amounts of money (budgets, bids, prices, transfers) are decimal numbers, sent digit for digit (`decimals`). The files say `number` | the names of the fields |
| Two defaults of a flag are flags, not texts | the type that stands beside them |
| `data` of a reply has the names that `response_rule` in `x-open-rules` gives (162 calls), each with a value of any JSON; members without such a name are kept too | the files themselves |
| A reply whose status is 200 and whose `code` is not 0 is a failure | `java_sdk/src/main/java/io/swagger/client/api` |
