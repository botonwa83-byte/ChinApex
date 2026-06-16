import Foundation

// MARK: - 修辞实验室进度（一张卡的全部变形都揭晓 = 配制完成）

final class RhetoricManager: ObservableObject {
    static let shared = RhetoricManager()

    @Published private(set) var brewed: Set<String> = []
    private let key = "rhetoric_brewed_v1"

    private init() {
        brewed = Set(UserDefaults.standard.stringArray(forKey: key) ?? [])
    }

    func isBrewed(_ id: String) -> Bool { brewed.contains(id) }

    func markBrewed(_ id: String) {
        guard !brewed.contains(id) else { return }
        brewed.insert(id)
        UserDefaults.standard.set(Array(brewed), forKey: key)
    }

    var brewedCount: Int { brewed.count }
}
