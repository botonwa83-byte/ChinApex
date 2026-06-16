import Foundation

// MARK: - 诗境穿越游历记录

final class SceneStoryManager: ObservableObject {
    static let shared = SceneStoryManager()

    @Published private(set) var visited: Set<String> = []
    private let key = "scene_visited_v1"

    private init() {
        visited = Set(UserDefaults.standard.stringArray(forKey: key) ?? [])
    }

    func isVisited(_ id: String) -> Bool { visited.contains(id) }

    func markVisited(_ id: String) {
        guard !visited.contains(id) else { return }
        visited.insert(id)
        UserDefaults.standard.set(Array(visited), forKey: key)
    }

    var visitedCount: Int { visited.count }
}
