import SwiftUI

// MARK: - 配色（ChinApex「水墨黛青 + 朱砂」国风书卷调；apex* 语义名沿用家族，便于复用）
// stage* 为段位色：初中 / 高中 / 冲刺。

extension Color {
    // MARK: 自适应底色（米纸 / 水墨夜）
    static let apexBackground = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x14171C) : UIColor(hex6: 0xF4EFE6)
    })
    static let apexCardSurface = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x1F242B) : UIColor(hex6: 0xFFFFFF)
    })
    static let mysteryBackground = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x18202A) : UIColor(hex6: 0xEAF0F4)
    })
    static let mysteryPaper = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x2A2620) : UIColor(hex6: 0xFBF4E4)
    })

    // MARK: 强调色
    /// 主强调 = 朱砂红（取代家族里的 lava 角色，语义名保留）
    static let apexLava = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0xE0594A) : UIColor(hex6: 0xC8443A)
    })
    /// 青瓷绿
    static let apexEmerald = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x4FB6A3) : UIColor(hex6: 0x2E9C88)
    })
    /// 黛青蓝
    static let apexStarBlue = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x6E97C8) : UIColor(hex6: 0x3E5C76)
    })
    static let apexDanger = Color(UIColor { _ in UIColor(hex6: 0xD9544D) })
    /// 黛紫
    static let apexMystery = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x9686C0) : UIColor(hex6: 0x6E5FA0)
    })
    /// 赭金
    static let apexGold = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0xD4AF5A) : UIColor(hex6: 0xBE9239)
    })

    // MARK: 段位色
    /// 初中（竹青）
    static let stageJunior = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x8FB36B) : UIColor(hex6: 0x73964F)
    })
    /// 高中（主战场，朱砂）
    static let stageSenior = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0xE0594A) : UIColor(hex6: 0xC8443A)
    })
    /// 冲刺（天花板，黛青）
    static let stageOlympiad = Color(UIColor { tc in
        tc.userInterfaceStyle == .dark ? UIColor(hex6: 0x6E97C8) : UIColor(hex6: 0x3E5C76)
    })
}

extension UIColor {
    convenience init(hex6: UInt32) {
        self.init(
            red:   CGFloat((hex6 >> 16) & 0xFF) / 255,
            green: CGFloat((hex6 >> 8)  & 0xFF) / 255,
            blue:  CGFloat( hex6        & 0xFF) / 255,
            alpha: 1
        )
    }
}

// MARK: - 外观偏好

enum AppearancePreference: String, CaseIterable, Identifiable {
    case system, light, dark
    var id: String { rawValue }
    var label: String {
        switch self {
        case .system: return "跟随系统"
        case .light:  return "浅色"
        case .dark:   return "深色"
        }
    }
    var icon: String {
        switch self {
        case .system: return "circle.lefthalf.filled"
        case .light:  return "sun.max.fill"
        case .dark:   return "moon.fill"
        }
    }
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light:  return .light
        case .dark:   return .dark
        }
    }
}

final class AppearanceManager: ObservableObject {
    static let shared = AppearanceManager()
    private let storageKey = "appearance_preference"
    @Published var preference: AppearancePreference {
        didSet { UserDefaults.standard.set(preference.rawValue, forKey: storageKey) }
    }
    var colorScheme: ColorScheme? { preference.colorScheme }
    private init() {
        let raw = UserDefaults.standard.string(forKey: storageKey) ?? ""
        preference = AppearancePreference(rawValue: raw) ?? .system
    }
}
