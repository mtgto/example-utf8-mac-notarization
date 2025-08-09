import Foundation

public func readResource() throws -> String {
    // NOTE: `Bundle.module.url(forResource: "ガ", withExtension: "txt")` returns nil...
    if let urls = Bundle.module.urls(forResourcesWithExtension: "txt", subdirectory: nil) {
        return try String(contentsOf: urls[0], encoding: .utf8)
    } else {
        return "File not found"
    }
}
