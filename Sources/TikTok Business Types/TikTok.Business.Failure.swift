public import IETF_RFC_9110
public import TikTok

extension TikTok.Business {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Explanation)
        case limited(Explanation)
        case partial(Explanation)
        case failed(IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
