import Foundation

// MARK: - 文言解码：实词虚词闪卡 + 文言对译逐字解谜

/// 一个义项 / 用法（闪卡的一条）。
struct ClassicalSense: Codable, Identifiable {
    let id: String
    let meaning: String   // 义项 / 用法（如「转折，译『却』」）
    let example: String   // 例句
    let source: String    // 出处
}

/// 一个文言字（虚词或实词）及其多个义项。
struct ClassicalWord: Codable, Identifiable {
    let id: String
    let word: String      // 字，如「之」
    let category: String  // 虚词 / 实词
    let senses: [ClassicalSense]
    let examNote: String  // 考点提示
}

/// 对译解谜中的一个词块。
struct GlossToken: Codable, Identifiable {
    let id: String
    let text: String      // 原文词块
    let gloss: String     // 今译 / 注释（空串表示标点或无需注）
}

/// 一句文言（逐字解谜 + 整句翻译 + 翻译采分点）。
struct ClassicalSentence: Codable, Identifiable {
    let id: String
    let source: String
    let tokens: [GlossToken]
    let translation: String  // 整句翻译
    let examPoint: String    // 翻译采分点（句式 / 活用 / 通假 / 重点词）
}

/// 文言文化常识卡：官职、科举、礼制、年龄称谓等高频背景知识。
struct ClassicalCultureCard: Codable, Identifiable {
    let id: String
    let title: String
    let category: String
    let summary: String
    let examples: [String]
    let examNote: String
}
