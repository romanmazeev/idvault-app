import Elementary

struct Support: HTML {
    let faq: [Card]

    init() throws {
        faq = try readCards("faq")
    }

    var body: some HTML {
        main(.id("support-content"), .class("support-main")) {
            header(.class("support-title")) {
                p(.class("kicker")) { "Support" }
                h1 { "How can we help?" }
                p { "Get help with scanning, NFC, iCloud sync, permissions, or using IDVault across your Apple devices." }
            }
            section(.class("support-faq"), .ariaLabelledBy("faq-title")) {
                h2(.id("faq-title")) { "Common questions" }
                div(.class("support-grid")) {
                    for card in faq {
                        article { card }
                    }
                }
            }
            section(.class("support-contact"), .ariaLabelledBy("contact-title")) {
                div {
                    p(.class("support-label")) { "Contact" }
                    h2(.id("contact-title")) { "Talk to IDVault Support." }
                    p { "Tell us what happened, which device you use, and your Apple platform version. Including the IDVault app version can help us investigate faster." }
                }
                div(.class("support-email")) {
                    p(.id("support-email-privacy")) { "Please leave out scans, document photos, MRZ data, and other identity details. We’ll never ask for your device passcode, Apple Account password, or encryption keys." }
                    a(.class("text-link"), .ariaDescribedBy("support-email-privacy"), .href("mailto:\(email)?subject=IDVault%20Support")) {
                        "\(email) "
                        span(.ariaHidden) { "↗" }
                    }
                }
            }
            section(.class("support-links"), .ariaLabelledBy("resources-title")) {
                p(.class("support-label")) { "Resources" }
                h2(.id("resources-title")) { "Privacy and data handling" }
                p { "Learn how IDVault processes document data, protects stored information, and handles optional iCloud sync and approved disclosures." }
                a(.class("text-link"), .href("../privacy-policy/")) {
                    "Read the Privacy Policy "
                    span { "↗" }
                }
            }
        }
    }
}
