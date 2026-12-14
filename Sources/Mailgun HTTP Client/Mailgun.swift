#if HTTPClient
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_7617
    import IETF_RFC_9110
    public import Mailgun

    extension Mailgun {
        public static func client(
            key: Mailgun.Key,
            region: Mailgun.Region = .us,
            over client: HTTP.Client
        ) throws(Mailgun.Key.Error) -> HTTP.Client {
            do {
                return
                    try client
                    .origin(region.origin)
                    .basic(IETF.RFC.`7617`.Basic(userID: "api", password: key.description))
                    .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
            } catch {
                throw Mailgun.Key.Error()
            }
        }
    }
#endif
