import Foundation

// MARK: - 炼字（一字之师）：炼字工坊的核心数据

struct WordPolish: Codable, Identifiable {
    let id: String
    let before: String       // 空格前文字
    let after: String        // 空格后文字
    let options: [String]    // 候选字
    let bestIndex: Int       // 最妙的那个
    let source: String       // 出处
    let why: String          // 为什么最妙（炼字分析）
    let anecdote: String     // 典故 / 大师推敲

    var best: String { options[bestIndex] }
    func filled(_ ch: String) -> String { before + ch + after }
}
