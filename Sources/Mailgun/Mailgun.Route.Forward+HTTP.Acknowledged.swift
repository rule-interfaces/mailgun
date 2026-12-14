public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension Mailgun.Route.Forward: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        "forward"
        HTTP.Body.Coded(Mailgun.Forwarded.Form())
    }
}
