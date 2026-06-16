import SwiftUI

// MARK: - 练习会话：客观题判对错 + 主观题采分点自评

struct ProblemSessionView: View {
    let problems: [ChineseProblem]
    let title: String
    @State private var index = 0

    var body: some View {
        VStack(spacing: 0) {
            ProgressView(value: Double(index + 1), total: Double(max(problems.count, 1)))
                .tint(.apexLava)
                .padding(.horizontal, Spacing.xl).padding(.top, Spacing.sm)

            ScrollView {
                if problems.indices.contains(index) {
                    ProblemCard(problem: problems[index])
                        .id(problems[index].id)
                        .padding(Spacing.xl)
                        .readableWidth()
                }
            }

            HStack {
                Button("上一题") { if index > 0 { index -= 1 } }
                    .disabled(index == 0)
                Spacer()
                Text("\(index + 1) / \(problems.count)").font(.caption).foregroundColor(.secondary)
                Spacer()
                Button("下一题") { if index < problems.count - 1 { index += 1 } }
                    .disabled(index >= problems.count - 1)
            }
            .padding(Spacing.lg)
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - 单题卡（按 kind 分流）

struct ProblemCard: View {
    let problem: ChineseProblem

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(spacing: 6) {
                TagChip(text: problem.topic.name, color: problem.topic.color)
                if let w = problem.weapon { TagChip(text: w.name, color: .apexGold) }
            }
            Text(problem.content).font(.body).fixedSize(horizontal: false, vertical: true)

            if problem.isObjective {
                ObjectiveBody(problem: problem)
            } else {
                SubjectiveBody(problem: problem)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}

// MARK: - 客观题

private struct ObjectiveBody: View {
    let problem: ChineseProblem
    @ObservedObject private var progress = ProgressManager.shared
    @State private var picked: Int? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            ForEach(Array(problem.options.enumerated()), id: \.offset) { i, opt in
                Button { pick(i) } label: { optionRow(i, opt) }
                    .buttonStyle(.plain)
                    .disabled(picked != nil)
            }
            if picked != nil {
                explanation
            }
        }
    }

    private func optionRow(_ i: Int, _ opt: String) -> some View {
        let isAns = i == problem.answerIndex
        let chosen = picked == i
        var bg = Color.apexBackground
        if picked != nil {
            if isAns { bg = Color.apexEmerald.opacity(0.18) }
            else if chosen { bg = Color.apexDanger.opacity(0.18) }
        }
        return HStack(alignment: .top, spacing: Spacing.sm) {
            Text(letter(i)).font(.subheadline.bold()).foregroundColor(.apexLava)
            Text(opt).font(.subheadline).foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
            Spacer()
            if picked != nil && isAns { Image(systemName: "checkmark.circle.fill").foregroundColor(.apexEmerald) }
            if picked != nil && chosen && !isAns { Image(systemName: "xmark.circle.fill").foregroundColor(.apexDanger) }
        }
        .padding(Spacing.md)
        .background(bg)
        .cornerRadius(Radius.inner)
        .overlay(RoundedRectangle(cornerRadius: Radius.inner).stroke(Color.secondary.opacity(0.15)))
    }

    private var explanation: some View {
        VStack(alignment: .leading, spacing: 4) {
            Label(picked == problem.answerIndex ? "回答正确" : "回答错误",
                  systemImage: picked == problem.answerIndex ? "checkmark.seal.fill" : "xmark.seal.fill")
                .font(.subheadline.bold())
                .foregroundColor(picked == problem.answerIndex ? .apexEmerald : .apexDanger)
            Text(problem.explanation).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, Spacing.xs)
    }

    private func pick(_ i: Int) {
        guard picked == nil else { return }
        picked = i
        progress.record(problemId: problem.id, correct: i == problem.answerIndex)
    }

    private func letter(_ i: Int) -> String { String(UnicodeScalar(65 + i)!) }
}

// MARK: - 主观题（采分点自评 = 灵魂）

private struct SubjectiveBody: View {
    let problem: ChineseProblem
    @ObservedObject private var progress = ProgressManager.shared
    @State private var revealed = false
    @State private var hit: Set<String> = []
    @State private var recorded = false

    private var insight: ScoringInsight? { problem.insight }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            if !revealed {
                Text("先在纸上/心里作答，再对照采分点自评。")
                    .font(.caption).foregroundColor(.secondary)
                Button { withAnimation { revealed = true } } label: {
                    Label("对照采分点", systemImage: "eye")
                        .font(.subheadline.bold()).foregroundColor(.white)
                        .frame(maxWidth: .infinity).padding(Spacing.md)
                        .background(Color.apexLava).cornerRadius(Radius.inner)
                }
                .buttonStyle(.plain)
            } else if let ins = insight {
                ScoringInsightContent(insight: ins, hit: $hit)
                scoreBar(ins)
            }
        }
        .onChange(of: hit) { _ in recordIfNeeded() }
    }

