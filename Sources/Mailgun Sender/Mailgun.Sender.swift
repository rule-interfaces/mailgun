#if Email
    public import Email
    public import Email_Sending
    public import HTTP
    public import HTTP_Client
    import HTTP_Client_Interface
    import IETF_RFC_9110
    public import Mailgun
    import Mailgun_HTTP_Client

    extension Mailgun {
        public struct Sender: Email.Sender {
            public let messages: Mailgun.Messages
            public let domain: Mailgun.Domain

            public init(_ messages: Mailgun.Messages, domain: Mailgun.Domain) {
                self.messages = messages
                self.domain = domain
            }
        }
    }

    extension Mailgun.Sender {
        public init(key: Mailgun.Key, domain: Mailgun.Domain, region: Mailgun.Region = .us, client: HTTP.Client) {
            do throws(IETF.RFC.`9110`.Field.Error) {
                self.init(Mailgun.Messages(over: try Mailgun.client(key: key, region: region, over: client)), domain: domain)
            } catch {
                self.init(Mailgun.Messages(send: { _ throws(Mailgun.Failure) in throw .unreachable }), domain: domain)
            }
        }

        public func send(_ letter: Email) async throws(Email.Undelivered) {
            let message = try Mailgun.Message(letter)
            do throws(Mailgun.Failure) {
                _ = try await messages.send(domain: domain, message)
            } catch {
                switch error {
                case .refused(let status): throw Email.Undelivered("Mailgun answered \(status.code)")
                case .unreachable: throw Email.Undelivered("Mailgun could not be reached")
                case .unreadable: throw Email.Undelivered("Mailgun answered what does not read")
                }
            }
        }
    }
#endif
