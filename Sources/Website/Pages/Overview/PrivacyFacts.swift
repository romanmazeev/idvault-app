import Elementary

struct PrivacyFacts: HTML {
    let facts: [Card]

    var body: some HTML {
        section(.class("privacy")) {
            div(.class("wrap"), .id("privacy"), .tabindex(-1)) {
                img(.class("privacy-icon"), .src("./assets/lock.shield.svg"), .alt(""), .ariaHidden)
                h2 {
                    "Your identity."
                    br()
                    span { "Yours alone." }
                }
                div(.class("privacy-facts")) {
                    for card in facts {
                        article { card }
                    }
                }
                a(.class("text-link"), .href("./privacy-policy/")) {
                    "Explore our privacy policy "
                    SVG.svg(.viewBox(0, 0, 24, 24), .ariaHidden) {
                        SVG.path(.d("m9 5 7 7-7 7"))
                    }
                }
            }
        }
    }
}
