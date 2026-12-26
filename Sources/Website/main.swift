import Foundation

let files = FileManager.default
let root = URL(fileURLWithPath: files.currentDirectoryPath, isDirectory: true)

@MainActor func build(into path: String) throws {
    let output = root.appendingPathComponent(path)
    let year = Calendar(identifier: .gregorian).component(.year, from: .now)
    let pages = try Page.allCases.map { ($0.rawValue, try $0.render(year: year)) }
    if files.fileExists(atPath: output.path) { try files.removeItem(at: output) }
    try files.createDirectory(at: output.deletingLastPathComponent(), withIntermediateDirectories: true)
    try files.copyItem(at: root.appendingPathComponent("public"), to: output)
    for (route, html) in pages {
        let directory = output.appendingPathComponent(route)
        try files.createDirectory(at: directory, withIntermediateDirectories: true)
        try html.write(to: directory.appendingPathComponent("index.html"), atomically: true, encoding: .utf8)
    }
    for (route, html) in pages {
        try validate(html, route: route, root: output)
    }
    print("Built \(pages.count) pages in \(path)")
}

do {
    switch Array(CommandLine.arguments.dropFirst()) {
    case ["build"]: try build(into: "dist")
    case ["check"]: try build(into: ".build/check")
    case ["serve"]:
        try build(into: "dist")
        let server = Process()
        server.executableURL = URL(fileURLWithPath: "/usr/bin/env")
        server.arguments = ["python3", "-m", "http.server", "4173", "--bind", "127.0.0.1", "--directory", "dist"]
        try server.run()
        server.waitUntilExit()
        exit(server.terminationStatus)
    default: throw SiteError("Usage: swift run website build|check|serve")
    }
} catch {
    FileHandle.standardError.write(Data("website: \(error)\n".utf8))
    exit(1)
}
