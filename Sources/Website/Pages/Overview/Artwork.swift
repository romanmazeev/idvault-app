import Elementary

enum Artwork: String, CaseIterable, HTML {
    case library, details, reminder

    var body: some HTML {
        switch self {
        case .library:
            div(.class("card-art family-art")) {
                div(.class("phone")) {
                    img(
                        .src("./assets/iphone-list.jpg"),
                        .width(460),
                        .height(1000),
                        .lazyLoading,
                        .alt("Passports and identity cards organized by person")
                    )
                }
            }
        case .details:
            div(.class("card-art detail-art")) {
                img(
                    .src("./assets/iphone-details.jpg"),
                    .width(460),
                    .height(1000),
                    .lazyLoading,
                    .alt("Saved passport fields, including document number and issuing country")
                )
            }
        case .reminder:
            div(.class("card-art reminder-art")) {
                div(.class("notification")) {
                    img(
                        .src("./assets/notification.webp"),
                        .width(644),
                        .height(130),
                        .lazyLoading,
                        .alt("IDVault expiry notification for a saved visa")
                    )
                }
            }
        }
    }
}
