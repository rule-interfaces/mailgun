#if Mail
    import Mail
    import Mailgun

    extension Mail.Undelivered {
        init(_ failure: Mailgun.Failure) {
            switch failure {
            case .refused(let error, let status) where status.isClientError && status.code != 429:
                self = .refused(reason: error?.message)

            case .refused, .unreachable, .unreadable: self = .unavailable
            }
        }
    }
#endif
