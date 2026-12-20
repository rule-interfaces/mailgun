#if Mail
    import Domain
    import HTTP_Client
    import Mail
    import Mailgun
    import Mailgun_HTTP_Client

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
#endif
