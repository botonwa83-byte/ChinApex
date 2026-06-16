import Foundation

// MARK: - 意象（语文的「元素」）：意象宇宙的核心数据

struct ImageryLine: Codable, Identifiable {
    let line: String        // 名句
    let source: String      // 出处（作者《篇名》）
    let emotion: String     // 此处寄托的情感
    var id: String { line }
}

struct Imagery: Codable, Identifiable {
    let id: String
    let symbol: String      // 星上的字，如「月」
    let name: String        // 名称，如「明月」
    let meanings: [String]  // 情感谱系：思乡 / 团圆 / 孤高 / 永恒…
    let lines: [ImageryLine]
    let examNote: String    // 钩回考点：古诗鉴赏怎么考
    // 星图归一化坐标（0...1）
    let x: Double
    let y: Double
}
