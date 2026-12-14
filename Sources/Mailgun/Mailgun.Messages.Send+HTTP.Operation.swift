public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import HTTP_Router_Multipart
import IETF_RFC_9110

extension Mailgun.Messages.Send: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        HTTP.Segment.form(Domain.self)
        "messages"
        HTTP.Body.multipart(Mailgun.Message.self)
    }
}
