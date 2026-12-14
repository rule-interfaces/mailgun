public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Mailgun.Validations.Validate: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate"
        HTTP.Query.form("address", Email.Address.self)
    }
}