    private func scoreBar(_ ins: ScoringInsight) -> some View {
        let got = ins.scoringPoints.filter { hit.contains($0.id) }.reduce(0.0) { $0 + $1.points }
        let rate = ins.fullScore == 0 ? 0 : got / ins.fullScore
        return VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("自评得分").font(.subheadline.bold())
                Spacer()
                Text("\(fmt(got)) / \(fmt(ins.fullScore)) 分")
                    .font(.subheadline.bold())
                    .foregroundColor(rate >= 0.6 ? .apexEmerald : .apexDanger)
            }
            ProgressView(value: rate).tint(rate >= 0.6 ? .apexEmerald : .apexDanger)
            Text(rate >= 0.6 ? "达标！漏掉的采分点已记入复习。" : "未达标，重点补漏掉的采分点。")
                .font(.caption).foregroundColor(.secondary)
        }
        .padding(.top, Spacing.xs)
    }

    private func recordIfNeeded() {
        guard revealed, let ins = insight, !recorded else { return }
        recorded = true
        let got = ins.scoringPoints.filter { hit.contains($0.id) }.reduce(0.0) { $0 + $1.points }
        let rate = ins.fullScore == 0 ? 0 : got / ins.fullScore
        progress.recordSelfGrade(problemId: problem.id, scoreRate: rate)
    }

    private func fmt(_ d: Double) -> String {
        d == d.rounded() ? String(Int(d)) : String(format: "%.1f", d)
    }
}

// MARK: - 采分点内容（自评勾选 / 只读展示共用）

struct ScoringInsightContent: View {
    let insight: ScoringInsight
    var hit: Binding<Set<String>>? = nil   // 传入则可勾选自评；nil 为只读

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            if let t = insight.template {
                Label(t, systemImage: "text.book.closed")
                    .font(.caption).foregroundColor(.apexStarBlue)
                    .padding(Spacing.sm)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.apexStarBlue.opacity(0.1)).cornerRadius(Radius.chip)
            }

            Text("采分点").font(.subheadline.bold())
            ForEach(insight.scoringPoints) { sp in pointRow(sp) }

            DisclosureGroup("参考答案") {
                Text(insight.referenceAnswer).font(.subheadline).foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }.font(.subheadline.bold())

            Label(insight.graderNote, systemImage: "person.fill.viewfinder")
                .font(.caption).foregroundColor(.primary)
                .padding(Spacing.sm)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.apexGold.opacity(0.12)).cornerRadius(Radius.chip)

            if !insight.commonTraps.isEmpty {
                VStack(alignment: .leading, spacing: 4) {
                    Text("常见坑").font(.caption.bold()).foregroundColor(.apexDanger)
                    ForEach(Array(insight.commonTraps.enumerated()), id: \.offset) { _, t in
                        Label(t, systemImage: "exclamationmark.triangle").font(.caption).foregroundColor(.secondary)
                    }
                }
            }
        }
    }

    private func pointRow(_ sp: ScoringPoint) -> some View {
        let checked = hit?.wrappedValue.contains(sp.id) ?? false
        return Button {
            guard let hit else { return }
            if checked { hit.wrappedValue.remove(sp.id) } else { hit.wrappedValue.insert(sp.id) }
        } label: {
            HStack(alignment: .top, spacing: Spacing.sm) {
                Image(systemName: hit == nil ? "circle.fill" : (checked ? "checkmark.circle.fill" : "circle"))
                    .foregroundColor(checked ? .apexEmerald : (hit == nil ? .apexLava : .secondary))
                    .font(hit == nil ? .caption2 : .body)
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text(sp.keyword).font(.subheadline).foregroundColor(.primary)
                        if let term = sp.term {
                            Text(term).font(AppFont.chip).foregroundColor(.apexMystery)
                                .padding(.horizontal, 6).padding(.vertical, 1)
                                .background(Color.apexMystery.opacity(0.12)).cornerRadius(4)
                        }
                        Spacer()
                        Text("\(fmt(sp.points))分").font(AppFont.chip).foregroundColor(.apexLava)
                    }
                    Text(sp.hint).font(.caption).foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(Spacing.sm)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(checked ? Color.apexEmerald.opacity(0.1) : Color.clear)
            .cornerRadius(Radius.chip)
        }
        .buttonStyle(.plain)
        .disabled(hit == nil)
    }

    private func fmt(_ d: Double) -> String {
        d == d.rounded() ? String(Int(d)) : String(format: "%.1f", d)
    }
}

// MARK: - 采分点透视战例（Boss · 只读展示，采分殿堂复用）

struct ScoringInsightView: View {
    let problem: ChineseProblem
    @ObservedObject private var progress = ProgressManager.shared

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.md) {
                HStack(spacing: 6) {
                    TagChip(text: "采分点透视", color: .apexLava)
                    TagChip(text: problem.topic.name, color: problem.topic.color)
                }
                Text(problem.content).font(.body).fixedSize(horizontal: false, vertical: true)
                if let ins = problem.insight {
                    ScoringInsightContent(insight: ins)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("阅卷人之眼")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { progress.markBossViewed(problem.id) }
    }
}
