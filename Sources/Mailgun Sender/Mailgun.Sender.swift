#if Email
    public import Domain
    public import Email
    public import Email_Sending
    public import HTTP_Client
    import HTTP_Client_Interface
    public import Mailgun
    public import Mailgun_HTTP_Client

    extension Mailgun {
        public struct Sender: Email.Sender {
            public let messages: Mailgun.Messages
            public let domain: Domain

            public init(_ messages: Mailgun.Messages, domain: Domain) {
                self.messages = messages
                self.domain = domain
            }
        }
    }

    extension Mailgun.Sender {
        public init(key: Mailgun.Key, domain: Domain, region: Mailgun.Region = .us, client: HTTP.Client) throws(Mailgun.Key.Error) {
            self.init(Mailgun.Messages(over: try Mailgun.client(key: key, region: region, over: client)), domain: domain)
        }

        public func send(_ letter: Email) async throws(Email.Undelivered) {
            let message = try Mailgun.Message(letter)
            do throws(Mailgun.Failure) {
                _ = try await messages.send(domain: domain, message)
            } catch {
                switch error {
                case .refused(let refusal, let status):
                    throw Email.Undelivered("Mailgun answered \(status.code)" + (refusal.map { ": \($0.message)" } ?? ""))

                case .unreachable: throw Email.Undelivered("Mailgun could not be reached")
                case .unreadable: throw Email.Undelivered("Mailgun answered what does not read")
                }
            }
        }
    }
#endif
