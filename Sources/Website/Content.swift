import Elementary
import Foundation

struct SiteError: Error, CustomStringConvertible {
    let description: String
    init(_ message: String) { description = message }
}

struct InlineText: HTML {
    private let parts: [String]

    init(_ text: String) throws {
        parts = text.components(separatedBy: "**")
        guard !parts.count.isMultiple(of: 2) else { throw SiteError("Unclosed emphasis in \(text)") }
    }

    var body: some HTML {
        for (index, part) in parts.enumerated() {
            if index.isMultiple(of: 2) {
                part
            } else {
                strong { part }
            }
        }
    }
}

struct Card: HTML {
    let title: InlineText
    let paragraphs: [InlineText]

    var body: some HTML {
        h3 { title }
        for paragraph in paragraphs {
            p { paragraph }
        }
    }
}

private struct Section {
    let heading: String
    let paragraphs: [InlineText]
}

private func sections(_ name: String, prefix: String) throws -> [Section] {
    let path = "content/\(name).md"
    let source = try String(contentsOfFile: path, encoding: .utf8)
        .replacingOccurrences(of: "\r\n", with: "\n")
    guard source.hasPrefix(prefix) else { throw SiteError("Missing heading in \(path)") }
    return try source.dropFirst(prefix.count).components(separatedBy: "\n" + prefix).map { block in
        let parts = block.trimmingCharacters(in: .whitespacesAndNewlines).components(separatedBy: "\n\n")
        guard parts.count >= 2, !parts[0].contains("\n"), !parts[0].isEmpty else {
            throw SiteError("Expected a heading and body in \(path)")
        }
        return try Section(heading: parts[0], paragraphs: parts.dropFirst().map(InlineText.init))
    }
}

func readCards(_ name: String) throws -> [Card] {
    try sections(name, prefix: "### ").map {
        try Card(title: InlineText($0.heading), paragraphs: $0.paragraphs)
    }
}

struct PolicySection {
    let id: String
    let label: String
    let title: InlineText
    let isOptional: Bool
    let paragraphs: [InlineText]
}

func readPolicy() throws -> [PolicySection] {
    var ids = Set<String>()
    return try sections("privacy", prefix: "## ").map { section in
        guard let match = section.heading.wholeMatch(of: /\[([^\]]+)\]\(#([a-z0-9-]+)\) (.+)/),
              ids.insert(String(match.2)).inserted else {
            throw SiteError("Invalid or duplicate policy heading: \(section.heading)")
        }
        let suffix = " (Optional)"
        let optional = match.3.hasSuffix(suffix)
        let title = String(match.3.dropLast(optional ? suffix.count : 0))
        return try PolicySection(
            id: String(match.2), label: String(match.1), title: InlineText(title),
            isOptional: optional, paragraphs: section.paragraphs
        )
    }
}
