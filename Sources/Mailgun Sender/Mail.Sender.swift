#if Mail
    public import Domain
    public import HTTP_Client
    import HTTP_Client_Interface
    public import Mail
    public import Mailgun
    import Mailgun_HTTP_Client

    extension Mail.Sender {
        public static func mailgun(
            _ api: Mailgun.API,
            domain: Domain,
            pacing: Duration = .milliseconds(200)
        ) -> Mail.Sender {
            .mailgun(api, domain: domain, pacing: pacing, clock: ContinuousClock())
        }

        public static func mailgun(
            _ api: Mailgun.API,
            domain: Domain,
            pacing: Duration,
            clock: some Clock<Duration>
        ) -> Mail.Sender {
            Mail.Sender(
                sendLetter: { input throws(Mail.Undelivered) in
                    try await Mailgun.deliver(input.letter, over: api, domain: domain)
                },
                sendLetters: { input in
                    var results: [Result<Void, Mail.Undelivered>] = []
                    results.reserveCapacity(input.letters.count)
                    for (index, letter) in input.letters.enumerated() {
                        if index > 0, pacing > .zero {
                            do { try await clock.sleep(for: pacing) } catch {}
                        }
                        do throws(Mail.Undelivered) {
                            try await Mailgun.deliver(letter, over: api, domain: domain)
                            results.append(.success(()))
                        } catch {
                            results.append(.failure(error))
                        }
                    }
                    return results
                }
            )
        }

        public static func mailgun(
            key: Mailgun.Key,
            domain: Domain,
            region: Mailgun.Region = .us,
            client: HTTP.Client,
            pacing: Duration = .milliseconds(200)
        ) -> Mail.Sender {
            .mailgun(Mailgun.API(over: Mailgun.client(key: key, region: region, over: client)), domain: domain, pacing: pacing)
        }
    }
#endif
