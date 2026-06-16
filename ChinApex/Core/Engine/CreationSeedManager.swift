import Foundation

// MARK: - 创作种子进度（看过精彩范例 = 已播种）

final class CreationSeedManager: ObservableObject {
    static let shared = CreationSeedManager()

    @Published private(set) var sown: Set<String> = []
    private let key = "creationseed_sown_v1"

    private init() {
        sown = Set(UserDefaults.standard.stringArray(forKey: key) ?? [])
    }

    func isSown(_ id: String) -> Bool { sown.contains(id) }

    func markSown(_ id: String) {
        guard !sown.contains(id) else { return }
        sown.insert(id)
        UserDefaults.standard.set(Array(sown), forKey: key)
    }

    var sownCount: Int { sown.count }
}
