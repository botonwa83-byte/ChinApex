import SwiftUI

// MARK: - 练习会话：客观题判对错 + 主观题采分点自评

struct ProblemSessionView: View {
    let problems: [ChineseProblem]
    let title: String
    @State private var index = 0

    // 限时模式（良师益友 P5）：默认关闭，可一键开启倒计时，练「紧迫感下的准确率」。
    @State private var remaining: Int? = nil
    @State private var timedUp = false
    private let tick = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    /// 时间预算：阅读类每题更慢，其余每题 ~75 秒。
    private var budget: Int {
        let per = (problems.first?.topic).map { t -> Int in
            (t == .infoReading || t == .literaryReading) ? 120 : 75
        } ?? 75
        return problems.count * per
    }

    var body: some View {
        VStack(spacing: 0) {
            ProgressView(value: Double(index + 1), total: Double(max(problems.count, 1)))
                .tint(.apexLava)
                .padding(.horizontal, Spacing.xl).padding(.top, Spacing.sm)

            if let r = remaining {
                HStack(spacing: 6) {
                    Image(systemName: timedUp ? "exclamationmark.circle.fill" : "stopwatch")
                    Text(timedUp ? "时间到！练的就是这种紧迫感" : timeText(r))
                        .font(.subheadline.weight(.medium).monospacedDigit())
                    Spacer()
                    Button("停止") { remaining = nil; timedUp = false }
                        .font(.caption)
                }
                .foregroundColor(timedUp ? .apexDanger : .apexLava)
                .padding(.horizontal, Spacing.xl).padding(.vertical, 6)
            }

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
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    if remaining == nil { remaining = budget; timedUp = false } else { remaining = nil; timedUp = false }
                } label: {
                    Image(systemName: remaining == nil ? "stopwatch" : "stopwatch.fill")
                }
            }
        }
        .onReceive(tick) { _ in
            guard let r = remaining, r > 0 else {
                if remaining == 0 { timedUp = true }
                return
            }
            remaining = r - 1
            if remaining == 0 { timedUp = true }
        }
    }

    private func timeText(_ s: Int) -> String {
        String(format: "限时 %d:%02d", s / 60, s % 60)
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
            HStack(spacing: 6) {
                metaChip(problem.resolvedExamType.rawValue, "doc.text.magnifyingglass")
                metaChip(problem.resolvedDifficulty.rawValue, "gauge.with.dots.needle.33percent")
                metaChip("\(problem.resolvedEstimatedMinutes) 分钟", "timer")
            }
            if !problem.resolvedKnowledgeTags.isEmpty {
                Text(problem.resolvedKnowledgeTags.prefix(4).joined(separator: " · "))
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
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

    private func metaChip(_ text: String, _ icon: String) -> some View {
        Label(text, systemImage: icon)
            .font(.caption2.weight(.semibold))
            .foregroundColor(.secondary)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Color.apexBackground)
            .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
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
