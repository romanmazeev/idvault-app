import Foundation

struct SiteError: Error, CustomStringConvertible {
    let description: String
    init(_ message: String) { description = message }
}

// The content files use only headings, paragraphs and strong emphasis.
private func inline(_ text: String) throws -> String {
    let parts = text.components(separatedBy: "**")
    guard !parts.count.isMultiple(of: 2) else { throw SiteError("Unclosed emphasis in \(text)") }
    return parts.enumerated().map { index, part in
        let escaped = part.replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
        return index.isMultiple(of: 2) ? escaped : "<strong>\(escaped)</strong>"
    }.joined()
}

struct Card {
    let title: String
    let body: String
    var html: String { "<h3>\(title)</h3>\n\(body)" }
}

func readCards(_ name: String, heading: String = "### ") throws -> [Card] {
    let path = "content/\(name).md"
    let source = try String(contentsOfFile: path, encoding: .utf8)
        .replacingOccurrences(of: "\r\n", with: "\n")
    guard source.hasPrefix(heading) else { throw SiteError("Missing heading in \(path)") }
    return try source.dropFirst(heading.count).components(separatedBy: "\n" + heading).map { block in
        let parts = block.trimmingCharacters(in: .whitespacesAndNewlines).components(separatedBy: "\n\n")
        guard parts.count >= 2, !parts[0].contains("\n"), !parts[0].isEmpty else {
            throw SiteError("Expected a heading and body in \(path)")
        }
        let body = try parts.dropFirst().map { "<p>\(try inline($0))</p>" }.joined(separator: "\n")
        return Card(title: try inline(parts[0]), body: body)
    }
}

func articles(_ name: String) throws -> String {
    try readCards(name).map { "<article>\n\($0.html)\n</article>" }.joined(separator: "\n")
}

struct PolicySection {
    let id: String
    let label: String
    let title: String
    let body: String
}

func readPolicy() throws -> [PolicySection] {
    var ids = Set<String>()
    return try readCards("privacy", heading: "## ").map { card in
        guard let match = card.title.wholeMatch(of: /\[([^\]]+)\]\(#([a-z0-9-]+)\) (.+)/),
              ids.insert(String(match.2)).inserted else {
            throw SiteError("Invalid or duplicate policy heading: \(card.title)")
        }
        let title = String(match.3).replacingOccurrences(of: " (Optional)", with: " <small>Optional</small>")
        return PolicySection(id: String(match.2), label: String(match.1), title: title, body: card.body)
    }
}
