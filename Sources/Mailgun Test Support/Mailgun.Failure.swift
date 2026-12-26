public import Mailgun

extension Mailgun.Failure: Interface::Interface.Unimplemented.Carrier {
    public static func unimplemented(_: Interface::Interface.Unimplemented.Error) -> Self { .unreachable }
}

extension Mailgun.Failure {
    static func missing(_ table: String) -> Self {
        .refused(Mailgun.Error(message: "Address not found in \(table) table"), .notFound)
    }
}
