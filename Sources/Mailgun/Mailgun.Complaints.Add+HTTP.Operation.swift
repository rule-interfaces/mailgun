public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension Mailgun.Complaints.Add: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        HTTP.Segment.form(Domain.self)
        "complaints"
        HTTP.Body.Coded(HTTP.Body.JSON(JSON.Array(Mailgun.Complaint.coder)))
    }
}
