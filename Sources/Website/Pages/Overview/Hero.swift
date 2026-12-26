import Elementary

struct Hero: HTML {
    var body: some HTML {
        section(.class("hero"), .id("top")) {
            div(.class("hero-copy")) {
                h1 {
                    "Your family’s passports and IDs,"
                    br()
                    " always with you."
                }
                p { "Scan and organize passports, ID cards, and visas in one private vault." }
                a(.class("app-store-badge"), .href(storeURL)) {
                    img(
                        .src("./assets/app-store-badge.svg"),
                        .width(132),
                        .height(44),
                        .alt("Download on the App Store")
                    )
                }
                p(.class("hero-caption")) {
                    "Encrypted before storage. No IDVault account required."
                    br()
                    "Requires OS version 26 or later."
                }
            }
            div(.class("hero-product")) {
                img(
                    .class("hero-main"),
                    .src("./assets/main.webp"),
                    .width(2833),
                    .height(1419),
                    .highFetchPriority,
                    .alt("IDVault across iPad, iPhone, Mac, Apple Watch, and Apple Vision Pro")
                )
            }
            p(.class("device-line")) { "iPhone. iPad. Mac. Apple Watch. Apple Vision Pro." }
        }
    }
}
