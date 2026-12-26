import Elementary

struct Features: HTML {
    let cards: [Card]

    var body: some HTML {
        section(.class("highlights")) {
            div(.class("wrap"), .id("features"), .tabindex(-1)) {
                div(.class("section-heading")) {
                    h2 {
                        "A little less paperwork."
                        br()
                        "A lot more possibility."
                    }
                    p {
                        "Scan a supported document with your camera."
                        br()
                        "Let IDVault take care of the details."
                    }
                }
                div(.class("highlight-grid")) {
                    for (art, card) in zip(Artwork.allCases, cards) {
                        article(.class("highlight feature-\(art.rawValue)")) {
                            art
                            div(.class("card-copy")) { card }
                        }
                    }
                }
                p(.class("feature-footnote")) { "Camera scanning requires a supported machine-readable zone (MRZ). Read available chip details and photos on a compatible NFC-enabled iPhone." }
            }
        }
    }
}
