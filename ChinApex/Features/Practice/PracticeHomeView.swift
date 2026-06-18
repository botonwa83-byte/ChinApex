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
            if t == .composition {
                CompositionPracticeHubView(problems: ps)
            } else if ps.isEmpty {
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
                Text(topicSubtitle(t, count: ps.count))
                    .font(.caption).foregroundColor(.secondary)
                    .lineLimit(2)
                if let hint = mainLineHint(t) {
                    Text(hint).font(.caption2).foregroundColor(t.color.opacity(0.9))
                }
            }
            .frame(maxWidth: .infinity, minHeight: 92, alignment: .topLeading)
            .cardSurface(padding: Spacing.lg)
        }
        .buttonStyle(.plain)
    }

    private func topicSubtitle(_ topic: ChineseTopic, count: Int) -> String {
        if topic == .composition {
            return "\(count) 道专项小题 + 完整作文工坊"
        }
        return count == 0 ? "即将上线" : "\(count) 题"
    }
}

// MARK: - 作文专项枢纽

struct CompositionPracticeHubView: View {
    let problems: [ChineseProblem]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: "作文不是只有小题", systemImage: "square.and.pencil", accent: .stageSenior)
                    Text("这里把题型场的作文专项小题，和完整作文工坊的审题、素材、升格、组装法连在一起。")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .cardSurface()

                NavigationLink { CompositionWorkshopView() } label: {
                    hubCard(icon: "pencil.and.outline",
                            title: "进入完整作文工坊",
                            subtitle: "\(CompositionData.all.count) 道母题 · \(CompositionUpgradeData.all.count) 张升格卡 · \(EssayMaterialData.figures.count) 人素材 · \(CompositionAssemblyData.all.count) 套组装法",
                            color: .stageSenior)
                }
                .buttonStyle(.plain)

                if !problems.isEmpty {
                    NavigationLink { ProblemSessionView(problems: problems, title: "作文 · 专项小题") } label: {
                        hubCard(icon: "checklist",
                                title: "刷作文专项小题",
                                subtitle: "\(problems.count) 题：审题立意、结构素材、语言升格",
                                color: .apexLava)
                    }
                    .buttonStyle(.plain)
                }

                VStack(alignment: .leading, spacing: Spacing.md) {
                    SectionHeader(title: "完整练习链路", systemImage: "point.3.connected.trianglepath.dotted", accent: .apexEmerald)
                    chainRow("1", "审题立意", "\(CompositionData.all.count) 道材料母题，先抓关键词和限制条件", .apexStarBlue)
                    chainRow("2", "素材骨架", "\(EssayMaterialData.figures.count) 个人物素材、\(EssayMaterialData.skeletons.count) 套范文骨架", .apexEmerald)
                    chainRow("3", "语言升格", "\(CompositionUpgradeData.all.count) 张前后对照卡，练可提分的句子零件", .apexLava)
                    chainRow("4", "考场组装", "\(CompositionAssemblyData.all.count) 套模板，把零件组装成完整文章", .apexGold)
                }
                .cardSurface()
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("作文专项")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func hubCard(icon: String, title: String, subtitle: String, color: Color) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
                .frame(width: 42, height: 42)
                .background(color.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(AppFont.cardTitle)
                    .foregroundColor(.primary)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
        .overlay(RoundedRectangle(cornerRadius: Radius.card).stroke(color.opacity(0.3), lineWidth: 1))
    }

    private func chainRow(_ index: String, _ title: String, _ detail: String, _ color: Color) -> some View {
        HStack(alignment: .top, spacing: Spacing.sm) {
            Text(index)
                .font(AppFont.chip)
                .foregroundColor(.white)
                .frame(width: 24, height: 24)
                .background(color)
                .clipShape(Circle())
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.bold))
                    .foregroundColor(.primary)
                Text(detail)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
