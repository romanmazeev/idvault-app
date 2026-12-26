import Elementary

struct SiteHeader: HTML {
    let page: Page

    var navigation: some HTML {
        nav(.ariaLabel("Main navigation")) {
            for destination in Page.allCases {
                a(.href(page.home + destination.rawValue)) { destination.label }
                    .attributes(.currentPage, when: page == destination)
            }
        }
    }

    var body: some HTML {
        header(.class("site-header")) {
            div(.class("header-inner")) {
                a(.class("brand"), .href(page.home), .ariaLabel("IDVault home")) {
                    img(.src(page.home + "assets/idvault-icon.png"), .width(30), .height(24), .alt(""))
                    span { "IDVault" }
                }
                navigation
                a(.class("app-store-link"), .href(storeURL), .ariaLabel("Download on the App Store")) {
                    "Download"
                }
                button(.class("mobile-menu"), .type(.button), .popoverTarget("menu"), .ariaLabel("Menu")) {
                    SVG.svg(.class("mobile-menu-icon"), .viewBox(0, 0, 24, 24), .ariaHidden) {
                        SVG.path(.class("menu-open-icon"), .d("M4 6h16M4 12h16M4 18h16"))
                        SVG.path(.class("menu-close-icon"), .d("m6 6 12 12M18 6 6 18"))
                    }
                }
                div(.id("menu"), .popover) { navigation }
            }
        }
    }
}
