import Foundation

// MARK: - 诗境·穿越：把名篇变成可走进去的沉浸场景

struct SceneBeat: Codable, Identifiable {
    let id: String
    let narration: String     // 旁白（沉浸式第二人称描述）
    var poemLine: String? = nil  // 此刻浮现的诗句
    var note: String? = nil      // 轻点评（手法 / 情感）
}

struct SceneStory: Codable, Identifiable {
    let id: String
    let title: String
    let author: String
    let dynasty: String
    let mood: String          // 一句话情境基调
    let beats: [SceneBeat]
    let theme: String         // 收束：全篇情感主旨
    let examHooks: [String]   // 钩回考点
}
