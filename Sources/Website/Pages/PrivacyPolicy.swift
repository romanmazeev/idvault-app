import Elementary
import Foundation

struct PrivacyPolicy: HTML {
    let entries: [PolicySection]

    init() throws {
        entries = try readPolicy()
    }

    var body: some HTML {
        main(.id("policy-content"), .class("policy-main")) {
            header(.class("policy-title")) {
                p(.class("kicker")) { "Legal" }
                h1 { "Privacy Policy" }
                p(.class("policy-date")) { "Effective date: September 16, 2026" }
                p(.class("policy-intro")) { "This Privacy Policy explains how IDVault (“we”, “our”, or “the app”) stores, processes, and shares data when you use the app. IDVault does not require an IDVault account and does not use advertising, analytics, or tracking. Document data is processed on your devices. If you enable iCloud sync, IDVault encrypts sensitive document data before it is transmitted to and stored in your private iCloud account. IDVault may provide limited discovery metadata to Apple system features, and selected protected fields are sent to another app or assistant only when you initiate or approve the disclosure." }
            }
            div(.class("policy-layout")) {
                nav(.class("policy-nav"), .ariaLabel("Policy sections")) {
                    span { "On this page" }
                    for entry in entries {
                        a(.href("#" + entry.id)) { entry.label }
                    }
                }
                article(.class("policy-document")) {
                    for (index, entry) in entries.enumerated() {
                        section(.id(entry.id)) {
                            span(.class("policy-number")) { String(format: "%02d", index + 1) }
                            h2 {
                                entry.title
                                if entry.isOptional {
                                    " "
                                    small { "Optional" }
                                }
                            }
                            for paragraph in entry.paragraphs {
                                p { paragraph }
                            }
                        }
                    }
                }
            }
        }
    }
}
