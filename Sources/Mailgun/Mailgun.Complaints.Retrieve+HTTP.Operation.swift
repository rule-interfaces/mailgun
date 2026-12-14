public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Mailgun.Complaints.Retrieve: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        HTTP.Segment.form(Domain.self)
        "complaints"
        HTTP.Segment.form(Email.Address.self)
    }
}
