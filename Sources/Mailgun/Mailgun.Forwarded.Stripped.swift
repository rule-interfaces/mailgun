import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun.Forwarded {
    @Coded(nulls: .omitted)
    @frozen public struct Stripped: JSON.Coded, Hashable, Sendable {
        public var text: String?
        public var html: String?

        public init(text: String? = nil, html: String? = nil) {
            self.text = text
            self.html = html
        }
    }
}
