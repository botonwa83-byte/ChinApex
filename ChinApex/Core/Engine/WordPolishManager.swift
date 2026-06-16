import Foundation

// MARK: - 炼字工坊进度（首次即选中最妙字 = 通关）

final class WordPolishManager: ObservableObject {
    static let shared = WordPolishManager()

    @Published private(set) var solved: Set<String> = []
    private let key = "wordpolish_solved_v1"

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
