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

`Tests/Fixtures/NOTICE.md` lists what is corrected and from which source. `swift run --traits Generator "TikTok Business Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.
