import Foundation

// MARK: - 成语接龙：尾字接首字，游戏化积累成语 + 释义

struct Idiom: Codable, Identifiable {
    let id: String
    let word: String      // 成语
    let meaning: String   // 释义
    var firstChar: String { String(word.prefix(1)) }
    var lastChar: String { String(word.suffix(1)) }
}

/// 一条预先编好的合法接龙链（每个成语首字 == 前一成语尾字）。
struct IdiomChain: Codable, Identifiable {
    let id: String
    let title: String
    let idioms: [Idiom]
}
