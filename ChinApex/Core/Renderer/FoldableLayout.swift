import SwiftUI
import Combine

/// MARK: - 折叠屏适配：以真实窗口宽度判定展开态，而非只看 size class。
/// 普通 iPhone 竖屏约 390~430pt；iPhone Duo 外屏约 466pt、展开内屏约 669pt。
enum FoldableLayout {
    static let wideThreshold: CGFloat = 600

    /// 当前窗口宽度，随横竖屏 / 展开折叠状态变化。
    static var currentWidth: CGFloat {
        let scenes = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .filter { $0.activationState == .foregroundActive }
        let window = scenes.flatMap { $0.windows }.first
        return window?.bounds.width ?? UIScreen.main.bounds.width
    }

    static var isWide: Bool { currentWidth >= wideThreshold }
}

/// 监听折叠 / 旋转导致的宽度变化，驱动 SwiftUI 重新布局。
final class FoldableLayoutMonitor: ObservableObject {
    static let shared = FoldableLayoutMonitor()

    @Published private(set) var width: CGFloat = FoldableLayout.currentWidth

    var isWide: Bool { width >= FoldableLayout.wideThreshold }

    private var cancellables = Set<AnyCancellable>()

    private init() {
        let names: [Notification.Name] = [
            UIDevice.orientationDidChangeNotification,
            UIApplication.didBecomeActiveNotification,
            UIApplication.willEnterForegroundNotification
        ]
        for name in names {
            NotificationCenter.default.publisher(for: name)
                .receive(on: DispatchQueue.main)
                .sink { [weak self] _ in self?.refresh() }
                .store(in: &cancellables)
        }
    }

    func refresh() {
        let newWidth = FoldableLayout.currentWidth
        if abs(newWidth - width) > 1 { width = newWidth }
    }
}

/// 宽屏（折叠屏展开 / iPad）自动分栏，窄屏保持原有栏数。
struct AdaptiveCardGrid<Data: RandomAccessCollection, Content: View>: View where Data.Element: Identifiable {
    private let data: Data
    private let narrowColumns: Int
    private let wideColumns: Int
    private let spacing: CGFloat
    private let content: (Data.Element) -> Content

    @ObservedObject private var foldable = FoldableLayoutMonitor.shared
    @Environment(\.horizontalSizeClass) private var sizeClass

    init(data: Data,
         narrowColumns: Int = 2,
         wideColumns: Int = 3,
         spacing: CGFloat = Spacing.md,
         @ViewBuilder content: @escaping (Data.Element) -> Content) {
        self.data = data
        self.narrowColumns = narrowColumns
        self.wideColumns = wideColumns
        self.spacing = spacing
        self.content = content
    }

    private var columns: Int {
        (foldable.isWide || sizeClass == .regular) ? wideColumns : narrowColumns
    }

    var body: some View {
        LazyVGrid(
            columns: Array(repeating: GridItem(.flexible(), spacing: spacing), count: columns),
            spacing: spacing
        ) {
            ForEach(data, content: content)
        }
    }
}
