import Foundation

// MARK: - 修辞魔法实验室：同一个意思，用不同修辞「变美」

/// 一种修辞变形（把朴素原意施一道「魔法」）。
struct RhetoricSpell: Codable, Identifiable {
    let id: String
    let device: String     // 修辞手法（比喻/拟人/夸张/排比/对偶/反问/通感/反复…）
    let sentence: String   // 变美后的句子
    let effect: String     // 效果说明（钩回赏析/语用考点）
}

/// 一张魔法卡：一句朴素原意 + 若干修辞变形。
struct RhetoricCard: Codable, Identifiable {
    let id: String
    let plain: String          // 朴素原意
    let spells: [RhetoricSpell]
}
