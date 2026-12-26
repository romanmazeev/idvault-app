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

    func render(year: Int) throws -> String {
        let home = self == .overview ? "./" : "../"
        let skipTarget: String
        let skipLabel: String
        let content: String
        let title: String
        let description: String
        let summary: String
        switch self {
        case .overview:
            skipTarget = "#main"
            skipLabel = "Skip to content"
            title = "IDVault — Passport &amp; ID Vault for Apple Devices"
            description = "Keep passports, IDs, and your family’s document details organized. Scan, copy, and securely use them across your Apple devices with IDVault."
            summary = "A little less admin. A lot more peace of mind. Your family’s document details, safely organized across your Apple devices."
            content = try overviewPage()
        case .privacy:
            skipTarget = "#policy-content"
            skipLabel = "Skip to policy"
            title = "Privacy Policy — IDVault"
            description = "Learn how IDVault handles scanned identity documents, camera and NFC access, optional iCloud sync, and security."
            summary = "How IDVault handles and protects your identity document data."
            content = try privacyPage()
        case .support:
            skipTarget = "#support-content"
            skipLabel = "Skip to support"
            title = "Support — IDVault"
            description = "Get help with IDVault, including scanning, iCloud sync, permissions, and document access."
            summary = "Help with IDVault on iPhone, iPad, Mac, Apple Watch, and Apple Vision Pro."
            content = try supportPage()
        }
        let url = "https://idvault.app/" + rawValue
        let styles = self == .overview ? "apple.css" : "styles.css"
        let navigation = """
        <nav aria-label="Main navigation">
        \(Self.allCases.map { page in
            let current = page == self ? " aria-current=\"page\"" : ""
            return #"<a href="\#(home)\#(page.rawValue)"\#(current)>\#(page.label)</a>"#
        }.joined(separator: "\n"))
        </nav>
        """
        return """
        <!doctype html>
        <html lang="en">
        <head>
          <meta charset="utf-8">
          <meta name="viewport" content="width=device-width, initial-scale=1">
          <meta name="theme-color" content="#ffffff" media="(prefers-color-scheme: light)">
          <meta name="theme-color" content="#000000" media="(prefers-color-scheme: dark)">
          <meta name="color-scheme" content="light dark">
          <title>\(title)</title>
          <meta name="description" content="\(description)">
          <meta property="og:type" content="website">
          <meta property="og:url" content="\(url)">
          <meta property="og:title" content="\(title)">
          <meta property="og:description" content="\(summary)">
          <meta property="og:image" content="https://idvault.app/assets/idvault-icon.png">
          <meta name="twitter:card" content="summary">
          <meta name="twitter:title" content="\(title)">
          <meta name="twitter:description" content="\(summary)">
          <link rel="canonical" href="\(url)">
          <link rel="icon" href="\(home)favicon.ico">
          <link rel="stylesheet" href="\(home)\(styles)">
          <link rel="stylesheet" href="\(home)common.css">
        </head>
        <body>
        <a class="skip-link" href="\(skipTarget)">\(skipLabel)</a>
        <header class="site-header">
          <div class="header-inner">
            <a class="brand" href="\(home)" aria-label="IDVault home">
              <img src="\(home)assets/idvault-icon.png" width="30" height="24" alt="">
              <span>IDVault</span>
            </a>
            \(navigation)
            <a class="app-store-link" href="\(storeURL)" aria-label="Download on the App Store">Download</a>
            <button class="mobile-menu" type="button" popovertarget="menu" aria-label="Menu">
              <svg class="mobile-menu-icon" viewBox="0 0 24 24" aria-hidden="true">
                <path class="menu-open-icon" d="M4 6h16M4 12h16M4 18h16" />
                <path class="menu-close-icon" d="m6 6 12 12M18 6 6 18" />
              </svg>
            </button>
            <div id="menu" popover>
              \(navigation)
            </div>
          </div>
        </header>

        \(content)
        <footer class="site-footer">
          <div class="footer-inner">
            <a class="brand" href="\(home)">IDVault</a>
            <p>© \(year) IDVault. All rights reserved.</p>
            <a id="contact" class="footer-contact" href="mailto:\(email)">Contact</a>
          </div>
        </footer>
        </body>
        </html>
        """
    }
}
