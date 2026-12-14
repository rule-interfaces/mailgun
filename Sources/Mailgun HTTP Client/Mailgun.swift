#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7617
    public import IETF_RFC_9110
    public import Mailgun

    extension Mailgun {
        public static func client(
            key: Mailgun.Key,
            region: Mailgun.Region = .us,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let credentials: IETF.RFC.`7617`.Basic
            do {
                credentials = try IETF.RFC.`7617`.Basic(userID: "api", password: key.description)
            } catch {
                throw .invalidFieldValue(value: "api", reason: "\(error)")
            }
            return
                client
                .origin(region.origin)
                .header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init(credentials.authorizationHeaderValue())))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
        }
    }
#endif
