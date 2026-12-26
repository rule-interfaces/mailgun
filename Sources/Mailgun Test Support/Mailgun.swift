import Mailgun

extension Mailgun {
    static func limit(_ asked: Int64?) -> Int { max(0, Int(asked ?? 100)) }

    static func added(_ count: Int, to table: String) throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        guard count > 0 else { throw .refused(Mailgun.Error(message: "No addresses given"), .badRequest) }
        return Mailgun.Acknowledgement(message: "\(count) addresses have been added to the \(table) table")
    }
}
