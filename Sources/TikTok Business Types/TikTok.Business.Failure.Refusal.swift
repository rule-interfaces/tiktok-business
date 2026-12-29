import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import TikTok

extension TikTok.Business.Failure {
    @frozen public struct Refusal: Sendable {
        package init(withinSuccess: Bool = true) {}
    }
}

extension TikTok.Business.Failure {
    static let done: Int64 = 0

    static let partlyDone: Int64 = 20001

    static let tooFrequent: Int64 = 40100

    init(_ explanation: Explanation) {
        switch explanation.code {
        case Self.partlyDone: self = .partial(explanation)
        case Self.tooFrequent: self = .limited(explanation)
        default: self = .refused(explanation)
        }
    }

    var explanation: Explanation? {
        switch self {
        case .refused(let explanation), .limited(let explanation), .partial(let explanation): explanation
        case .failed, .unreachable, .unreadable: nil
        }
    }
}

extension TikTok.Business.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = TikTok.Business.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> TikTok.Business.Failure {
        if let explanation = Self.explanation(input.content ?? []) {
            input.content = nil
            return TikTok.Business.Failure(explanation)
        }
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        input.content = nil
        return .failed(input.status)
    }

    private static func explanation(_ content: [Byte]) -> TikTok.Business.Failure.Explanation? {
        guard !content.isEmpty else { return nil }
        do throws(JSON.Error) {
            let outcome = try TikTok.Business.Failure.Outcome.coder.parse(content.span)
            guard let code = outcome.code, code != TikTok.Business.Failure.done else { return nil }
            return try TikTok.Business.Failure.Explanation.coder.parse(content.span)
        } catch {
            return nil
        }
    }

    public func serialize(_ output: TikTok.Business.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        if case .failed(let status) = output {
            buffer.status = status
            buffer.content = nil
            return
        }
        guard let explanation = output.explanation else { throw .unprintable }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try TikTok.Business.Failure.Explanation.coder.serialize(explanation, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.status = .ok
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension TikTok.Business.Failure.Refusal: Swift.Equatable {}
extension TikTok.Business.Failure.Refusal: Swift.Hashable {}
