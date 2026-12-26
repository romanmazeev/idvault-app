import Foundation

func validate(_ html: String, route: String, root: URL) throws {
    let ids = html.matches(of: /\sid="([^"]+)"/).map { String($0.1) }
    guard Set(ids).count == ids.count else { throw SiteError("Duplicate ID on /\(route)") }
    let base = root.appendingPathComponent(route, isDirectory: true)
    for match in html.matches(of: /\s(?:href|src)="([^"]+)"/) {
        let link = String(match.1)
        if link.hasPrefix("https://") || link.hasPrefix("mailto:") { continue }
        if link.hasPrefix("#") {
            guard ids.contains(String(link.dropFirst())) else {
                throw SiteError("Missing anchor \(link) on /\(route)")
            }
            continue
        }
        var target = base.appendingPathComponent(link).standardizedFileURL
        if link.hasSuffix("/") { target.appendPathComponent("index.html") }
        guard target.path.hasPrefix(root.standardizedFileURL.path + "/"),
              FileManager.default.fileExists(atPath: target.path) else {
            throw SiteError("Missing file \(link) on /\(route)")
        }
    }
}
