public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110

extension Mailgun.Forwarding.Forward: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        "forward"
        HTTP.Body.form(Mailgun.Forwarded.self)
    }
}
