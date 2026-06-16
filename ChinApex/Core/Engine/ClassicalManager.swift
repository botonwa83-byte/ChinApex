import Foundation

// MARK: - 文言解码进度（闪卡标记掌握；对译句破解）

final class ClassicalManager: ObservableObject {
    static let shared = ClassicalManager()

    @Published private(set) var mastered: Set<String> = []
    @Published private(set) var decoded: Set<String> = []
    private let masteredKey = "classical_mastered_v1"
    private let decodedKey = "classical_decoded_v1"

    private init() {
        mastered = Set(UserDefaults.standard.stringArray(forKey: masteredKey) ?? [])
        decoded = Set(UserDefaults.standard.stringArray(forKey: decodedKey) ?? [])
    }

    func isMastered(_ id: String) -> Bool { mastered.contains(id) }
    func toggleMastered(_ id: String) {
        if mastered.contains(id) { mastered.remove(id) } else { mastered.insert(id) }
        UserDefaults.standard.set(Array(mastered), forKey: masteredKey)
    }
    var masteredCount: Int { mastered.count }

    func isDecoded(_ id: String) -> Bool { decoded.contains(id) }
    func markDecoded(_ id: String) {
        guard !decoded.contains(id) else { return }
        decoded.insert(id)
        UserDefaults.standard.set(Array(decoded), forKey: decodedKey)
    }
    var decodedCount: Int { decoded.count }
}
