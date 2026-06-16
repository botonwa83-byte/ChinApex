import Foundation

// MARK: - 对对子（对联）：给上联，对出下联，练对偶与词性相对

struct Couplet: Codable, Identifiable {
    let id: String
    let upper: String          // 上联
    let lower: String          // 正确下联
    let distractors: [String]  // 干扰下联（对仗不工 / 意境不合）
    let note: String           // 点评（为何这样对：词性 / 结构 / 意境）
    let source: String         // 出处（诗词对偶句 / 名联）
}
