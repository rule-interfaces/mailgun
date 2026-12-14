public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Mailgun.Bounces.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        HTTP.Segment.form(Domain.self)
        "bounces"
        HTTP.Query.form(Mailgun.Suppressions.Page.self)
    }
}
