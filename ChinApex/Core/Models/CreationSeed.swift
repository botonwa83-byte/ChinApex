import Foundation

// MARK: - 创作种子：从消费到创造（仿写 / 续写 / 扩写 + AI 预置范例点评）

struct CreationSeed: Codable, Identifiable {
    let id: String
    let kind: String         // 仿写 / 续写 / 扩写
    let prompt: String       // 任务说明
    let material: String     // 给定材料（例句 / 开头 / 原句）
    let tips: [String]       // 写前小提示
    let example: String      // AI 预置精彩范例
    let commentary: String   // 点评（钩回作文语言考点）
}
