import Elementary

extension MarkupAttribute where Tag: MarkupTrait.AllowsAttributes {
    static func ariaLabel(_ label: String) -> Self {
        .custom(name: "aria-label", value: label)
    }

    static func ariaLabelledBy(_ id: String) -> Self {
        .custom(name: "aria-labelledby", value: id)
    }

    static func ariaDescribedBy(_ id: String) -> Self {
        .custom(name: "aria-describedby", value: id)
    }

    static var ariaHidden: Self { .custom(name: "aria-hidden", value: "true") }
}

extension HTMLAttribute where Tag == HTMLTag.a {
    static var currentPage: Self { .custom(name: "aria-current", value: "page") }
}

extension HTMLAttribute where Tag == HTMLTag.img {
    static var lazyLoading: Self { .custom(name: "loading", value: "lazy") }
    static var highFetchPriority: Self { .custom(name: "fetchpriority", value: "high") }
}

extension HTMLAttribute where Tag == HTMLTag.button {
    static func popoverTarget(_ id: String) -> Self {
        .custom(name: "popovertarget", value: id)
    }
}

extension HTMLAttribute where Tag == HTMLTag.meta {
    static func media(_ query: String) -> Self {
        .custom(name: "media", value: query)
    }
}
