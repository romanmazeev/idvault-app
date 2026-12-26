import Elementary

struct Overview: HTML {
    let cards: [Card]
    let facts: [Card]

    init() throws {
        cards = try readCards("highlights")
        facts = try readCards("facts")
        guard cards.count == Artwork.allCases.count else {
            throw SiteError("Each highlight needs artwork")
        }
    }

    var body: some HTML {
        main(.id("main")) {
            Hero()
            Features(cards: cards)
            Assistants()
            PrivacyFacts(facts: facts)
            Closing()
        }
    }
}
