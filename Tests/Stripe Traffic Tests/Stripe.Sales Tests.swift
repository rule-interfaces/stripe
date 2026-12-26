#if Traffic && !os(Windows)
    import Byte
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import ISO_4217
    import ISO_9075_2
    import ISO_9075_3
    import Money
    import Operation_Walk
    import PostgreSQL
    import PostgreSQL_SQL
    import PostgreSQL_Test_Support
    import Stripe
    import Stripe_Traffic
    import Testing
    import Traffic
    import Traffic_PostgreSQL

    private let day = 1_793_491_200

    private let early = "cs_live_early"

    private func session(
        _ id: String,
        _ reference: String?,
        status: String = "complete",
        paid: String = "paid",
        live: Bool = true,
        refunded: Bool = false,
        currency: String = "eur",
        app: String? = "notes",
        link: String = "plink_notes"
    ) -> String {
        let reference = reference.map { "\"\($0)\"" } ?? "null"
        let metadata = app.map { "{\"app\":\"\($0)\"}" } ?? "{}"
        let intent =
            paid == "paid"
            ? "{\"id\":\"pi_\(id)\",\"latest_charge\":{\"id\":\"ch_\(id)\",\"refunded\":\(refunded),\"disputed\":false}}" : "null"
        return """
            {"id":"\(id)","created":\(day + 3600),"livemode":\(live),"mode":"payment","status":"\(status)","payment_status":"\(paid)",\
            "client_reference_id":\(reference),"amount_total":1900,"currency":"\(currency)","metadata":\(metadata),\
            "payment_link":"\(link)","payment_intent":\(intent)}
            """
    }

    private func booking(
        _ id: String,
        _ type: String,
        _ net: Int,
        source: String = "null",
        description: String = "null",
        currency: String = "eur",
        after seconds: Int = 7200
    ) -> String {
        """
        {"id":"\(id)","created":\(day + seconds),"type":"\(type)","currency":"\(currency)","amount":\(net),"fee":0,"net":\(net),\
        "source":\(source),"description":\(description)}
        """
    }

    private func charge(_ session: String, _ net: Int, type: String = "charge") -> String {
        booking("txn_\(session)", type, net, source: "{\"id\":\"ch_\(session)\",\"object\":\"charge\",\"refunded\":false,\"disputed\":false}")
    }

    private func refund(_ session: String, _ net: Int, id: String = "1", after seconds: Int = 7200) -> String {
        booking(
            "txn_re_\(session)_\(id)",
            "refund",
            net,
            source: "{\"id\":\"re_\(session)_\(id)\",\"object\":\"refund\",\"charge\":\"ch_\(session)\"}",
            after: seconds
        )
    }

    private func page(_ data: [String], more: Bool = false) -> String {
        "{\"object\":\"list\",\"has_more\":\(more),\"data\":[\(data.joined(separator: ","))]}"
    }

    private let sessions: [String: String] = [
        "": page(
            [
                session("cs_1", "swift-forums"), session("cs_2", "swift-forums", refunded: true), session("cs_3", nil),
                session("cs_4", "x", status: "open", paid: "unpaid"),
            ],
            more: true
        ),
        "cs_4": page([session("cs_5", "x"), session("cs_6", "bluesky", live: false)], more: true),
        "cs_6": page([
            session("cs_8", "swift-forums", status: "expired", paid: "unpaid"),
            session("cs_9", "swift-forums", currency: "usd"),
            session("cs_10", "swift-forums", app: "other", link: "plink_other"),
            session("cs_11", "app", app: nil),
            session("cs_12", "test-flow", refunded: true),
            session(early, nil, status: "open", paid: "unpaid"),
            session("cs_13", "direct", status: "open", paid: "unpaid"),
        ]),
    ]

    private let bookings = [
        charge("cs_1", 1800), charge("cs_2", 1800), refund("cs_2", -1900), charge("cs_3", 1800), charge("cs_5", 1800),
        charge("cs_9", 1600), charge("cs_11", 1800), charge("cs_12", 1800), refund("cs_12", -1900),
        booking("txn_fee", "stripe_fee", -300, description: "\"Managed Payments Transaction Fee (2026-11-01)\""),
        booking("txn_other_fee", "stripe_fee", -50, description: "\"Radar\""), booking("txn_payout", "payout", -5000),
    ]

    private func network(sessions: [String: String], bookings: [String]) -> HTTP.Client {
        .answered { request in
            let refused = HTTP.Router.Response(status: .badRequest, headers: [], content: [Byte](utf8: "{\"error\":{}}"))
            guard request.headers[.authorization].first?.text == "Bearer sk_live_invented",
                let address = request.target.reference
            else { return refused }
            let after = address.split(separator: "&").first { $0.hasPrefix("starting_after=") }?.dropFirst(15) ?? ""
            let body: String? =
                if address.contains("/v1/checkout/sessions?"), address.contains("=data.payment_intent.latest_charge") {
                    sessions[String(after)]
                } else if address.contains("/v1/balance_transactions?"), address.contains("=data.source") {
                    page(bookings)
                } else {
                    nil
                }
            return body.map { .init(status: .ok, headers: [], content: [Byte](utf8: $0)) } ?? refused
        }
    }

    private let product = Traffic.Product("notes")!

    private func sales(
        _ sessions: [String: String] = sessions,
        bookings: [String],
        key: String = "sk_live_invented",
        pages: UInt = 10
    ) -> Stripe.Sales? {
        Operation.Walk.Limit(pages: pages, items: 1000).flatMap { limit in
            Stripe.Sales(
                of: product,
                link: "plink_notes",
                tests: [.init(early), "cs_kept"],
                limit: limit,
                key: key,
                over: network(sessions: sessions, bookings: bookings)
            )
        }
    }

    private func lines(_ ledger: Traffic.Ledger) -> [String] {
        ledger.entries.map { "\($0.kind) \($0.channel.slug) \($0.count) \($0.money?.minorUnits ?? 0) \($0.money?.currency.value.lowercased() ?? "")" }
    }

    private func rows(_ query: ISO.`9075`.`2`.Fragment, on database: PostgreSQL.Database) async throws -> [String] {
        try await database.write(transaction: .opened) { connection throws(ISO.`9075`.`3`.Error) in
            try connection.fetchAll(query) { row throws(ISO.`9075`.`3`.Error) in
                switch try row.value(at: 0) {
                case .text(let value): value
                default: ""
                }
            }
        }
    }

    @Suite(.postgreSQL())
    struct `Stripe.Sales Tests` {
        private var database: PostgreSQL.Database { PostgreSQL.Test.Database.database }

        @Test
        func `only a live key counts sales`() {
            #expect(sales(bookings: [], key: "sk_test_invented") == nil)
            #expect(sales(bookings: [], key: "") == nil)
        }

        @Test
        func `the product's live sessions of every page become its ledger, and no other's`() async throws {
            let ledger = try await #require(sales(bookings: bookings)).ledger()

            #expect(ledger.note.isEmpty)
            #expect(try ledger.totals.mapValues(\.minorUnits) == [ISO.`4217`.Code("eur"): 8300])
            #expect(
                lines(ledger) == [
                    "checkout swift-forums 1 0 ", "sale swift-forums 1 1800 eur",
                    "checkout swift-forums 1 0 ", "sale swift-forums 1 1800 eur", "refund swift-forums 1 -1900 eur",
                    "checkout unknown 1 0 ", "sale unknown 1 1800 eur",
                    "checkout x 1 0 ",
                    "checkout x 1 0 ", "sale x 1 1800 eur",
                    "checkout swift-forums 1 0 ", "abandoned swift-forums 1 0 ",
                    "checkout swift-forums 1 0 ", "sale swift-forums 1 1600 eur",
                    "checkout app 1 0 ", "sale app 1 1800 eur",
                    "checkout test-flow 1 0 ", "sale test-flow 1 1800 eur", "refund test-flow 1 -1900 eur",
                    "checkout test 1 0 ",
                    "checkout untagged 1 0 ",
                    "fee stripe 0 -300 eur",
                ]
            )
        }

        @Test
        func `a partial refund and a dispute carry their money and are no refunded sale`() async throws {
            let dispute = booking(
                "txn_dp",
                "adjustment",
                -1500,
                source: "{\"id\":\"dp_1\",\"object\":\"dispute\",\"charge\":\"ch_cs_1\"}",
                after: 9000
            )
            let bookings = [dispute, refund("cs_1", -500, after: 8000), charge("cs_1", 1800)]
            let ledger = try await #require(sales(["": page([session("cs_1", "x")])], bookings: bookings)).ledger()

            #expect(lines(ledger) == ["checkout x 1 0 ", "sale x 1 1800 eur", "refund x 0 -500 eur", "refund x 0 -1500 eur"])
        }

        @Test
        func `a sale refunded in parts is one refund, counted at the last part`() async throws {
            let bookings = [refund("cs_2", -1400, id: "2", after: 9000), refund("cs_2", -500, after: 8000), charge("cs_2", 1800, type: "payment")]
            let ledger = try await #require(sales(["": page([session("cs_2", "x", refunded: true)])], bookings: bookings)).ledger()

            #expect(ledger.note.isEmpty)
            #expect(lines(ledger) == ["checkout x 1 0 ", "sale x 1 1800 eur", "refund x 0 -500 eur", "refund x 1 -1400 eur"])
        }

        @Test
        func `a session named as a test that a buyer keeps is a sale`() async throws {
            let ledger = try await #require(sales(["": page([session("cs_kept", "x")])], bookings: [charge("cs_kept", 1800)])).ledger()

            #expect(lines(ledger) == ["checkout x 1 0 ", "sale x 1 1800 eur"])
        }

        @Test
        func `amounts are read in Stripe's units, which differ from ISO 4217 in three currencies`() async throws {
            func charged(_ session: String) -> String { "{\"id\":\"ch_\(session)\",\"object\":\"charge\",\"refunded\":false,\"disputed\":false}" }
            let bookings = [
                booking("txn_1", "charge", 500, source: charged("cs_1"), currency: "isk"),
                booking("txn_2", "charge", 5, source: charged("cs_2"), currency: "mga", after: 7300),
            ]
            let sessions = ["": page([session("cs_1", "x"), session("cs_2", "x")])]
            let ledger = try await #require(sales(sessions, bookings: bookings)).ledger()

            #expect(lines(ledger) == ["checkout x 1 0 ", "sale x 1 5 isk", "checkout x 1 0 ", "sale x 1 500 mga"])
        }

        @Test
        func `a paid session without a ledger entry is a sale without money, and noted`() async throws {
            let ledger = try await #require(sales(["": page([session("cs_1", "x")])], bookings: [])).ledger()

            #expect(ledger.note == "no ledger entry for cs_1")
            #expect(lines(ledger) == ["checkout x 1 0 ", "sale x 1 0 eur"])
        }

        @Test
        func `a list longer than the limit gives no ledger`() async throws {
            let sales = try #require(sales(bookings: bookings, pages: 2))

            await #expect(throws: (any Swift.Error).self) { try await sales.ledger() }
        }

        @Test
        func `the revenue view equals the ledger, and a second rebuild replaces the first`() async throws {
            let counts = Traffic.Database(database, zone: try #require(Traffic.Zone("Europe/Amsterdam")))
            try await counts.migrate()
            let ledger = try await #require(sales(bookings: bookings)).ledger()
            try await counts.rebuild(product, from: ledger, lock: "shared")
            let second = try await counts.rebuild(product, from: ledger, lock: "shared")

            #expect(second.isReconciled, "\(second.note)")
            let stats: ISO.`9075`.`2`.Fragment = """
                SELECT concat_ws('|', coalesce(channel, 'all'), grp, checkouts, abandoned, sales, refunds, since) FROM stats
                WHERE channel IS NULL OR channel IN ('swift-forums', 'test-flow') ORDER BY channel NULLS FIRST
                """
            #expect(
                try await rows(stats, on: database) == [
                    "all|9|1|5|1|2026-11-01", "swift-forums|page|4|1|2|1|2026-11-01", "test-flow|test|1|0|0|1|2026-11-01",
                ]
            )
            let revenue: ISO.`9075`.`2`.Fragment = """
                SELECT concat_ws('|', coalesce(channel, 'all'), currency, net_cents) FROM revenue
                WHERE channel IS NULL OR channel IN ('swift-forums', 'test-flow', 'stripe') ORDER BY channel NULLS FIRST
                """
            #expect(try await rows(revenue, on: database) == ["all|eur|8300", "swift-forums|eur|3300", "test-flow|eur|-100"])
        }

        @Test
        func `another product's sale shares the fees, so the run is recorded as not reconciled until it is gone`() async throws {
            let counts = Traffic.Database(database, zone: try #require(Traffic.Zone("Europe/Amsterdam")))
            try await counts.migrate()
            let sync: ISO.`9075`.`2`.Fragment = "SELECT concat_ws('|', product, reconciled, note) FROM sync"

            try await counts.rebuild(product, from: #require(sales(bookings: bookings + [charge("cs_10", 2700)])).ledger())
            #expect(try await rows(sync, on: database) == ["notes|f|1 other charges share the Managed Payments fees"])

            try await counts.rebuild(product, from: #require(sales(bookings: bookings)).ledger())
            #expect(try await rows(sync, on: database) == ["notes|t|"])
        }
    }
#endif
