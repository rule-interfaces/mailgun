public import Mailgun

extension Mailgun.API {
    @frozen
    public enum Laws {}
}

extension Mailgun.API.Laws {
    public static func reads(_ call: Mailgun.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Mailgun.API.router)
    }

    public static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Mailgun.API, Head.Owner>,
        as implementation: Mailgun.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, at: path, as: implementation)
    }
}
