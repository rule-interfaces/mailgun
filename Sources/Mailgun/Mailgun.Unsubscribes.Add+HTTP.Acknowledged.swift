public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension Mailgun.Unsubscribes.Add: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.domain
        "unsubscribes"
        HTTP.Body.Coded(HTTP.Body.JSON(JSON.Array(Mailgun.Unsubscribe.coder)))
    }
}
