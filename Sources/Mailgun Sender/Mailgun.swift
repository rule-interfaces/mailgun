#if Mail
    import Domain
    import HTTP_Client
    import Mail
    import Mailgun
    import Mailgun_HTTP_Client

    extension Mailgun {
        static func deliver(_ letter: Email, over api: Mailgun.API, domain: Domain) async throws(Mail.Undelivered) {
            let request = try Mailgun.API.V3.Request.Messages(letter)
            do throws(Mailgun.Failure) {
                _ = try await api.v3.messages(domainName: domain.name, request)
            } catch {
                throw Mail.Undelivered(error)
            }
        }
    }
#endif
