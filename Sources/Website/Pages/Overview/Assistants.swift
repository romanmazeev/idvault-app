import Elementary

struct Assistants: HTML {
    var body: some HTML {
        section(.class("assistants wrap"), .id("assistants")) {
            div(.class("assistant-product")) {
                img(
                    .src("./assets/mac-ai.png"),
                    .width(2384),
                    .height(1462),
                    .lazyLoading,
                    .alt("IDVault asking for approval before providing selected document fields")
                )
            }
            div(.class("assistant-copy")) {
                h2 {
                    "A helping hand."
                    br()
                    "On your terms."
                }
                p { "Prepare an application. Check a form. Connect ChatGPT or Claude on your Mac and share only the document fields a task needs." }
                p { "Every request requires device authentication. Keep the optional review on to check what’s shared. One request never means ongoing access." }
                div(.class("assistant-names"), .ariaLabel("Supported assistants")) {
                    span {
                        img(
                            .class("assistant-logo chatgpt-logo"),
                            .src("./assets/chatgpt.svg"),
                            .width(24),
                            .height(24),
                            .alt("")
                        )
                        strong { "ChatGPT" }
                    }
                    span {
                        img(
                            .class("assistant-logo"),
                            .src("./assets/claude.svg"),
                            .width(24),
                            .height(24),
                            .alt("")
                        )
                        strong { "Claude" }
                    }
                }
                p(.class("caption")) { "Also works with Siri, Shortcuts, and compatible Apple Intelligence actions. Shared details are processed under the receiving assistant’s privacy policy and settings." }
            }
        }
    }
}
