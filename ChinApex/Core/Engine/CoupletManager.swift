import Foundation

// MARK: - 对对子进度（首次即对出正确下联 = 对成）

final class CoupletManager: ObservableObject {
    static let shared = CoupletManager()

    @Published private(set) var solved: Set<String> = []
    private let key = "couplet_solved_v1"

    private init() {
        solved = Set(UserDefaults.standard.stringArray(forKey: key) ?? [])
    }

    func isSolved(_ id: String) -> Bool { solved.contains(id) }

    func markSolved(_ id: String) {
        guard !solved.contains(id) else { return }
        solved.insert(id)
        UserDefaults.standard.set(Array(solved), forKey: key)
    }

    var solvedCount: Int { solved.count }
}
