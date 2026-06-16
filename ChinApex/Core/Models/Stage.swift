import SwiftUI

// MARK: - 段位系统：ChinApex 脊梁
// 三段递进：初中打基础 → 高中练踩点(主战场) → 冲刺攻压轴。

enum Stage: String, Codable, CaseIterable, Identifiable {
    case junior    // 初中
    case senior    // 高中（主战场）
    case sprint    // 冲刺（天花板）

    var id: String { rawValue }

    var title: String {
        switch self {
        case .junior: return "初中 · 打基础"
        case .senior: return "高中 · 练踩点"
        case .sprint: return "冲刺 · 攻压轴"
        }
    }

    var shortTitle: String {
        switch self {
        case .junior: return "初中"
        case .senior: return "高中"
        case .sprint: return "冲刺"
        }
    }

    var emoji: String {
        switch self {
        case .junior: return "🌱"
        case .senior: return "📖"
        case .sprint: return "🏆"
        }
    }

    var subtitle: String {
        switch self {
        case .junior: return "字词 · 基础默写"
        case .senior: return "采分点 · 高考主线"
        case .sprint: return "全卷压轴 · 综合"
        }
    }

    var color: Color {
        switch self {
        case .junior: return .stageJunior
        case .senior: return .stageSenior
        case .sprint: return .stageOlympiad
        }
    }

    var rank: Int {
        switch self {
        case .junior: return 0
        case .senior: return 1
        case .sprint: return 2
        }
    }

    func unlocks(_ other: Stage) -> Bool { other.rank <= rank }
}
