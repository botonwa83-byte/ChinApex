import Foundation

// MARK: - 成语接龙战绩（每条链记录最长接龙；接到底 = 通关）

final class IdiomManager: ObservableObject {
    static let shared = IdiomManager()

    @Published private(set) var best: [String: Int] = [:]
    @Published private(set) var cleared: Set<String> = []
    private let bestKey = "idiom_best_v1"
    private let clearedKey = "idiom_cleared_v1"

    private init() {
        if let dict = UserDefaults.standard.dictionary(forKey: bestKey) as? [String: Int] {
            best = dict
        }
        cleared = Set(UserDefaults.standard.stringArray(forKey: clearedKey) ?? [])
    }

    func bestReached(_ chainId: String) -> Int { best[chainId] ?? 0 }
    func isCleared(_ chainId: String) -> Bool { cleared.contains(chainId) }
    var clearedCount: Int { cleared.count }

    func record(chainId: String, reached: Int, won: Bool) {
        if reached > bestReached(chainId) {
            best[chainId] = reached
            UserDefaults.standard.set(best, forKey: bestKey)
        }
        if won && !cleared.contains(chainId) {
            cleared.insert(chainId)
            UserDefaults.standard.set(Array(cleared), forKey: clearedKey)
        }
    }
}
