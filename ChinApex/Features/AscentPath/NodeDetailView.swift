import SwiftUI

// MARK: - 节点详情：学 → 练 → 战

struct NodeDetailView: View {
    let node: LearningNode
    @ObservedObject private var progress = ProgressManager.shared

    private var problems: [ChineseProblem] {
        node.problemIds.compactMap { id in ProblemBank.all.first { $0.id == id } }
    }
    private var bossCase: ChineseProblem? {
        guard let bid = node.bossCaseId else { return nil }
        return ProblemBank.all.first { $0.id == bid }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                header

                // 学
                section("学 · 方法与术语", icon: "lightbulb.fill", color: .apexGold)
                ForEach(node.knowledgePoints) { kp in knowledgeCard(kp) }

                // 战（Boss：采分点透视）
                if let boss = bossCase {
                    section("战 · 采分点透视战例", icon: "eye.fill", color: .apexLava)
                    NavigationLink { ScoringInsightView(problem: boss) } label: {
                        bossCard(boss)
                    }.buttonStyle(.plain)
                }

                // 练
                if !problems.isEmpty {
                    section("练 · 关卡题目（\(problems.count)）", icon: "square.and.pencil", color: .apexStarBlue)
                    NavigationLink { ProblemSessionView(problems: problems, title: node.title) } label: {
                        startCard
                    }.buttonStyle(.plain)
                } else {
                    Text("本关题目即将上线。").font(.caption).foregroundColor(.secondary)
                }

                if let w = node.weaponUnlocked {
                    weaponCard(w)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("第 \(node.order) 关")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(spacing: 6) {
                TagChip(text: node.stage.shortTitle, color: node.stage.color)
                TagChip(text: node.topic.name, color: node.topic.color)
            }
            Text(node.title).font(.system(size: 22, weight: .black, design: .serif))
            Text(node.tagline).font(.subheadline).foregroundColor(.secondary)
            if !node.problemIds.isEmpty {
                ProgressView(value: progress.nodeProgress(node))
                    .tint(node.stage.color)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func section(_ title: String, icon: String, color: Color) -> some View {
        SectionHeader(title: title, systemImage: icon, accent: color)
            .padding(.top, Spacing.xs)
    }

    private func knowledgeCard(_ kp: KnowledgePoint) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(kp.title).font(AppFont.cardTitle)
            Text(kp.detail).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            if let p = kp.pitfall {
                Label(p, systemImage: "exclamationmark.triangle.fill")
                    .font(.caption).foregroundColor(.apexDanger)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.lg)
    }

    private func bossCard(_ boss: ChineseProblem) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: "eye.fill").font(.title2).foregroundColor(.apexLava)
            VStack(alignment: .leading, spacing: 2) {
                Text("阅卷人之眼").font(AppFont.cardTitle)
                Text(boss.content).font(.caption).foregroundColor(.secondary).lineLimit(2)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
        .overlay(RoundedRectangle(cornerRadius: Radius.card).stroke(Color.apexLava.opacity(0.4), lineWidth: 1))
    }

    private var startCard: some View {
        HStack {
            Image(systemName: "play.circle.fill").font(.title2).foregroundColor(.apexStarBlue)
            Text("开始练习").font(AppFont.cardTitle)
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }

    private func weaponCard(_ w: ChineseWeapon) -> some View {
        HStack(alignment: .top, spacing: Spacing.md) {
            Image(systemName: w.icon).font(.title3).foregroundColor(.apexGold)
            VStack(alignment: .leading, spacing: 2) {
                Text("武器 · \(w.name)").font(AppFont.cardTitle)
                Text(w.insight).font(.caption).foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
        }
        .cardSurface(padding: Spacing.lg)
    }
}
