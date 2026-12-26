import Elementary

struct Closing: HTML {
    var body: some HTML {
        section(.class("closing")) {
            img(
                .src("./assets/idvault-icon.png"),
                .width(82),
                .height(64),
                .lazyLoading,
                .alt("IDVault app icon")
            )
            h2 { "Go prepared." }
            p { "A more organized, private way to keep life moving." }
            a(.class("app-store-link"), .href(storeURL), .ariaLabel("Download IDVault on the App Store")) { "Download IDVault" }
            p(.class("caption")) { "For your Apple devices. Requires OS version 26 or later." }
        }
    }
}
