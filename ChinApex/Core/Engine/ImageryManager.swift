import Foundation

// MARK: - 意象点亮记录（探索过的意象星点亮）

final class ImageryManager: ObservableObject {
    static let shared = ImageryManager()

    @Published private(set) var visited: Set<String> = []
    private let key = "imagery_visited_v1"

    private init() {
        visited = Set(UserDefaults.standard.stringArray(forKey: key) ?? [])
    }

    func isLit(_ id: String) -> Bool { visited.contains(id) }

    func light(_ id: String) {
        guard !visited.contains(id) else { return }
        visited.insert(id)
        UserDefaults.standard.set(Array(visited), forKey: key)
    }

    var litCount: Int { visited.count }
}
