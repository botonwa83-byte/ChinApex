import SwiftUI

// MARK: - 智能复习（SM-2 到期题）

struct ReviewView: View {
    @ObservedObject private var scheduler = ReviewScheduler.shared

    private var dueProblems: [ChineseProblem] {
        scheduler.dueProblems().compactMap { item in
            ProblemBank.all.first { $0.id == item.problemId }
        }
    }

    var body: some View {
        Group {
            if dueProblems.isEmpty {
                ContentUnavailableViewCompat(title: "暂无到期复习",
                                             systemImage: "checkmark.circle",
                                             description: "做过的题会按 1/3/7/15/30/60 天自动排期，到期来这里巩固。")
            } else {
                ScrollView {
                    VStack(spacing: Spacing.lg) {
                        Text("今日到期 \(dueProblems.count) 题")
                            .font(.subheadline.bold()).foregroundColor(.apexLava)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ForEach(dueProblems) { p in
                            ProblemCard(problem: p)
                        }
                    }
                    .padding(Spacing.xl)
                    .readableWidth()
                }
                .background(Color.apexBackground.ignoresSafeArea())
            }
        }
        .navigationTitle("智能复习")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - 学情诊断

struct DiagnosisView: View {
    @ObservedObject private var progress = ProgressManager.shared

    private var diags: [ProgressManager.NodeDiagnosis] { progress.diagnosis() }
    private var weakKnowledge: [ProgressManager.KnowledgeDiagnosis] { progress.weakKnowledge() }

    var body: some View {
        Group {
            if diags.isEmpty {
                ContentUnavailableViewCompat(title: "还没有练习数据",
                                             systemImage: "chart.bar",
                                             description: "练几道题后，这里按板块正确率帮你找出最弱项。")
            } else {
                ScrollView {
                    VStack(spacing: Spacing.md) {
                        if !weakKnowledge.isEmpty {
                            VStack(alignment: .leading, spacing: Spacing.sm) {
                                SectionHeader(title: "薄弱知识点", systemImage: "scope", accent: .apexLava)
                                ForEach(weakKnowledge) { k in
                                    NavigationLink {
                                        ProblemSessionView(problems: practiceProblems(for: k.tag), title: k.tag)
                                    } label: {
                                        knowledgeRow(k)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .cardSurface(padding: Spacing.lg)
                        }
                        SectionHeader(title: "主线板块", systemImage: "chart.bar", accent: .apexStarBlue)
                        ForEach(diags) { d in diagRow(d) }
                    }
                    .padding(Spacing.xl)
                    .readableWidth()
                }
                .background(Color.apexBackground.ignoresSafeArea())
            }
        }
        .navigationTitle("学情诊断")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func knowledgeRow(_ k: ProgressManager.KnowledgeDiagnosis) -> some View {
        HStack(spacing: Spacing.sm) {
            VStack(alignment: .leading, spacing: 3) {
                Text(k.tag).font(.subheadline.weight(.semibold))
                Text("已练 \(k.attempted) 次 · 答对 \(k.correct) · 点此专项重练")
                    .font(.caption2).foregroundColor(.secondary)
            }
            Spacer()
            Text("\(Int(k.accuracy * 100))%")
                .font(.caption.bold().monospacedDigit())
                .foregroundColor(k.accuracy >= 0.6 ? .apexEmerald : .apexDanger)
            Image(systemName: "chevron.right")
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }

    private func practiceProblems(for tag: String) -> [ChineseProblem] {
        let matched = ProblemBank.all.filter { $0.resolvedKnowledgeTags.contains(tag) }
        return matched.isEmpty ? ProblemBank.all : matched
    }

    private func diagRow(_ d: ProgressManager.NodeDiagnosis) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack {
                Text(d.node.title).font(AppFont.cardTitle)
                Spacer()
                Text("\(Int(d.accuracy * 100))%")
                    .font(.subheadline.bold())
                    .foregroundColor(d.accuracy >= 0.6 ? .apexEmerald : .apexDanger)
            }
            ProgressView(value: d.accuracy).tint(d.accuracy >= 0.6 ? .apexEmerald : .apexDanger)
            Text("已练 \(d.attempted) 次 · 答对 \(d.correct)").font(.caption2).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }
}
