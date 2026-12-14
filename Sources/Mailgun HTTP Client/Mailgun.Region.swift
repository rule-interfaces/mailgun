#if HTTPClient
    public import IETF_RFC_3986
    public import Mailgun

    extension Mailgun.Region {
        public var origin: IETF.RFC.`3986`.URI {
            switch self {
            case .us: IETF.RFC.`3986`.URI(unchecked: "https://api.mailgun.net")
            case .eu: IETF.RFC.`3986`.URI(unchecked: "https://api.eu.mailgun.net")
            }
        }
    }
#endif
