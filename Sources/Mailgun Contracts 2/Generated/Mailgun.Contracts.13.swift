public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V4.Address.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(listId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsModelsPreview
            func update(listId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse
            func replace(listId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse
            func delete(listId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiListPreviewResponse
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Preview: HTTP.Interface {}

extension MailgunContracts2.V4.Address.Validate.Preview.GetListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate/preview"
        \.listId
    }
}

extension MailgunContracts2.V4.Address.Validate.Preview.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/address/validate/preview"
        \.listId
    }
}

extension MailgunContracts2.V4.Address.Validate.Preview.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/address/validate/preview"
        \.listId
    }
}

extension MailgunContracts2.V4.Address.Validate.Preview.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/address/validate/preview"
        \.listId
    }
}

extension MailgunContracts2.V4.Address.Validate.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate/preview"
    }
}
