public import Mailgun

extension Mailgun.Validations {
    public static func holding(_ validations: [Mailgun.Validation]) -> Self {
        Self(validate: { input throws(Mailgun.Failure) in
            validations.first { $0.address == input.address }
                ?? Mailgun.Validation(address: input.address, result: .unknown, risk: .unknown)
        })
    }
}
