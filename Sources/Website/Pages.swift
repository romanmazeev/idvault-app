import Foundation

let storeURL = "https://apps.apple.com/app/id6744865269"
let email = "idvault@romanmazeev.com"

func overviewPage() throws -> String {
    let artwork = [
        ("feature-library", "family-art", #"<div class="phone"><img src="./assets/iphone-list.jpg" width="460" height="1000" loading="lazy" alt="Passports and identity cards organized by person"></div>"#),
        ("feature-details", "detail-art", #"<img src="./assets/iphone-details.jpg" width="460" height="1000" loading="lazy" alt="Saved passport fields, including document number and issuing country">"#),
        ("feature-reminder", "reminder-art", #"<div class="notification"><img src="./assets/notification.webp" width="644" height="130" loading="lazy" alt="IDVault expiry notification for a saved visa"></div>"#)
    ]
    let cards = try readCards("highlights")
    guard cards.count == artwork.count else { throw SiteError("Each highlight needs artwork") }
    let highlights = zip(cards, artwork).map { card, image in
        let (feature, style, art) = image
        return """
        <article class="highlight \(feature)">
          <div class="card-art \(style)">\(art)</div>
          <div class="card-copy">
            \(card.html)
          </div>
        </article>
        """
    }.joined(separator: "\n")
    let facts = try articles("facts")
    return """
    <main id="main">
    <section class="hero" id="top">
        <div class="hero-copy">
            <h1>Your family’s passports and IDs,<br> always with you.</h1>
            <p>Scan and organize passports, ID cards, and visas in one private vault.</p>
            <a class="app-store-badge" href="\(storeURL)">
            <img src="./assets/app-store-badge.svg" width="132" height="44" alt="Download on the App Store">
            </a>
            <p class="hero-caption">Encrypted before storage. No IDVault account required.<br>Requires OS version 26 or later.</p>
        </div>
        <div class="hero-product"><img class="hero-main" src="./assets/main.webp" width="2833" height="1419" fetchpriority="high" alt="IDVault across iPad, iPhone, Mac, Apple Watch, and Apple Vision Pro">
        </div>
        <p class="device-line">iPhone. iPad. Mac. Apple Watch. Apple Vision Pro.</p>
    </section>
    <section class="highlights">
        <div class="wrap" id="features" tabindex="-1">
            <div class="section-heading">
                <h2>A little less paperwork.<br>A lot more possibility.</h2>
                <p>Scan a supported document with your camera.<br>Let IDVault take care of the details.</p>
            </div>
            <div class="highlight-grid">
                \(highlights)
            </div>
            <p class="feature-footnote">Camera scanning requires a supported machine-readable zone (MRZ). Read available chip details and photos on a compatible NFC-enabled iPhone.</p>
        </div>
    </section>
    <section class="assistants wrap" id="assistants">
        <div class="assistant-product"><img src="./assets/mac-ai.png" width="2384" height="1462" loading="lazy" alt="IDVault asking for approval before providing selected document fields">
        </div>
        <div class="assistant-copy">
            <h2>A helping hand.<br>On your terms.</h2>
            <p>Prepare an application. Check a form. Connect ChatGPT or Claude on your Mac and share only the document fields a task needs.</p>
            <p>Every request requires device authentication. Keep the optional review on to check what’s shared. One request never means ongoing access.</p>
            <div class="assistant-names" aria-label="Supported assistants"><span><img class="assistant-logo chatgpt-logo" src="./assets/chatgpt.svg" width="24" height="24" alt=""><strong>ChatGPT</strong></span><span><img class="assistant-logo" src="./assets/claude.svg" width="24" height="24" alt=""><strong>Claude</strong></span>
            </div>
            <p class="caption">Also works with Siri, Shortcuts, and compatible Apple Intelligence actions. Shared details are processed under the receiving assistant’s privacy policy and settings.</p>
        </div>
    </section>
    <section class="privacy">
        <div class="wrap" id="privacy" tabindex="-1"><img class="privacy-icon" src="./assets/lock.shield.svg" alt="" aria-hidden="true">
            <h2>Your identity.<br><span>Yours alone.</span></h2>
            <div class="privacy-facts">
                \(facts)
            </div>
            <a class="text-link" href="./privacy-policy/">Explore our privacy policy <svg viewBox="0 0 24 24" aria-hidden="true"><path d="m9 5 7 7-7 7"/></svg></a>
        </div>
    </section>
    <section class="closing"><img src="./assets/idvault-icon.png" width="82" height="64" loading="lazy" alt="IDVault app icon">
        <h2>Go prepared.</h2>
        <p>A more organized, private way to keep life moving.</p>
        <a class="app-store-link" href="\(storeURL)" aria-label="Download IDVault on the App Store">Download IDVault</a>
        <p class="caption">For your Apple devices. Requires OS version 26 or later.</p>
    </section>
    </main>
    """
}

func supportPage() throws -> String {
    let faq = try articles("faq")
    return """
    <main id="support-content" class="support-main">
          <header class="support-title">
            <p class="kicker">Support</p>
            <h1>How can we help?</h1>
            <p>
              Get help with scanning, NFC, iCloud sync, permissions, or using IDVault
              across your Apple devices.
            </p>
          </header>

          <section class="support-faq" aria-labelledby="faq-title">
            <h2 id="faq-title">Common questions</h2>
            <div class="support-grid">
              \(faq)
            </div>
          </section>

          <section class="support-contact" aria-labelledby="contact-title">
            <div>
              <p class="support-label">Contact</p>
              <h2 id="contact-title">Talk to IDVault Support.</h2>
              <p>
                Tell us what happened, which device you use, and your Apple platform
                version. Including the IDVault app version can help us investigate faster.
              </p>
            </div>
            <div class="support-email">
              <p id="support-email-privacy">
                Please leave out scans, document photos, MRZ data, and other identity details.
                We’ll never ask for your device passcode, Apple Account password, or encryption keys.
              </p>
              <a class="text-link" aria-describedby="support-email-privacy" href="mailto:\(email)?subject=IDVault%20Support">
                \(email) <span aria-hidden="true">↗</span>
              </a>
            </div>
          </section>

          <section class="support-links" aria-labelledby="resources-title">
            <p class="support-label">Resources</p>
            <h2 id="resources-title">Privacy and data handling</h2>
            <p>
              Learn how IDVault processes document data, protects stored information, and
              handles optional iCloud sync and approved disclosures.
            </p>
            <a class="text-link" href="../privacy-policy/">Read the Privacy Policy <span>↗</span></a>
          </section>
        </main>
    """
}

func privacyPage() throws -> String {
    let entries = try readPolicy()
    let links = entries.map { "<a href=\"#\($0.id)\">\($0.label)</a>" }.joined(separator: "\n")
    let sections = entries.enumerated().map { index, entry in
        """
        <section id="\(entry.id)">
          <span class="policy-number">\(String(format: "%02d", index + 1))</span>
          <h2>\(entry.title)</h2>
          \(entry.body)
        </section>
        """
    }.joined(separator: "\n")
    return """
    <main id="policy-content" class="policy-main">
          <header class="policy-title">
            <p class="kicker">Legal</p>
            <h1>Privacy Policy</h1>
            <p class="policy-date">Effective date: September 16, 2026</p>
            <p class="policy-intro">
              This Privacy Policy explains how IDVault (“we”, “our”, or “the app”) stores,
              processes, and shares data when you use the app. IDVault does not require an
              IDVault account and does not use advertising, analytics, or tracking. Document
              data is processed on your devices. If you enable iCloud sync, IDVault encrypts
              sensitive document data before it is transmitted to and stored in your private
              iCloud account. IDVault may provide limited discovery metadata to Apple system
              features, and selected protected fields are sent to another app or assistant only
              when you initiate or approve the disclosure.
            </p>
          </header>

          <div class="policy-layout">
            <nav class="policy-nav" aria-label="Policy sections">
              <span>On this page</span>
              \(links)
            </nav>

            <article class="policy-document">
              \(sections)
            </article>
          </div>
        </main>
    """
}
