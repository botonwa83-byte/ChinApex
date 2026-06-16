import Foundation

// MARK: - 学习主线「登科之路」：ChinApex 的脊梁
// 每个节点 = 学(方法/术语) → 练(题目) → 战(Boss：采分点透视战例)。

struct KnowledgePoint: Codable, Identifiable {
    let id: String
    let title: String
    let detail: String
    var pitfall: String? = nil
}

struct LearningNode: Codable, Identifiable {
    let id: String
    var order: Int               // 主线序号（1 起，由 MainLineData 按数组位置自动赋值）
    let stage: Stage
    let topic: ChineseTopic
    let title: String
    let tagline: String
    let knowledgePoints: [KnowledgePoint]
    let problemIds: [String]
    var bossCaseId: String? = nil          // Boss：采分点透视战例（主观题 id，带 insight）
    var weaponUnlocked: ChineseWeapon? = nil
}

enum NodeState {
    case locked
    case current
    case completed
}
