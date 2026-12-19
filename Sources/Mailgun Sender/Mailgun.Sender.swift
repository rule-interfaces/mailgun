#if Mail
    public import Domain
    public import HTTP_Client
    import HTTP_Client_Interface
    public import Mail
    public import Mailgun
    public import Mailgun_HTTP_Client

    extension Mail.Sender {
        public static func mailgun(
            _ messages: Mailgun.Messages,
            domain: Domain,
            pacing: Duration = .milliseconds(200)
        ) -> Mail.Sender {
            Mail.Sender(
                sendLetter: { input throws(Mail.Undelivered) in
                    try await Mailgun.deliver(input.letter, to: messages, domain: domain)
                },
                sendLetters: { input in
                    var results: [Result<Void, Mail.Undelivered>] = []
                    results.reserveCapacity(input.letters.count)
                    for (index, letter) in input.letters.enumerated() {
                        if index > 0, pacing > .zero { try? await Task.sleep(for: pacing) }
                        do throws(Mail.Undelivered) {
                            try await Mailgun.deliver(letter, to: messages, domain: domain)
                            results.append(.success(()))
                        } catch {
                            results.append(.failure(error))
                        }
                    }
                    return results
                }
            )
        }

        public static func mailgun(
            key: Mailgun.Key,
            domain: Domain,
            region: Mailgun.Region = .us,
            client: HTTP.Client,
            pacing: Duration = .milliseconds(200)
        ) throws(Mailgun.Key.Error) -> Mail.Sender {
            .mailgun(Mailgun.Messages(over: try Mailgun.client(key: key, region: region, over: client)), domain: domain, pacing: pacing)
        }
    }

    extension Mailgun {
        static func deliver(_ letter: Email, to messages: Mailgun.Messages, domain: Domain) async throws(Mail.Undelivered) {
            let message = try Mailgun.Message(letter)
            do throws(Mailgun.Failure) {
                _ = try await messages.send(domain: domain, message)
            } catch {
                throw Mail.Undelivered(error)
            }
        }
    }

    extension Mail.Undelivered {
        init(_ failure: Mailgun.Failure) {
            switch failure {
            case .refused(_, let status) where status.isClientError && status.code != 429: self = .refused
            case .refused, .unreachable, .unreadable: self = .unavailable
            }
        }
    }
#endif
