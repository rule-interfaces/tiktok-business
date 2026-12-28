public import IETF_RFC_9110
public import TikTok

extension TikTok.Business {
    @frozen public struct Token: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension TikTok.Business.Token: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension TikTok.Business.Token: CustomStringConvertible {
    public var description: String { "hidden" }
}

extension TikTok.Business.Token: CustomReflectable {
    public var customMirror: Mirror { Mirror(self, children: []) }
}

extension TikTok.Business.Token {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Access-Token") }

    public func header() throws(IETF.RFC.`9110`.Field.Error) -> IETF.RFC.`9110`.Field {
        IETF.RFC.`9110`.Field(name: Self.field, value: try .init(rawValue))
    }
}
