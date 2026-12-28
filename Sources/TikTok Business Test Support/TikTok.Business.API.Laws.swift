public import TikTok_Business

extension TikTok.Business.API {
    public enum Laws {}
}

extension TikTok.Business.API.Laws {
    public static func reads(_ call: TikTok.Business.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: TikTok.Business.API.router)
    }
}
