import Elementary

let storeURL = "https://apps.apple.com/app/id6744865269"
let email = "idvault@romanmazeev.com"

enum Page: String, CaseIterable {
    case overview = ""
    case privacy = "privacy-policy/"
    case support = "support/"

    var label: String {
        switch self {
        case .overview: "Overview"
        case .privacy: "Privacy"
        case .support: "Support"
        }
    }

    var home: String { self == .overview ? "./" : "../" }

    func render(year: Int) throws -> String {
        switch self {
        case .overview: try Layout(page: self, year: year, pageContent: Overview()).render()
        case .privacy: try Layout(page: self, year: year, pageContent: PrivacyPolicy()).render()
        case .support: try Layout(page: self, year: year, pageContent: Support()).render()
        }
    }

    var metadata: Metadata {
        switch self {
        case .overview:
            Metadata(
                skipTarget: "#main",
                skipLabel: "Skip to content",
                title: "IDVault — Passport & ID Vault for Apple Devices",
                description: "Keep passports, IDs, and your family’s document details organized. Scan, copy, and securely use them across your Apple devices with IDVault.",
                summary: "A little less admin. A lot more peace of mind. Your family’s document details, safely organized across your Apple devices."
            )
        case .privacy:
            Metadata(
                skipTarget: "#policy-content",
                skipLabel: "Skip to policy",
                title: "Privacy Policy — IDVault",
                description: "Learn how IDVault handles scanned identity documents, camera and NFC access, optional iCloud sync, and security.",
                summary: "How IDVault handles and protects your identity document data."
            )
        case .support:
            Metadata(
                skipTarget: "#support-content",
                skipLabel: "Skip to support",
                title: "Support — IDVault",
                description: "Get help with IDVault, including scanning, iCloud sync, permissions, and document access.",
                summary: "Help with IDVault on iPhone, iPad, Mac, Apple Watch, and Apple Vision Pro."
            )
        }
    }
}

struct Metadata {
    let skipTarget: String
    let skipLabel: String
    let title: String
    let description: String
    let summary: String
}

private struct Layout<Content: HTML>: HTMLDocument {
    let page: Page
    let year: Int
    let pageContent: Content

    let lang = "en"
    var title: String { page.metadata.title }
    var url: String { "https://idvault.app/" + page.rawValue }

    var head: some HTML {
        meta(.name(.viewport), .content("width=device-width, initial-scale=1"))
        meta(.name("theme-color"), .content("#ffffff"), .media("(prefers-color-scheme: light)"))
        meta(.name("theme-color"), .content("#000000"), .media("(prefers-color-scheme: dark)"))
        meta(.name("color-scheme"), .content("light dark"))
        meta(.name(.description), .content(page.metadata.description))
        meta(.property("og:type"), .content("website"))
        meta(.property("og:url"), .content(url))
        meta(.property("og:title"), .content(title))
        meta(.property("og:description"), .content(page.metadata.summary))
        meta(.property("og:image"), .content("https://idvault.app/assets/idvault-icon.png"))
        meta(.name("twitter:card"), .content("summary"))
        meta(.name("twitter:title"), .content(title))
        meta(.name("twitter:description"), .content(page.metadata.summary))
        link(.rel(.canonical), .href(url))
        link(.rel(.icon), .href(page.home + "favicon.ico"))
        link(.rel(.stylesheet), .href(page.home + (page == .overview ? "apple.css" : "styles.css")))
        link(.rel(.stylesheet), .href(page.home + "common.css"))
    }

    var body: some HTML {
        a(.class("skip-link"), .href(page.metadata.skipTarget)) { page.metadata.skipLabel }
        SiteHeader(page: page)
        pageContent
        footer(.class("site-footer")) {
            div(.class("footer-inner")) {
                a(.class("brand"), .href(page.home)) { "IDVault" }
                p { "© \(year) IDVault. All rights reserved." }
                a(.id("contact"), .class("footer-contact"), .href("mailto:" + email)) { "Contact" }
            }
        }
    }
}
