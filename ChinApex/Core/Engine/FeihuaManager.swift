import Foundation

// MARK: - 飞花令战绩（每个令字记录最佳连胜；清空名句库 = 通关）

final class FeihuaManager: ObservableObject {
    static let shared = FeihuaManager()

    @Published private(set) var bestStreak: [String: Int] = [:]
    @Published private(set) var cleared: Set<String> = []

    private let bestKey = "feihua_best_v1"
    private let clearedKey = "feihua_cleared_v1"

    private init() {
        if let dict = UserDefaults.standard.dictionary(forKey: bestKey) as? [String: Int] {
            bestStreak = dict
        }
        cleared = Set(UserDefaults.standard.stringArray(forKey: clearedKey) ?? [])
    }

    func best(_ topicId: String) -> Int { bestStreak[topicId] ?? 0 }
    func isCleared(_ topicId: String) -> Bool { cleared.contains(topicId) }
    var clearedCount: Int { cleared.count }

    /// 记录一局战绩：刷新最佳连胜，若清空整库则记为通关。
    func record(topicId: String, streak: Int, won: Bool) {
        if streak > best(topicId) {
            bestStreak[topicId] = streak
            UserDefaults.standard.set(bestStreak, forKey: bestKey)
        }
        if won && !cleared.contains(topicId) {
            cleared.insert(topicId)
            UserDefaults.standard.set(Array(cleared), forKey: clearedKey)
        }
    }
}
