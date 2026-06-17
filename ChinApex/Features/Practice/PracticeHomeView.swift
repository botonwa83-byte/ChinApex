import SwiftUI

// MARK: - 题型场（分板块自由刷题）

struct PracticeHomeView: View {
    @ObservedObject private var progress = ProgressManager.shared

    private let topics: [ChineseTopic] = [
        .infoReading, .literaryReading, .classical, .poetry, .dictation, .language, .composition
    ]

    private let columns = [GridItem(.flexible(), spacing: Spacing.md),
                           GridItem(.flexible(), spacing: Spacing.md)]

    private func problems(_ t: ChineseTopic) -> [ChineseProblem] {
        ProblemBank.all.filter { $0.topic == t }
    }

    /// 该板块在「登科之路」第几关教方法（互相导流，建立心智地图）。
    private func mainLineHint(_ t: ChineseTopic) -> String? {
        guard let n = MainLineData.nodes.first(where: { $0.topic == t }) else { return nil }
        return "主线第 \(n.order) 关学方法"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Spacing.lg) {
                    NavigationLink { KnowledgeMapView() } label: {
                        HStack(spacing: Spacing.md) {
                            Image(systemName: "point.3.connected.trianglepath.dotted")
                                .font(.title2)
                                .foregroundColor(.apexLava)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("知识图谱 · 按考点开练")
                                    .font(AppFont.cardTitle)
                                    .foregroundColor(.primary)
                                Text("按题型、难度、知识标签聚合 \(ProblemBank.all.count) 道题")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .cardSurface(padding: Spacing.lg)
                    }
                    .buttonStyle(.plain)

                    LazyVGrid(columns: columns, spacing: Spacing.md) {
                        ForEach(topics) { t in
                            topicCard(t)
                        }
                    }
                }
                .padding(Spacing.xl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("题型场")
        }
    }

    @ViewBuilder
    private func topicCard(_ t: ChineseTopic) -> some View {
        let ps = problems(t)
        NavigationLink {
            if ps.isEmpty {
                ContentUnavailableViewCompat(title: "\(t.name) 题目即将上线",
                                             systemImage: t.icon,
                                             description: "本板块正在补充题目，敬请期待。")
            } else {
                ProblemSessionView(problems: ps, title: t.name)
            }
        } label: {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Image(systemName: t.icon).font(.title2).foregroundColor(t.color)
                Text(t.name).font(AppFont.cardTitle).foregroundColor(.primary)
                Text(ps.isEmpty ? "即将上线" : "\(ps.count) 题")
                    .font(.caption).foregroundColor(.secondary)
                if let hint = mainLineHint(t) {
                    Text(hint).font(.caption2).foregroundColor(t.color.opacity(0.9))
                }
            }
            .frame(maxWidth: .infinity, minHeight: 92, alignment: .topLeading)
            .cardSurface(padding: Spacing.lg)
        }
        .buttonStyle(.plain)
    }
}
