import Foundation

// MARK: - 术语模板（语文的「公式」）

struct TermEntry: Codable, Identifiable {
    let term: String
    let meaning: String
    var id: String { term }
}

struct AnswerTemplate: Codable, Identifiable {
    let id: String
    let category: String        // 如「诗歌情感题」
    let weapon: ChineseWeapon
    let signal: String          // 何时使用
    let structure: [String]     // 作答结构步骤
    let terms: [TermEntry]      // 该类常用术语
    let example: String         // 一句话范例
}

// MARK: - 默写（情境默写，可自评）

struct DictationEntry: Codable, Identifiable {
    let id: String
    let source: String          // 篇目
    let situation: String       // 情境提示
    let lines: [String]         // 应填名句（逐句一个采分点）
    let tricky: [String]        // 易错字
}

// MARK: - 语文巨人（情感钩子）

struct Giant: Codable, Identifiable {
    let id: String
    let name: String
    let era: String
    let title: String           // 称号，如「诗圣」
    let intro: String
    let masterpieces: [String]  // 代表作
    let examHook: String        // 钩回考点：高考常考什么
    let icon: String
}

// MARK: - 故事档案馆（篇末钩回考点）

struct LoreStory: Codable, Identifiable {
    let id: String
    let title: String
    let body: String
    let examHook: String        // 钩回名篇默写/阅读考点
}

// MARK: - 作文题 + 范文 + 升格量表

struct RubricItem: Codable, Identifiable {
    let id: String
    let dimension: String       // 内容 / 表达 / 发展
    let descriptor: String      // 评分描述
    let maxScore: Int
}

struct ModelEssay: Codable, Identifiable {
    let id: String
    let title: String
    let level: String           // 满分 / 一类
    let excerpt: String
    let highlights: [String]
}

struct CompositionPrompt: Codable, Identifiable {
    let id: String
    let type: String            // 材料作文 / 命题 / 话题
    let material: String
    let interpretKeys: [String] // 审题要点（抓关键词）
    let validAngles: [String]   // 参考立意角度
    let offTopicRedlines: [String] // 跑题红线
    let rubric: [RubricItem]
    let models: [ModelEssay]
}
