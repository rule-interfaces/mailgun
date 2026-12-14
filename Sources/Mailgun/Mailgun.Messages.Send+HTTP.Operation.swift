public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Mailgun.Messages.Send: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.domain
        "messages"
        HTTP.Body.Coded(Mailgun.Message.Form())
    }
}
