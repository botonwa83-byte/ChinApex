import SwiftUI

// MARK: - 原文定位训练（良师益友·P1）
// 顿悟：80% 主观题答案就在原文。学生先在原文里划出答案出处，再看「原文如何换说法变答案」。

enum ReadingCategoryFilter: String, CaseIterable, Identifiable {
    case all = "全部"
    case info = "信息类"
    case literary = "文学类"

    var id: String { rawValue }

    func matches(_ category: String) -> Bool {
        self == .all || category == rawValue
    }
}

struct EvidenceTrainingView: View {
    private enum Mode: String, CaseIterable {
        case locate = "原文定位"
        case set = "完整题组"
    }

    @State private var mode: Mode = .set
    @State private var category: ReadingCategoryFilter = .all
    @State private var query = ""
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false

    private var filteredSets: [ReadingQuestionSet] {
        ReadingQuestionSetData.all.filter { set in
            category.matches(set.category) && matchesSetQuery(set)
        }
    }

    private var filteredPassages: [ReadingPassage] {
        EvidenceData.all.filter { passage in
            category.matches(passage.category) && matchesPassageQuery(passage)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                summaryCard

                Picker("", selection: $mode) {
                    ForEach(Mode.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)

                Text(mode == .set
                     ? "按真卷节奏练：一篇材料连续做 3 问，先看完整原文，再逐问对照采分点和出处。"
                     : "先读题，再在原文里点选你认为「藏着答案」的句子；对照后你会发现——答案大多就在原文，只是换了说法。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Picker("", selection: $category) {
                    ForEach(ReadingCategoryFilter.allCases) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)

                TextField(mode == .set ? "搜材料标题、题干、答案要点" : "搜标题、题目、原文、采分点",
                          text: $query)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(Spacing.md)
                    .background(Color.apexCardSurface)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))

                if mode == .set {
                    SectionHeader(title: "完整题组 · \(filteredSets.count) / \(ReadingQuestionSetData.all.count) 篇",
                                  systemImage: "list.bullet.rectangle", accent: .apexLava)
                    if filteredSets.isEmpty {
                        emptySearchCard("没有匹配的阅读题组", "换一个标题、题干或分类再搜。")
                    } else {
                        ForEach(filteredSets) { set in
                            let locked = purchase.isReadingSetPremiumLocked(index: setGlobalIndex(set))
                            if locked {
                                Button { showPaywall = true } label: { setCard(set, locked: true) }
                                    .buttonStyle(.plain)
                            } else {
                                NavigationLink { ReadingQuestionSetView(set: set) } label: { setCard(set, locked: false) }
                                    .buttonStyle(.plain)
                            }
                        }
                    }
                } else {
                    SectionHeader(title: "原文定位 · \(filteredPassages.count) / \(EvidenceData.all.count) 篇",
                                  systemImage: "doc.text.magnifyingglass", accent: .apexStarBlue)
                    if filteredPassages.isEmpty {
                        emptySearchCard("没有匹配的定位材料", "换一个标题、原文词或分类再搜。")
                    } else {
                        ForEach(filteredPassages) { p in
                            NavigationLink { EvidenceLocateView(passage: p) } label: { card(p) }
                                .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("原文定位")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showPaywall) { PaywallView() }
    }

    private var summaryCard: some View {
        HStack(spacing: Spacing.md) {
            stat("\(ReadingQuestionSetData.all.count)", "题组", .apexLava)
            stat("\(ReadingQuestionSetData.infoSets.count)", "信息类", .apexStarBlue)
            stat("\(ReadingQuestionSetData.literarySets.count)", "文学类", .apexGold)
        }
        .cardSurface()
    }

    private func stat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value).font(AppFont.bigStat(22)).foregroundColor(color)
            Text(label).font(AppFont.chip).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func emptySearchCard(_ title: String, _ description: String) -> some View {
        VStack(spacing: Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .font(.title2)
                .foregroundColor(.secondary)
            Text(title).font(.headline)
            Text(description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .cardSurface()
    }

    private func setCard(_ set: ReadingQuestionSet, locked: Bool) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack {
                TagChip(text: set.category, color: set.category == "信息类" ? .apexStarBlue : .apexLava)
                Text(set.title).font(AppFont.cardTitle)
                if locked { TagChip(text: "完整版", color: .apexGold) }
                Spacer()
                Image(systemName: locked ? "crown.fill" : "chevron.right")
                    .font(.caption).foregroundColor(locked ? .apexGold : .secondary)
            }
            Text("\(set.questions.count) 问 · \(set.totalScore.cleanText) 分 · \(set.sentences.count) 句材料")
                .font(.caption).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
        .opacity(locked ? 0.92 : 1)
    }

    private func card(_ p: ReadingPassage) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack {
                TagChip(text: p.category, color: p.category == "信息类" ? .apexStarBlue : .apexLava)
                Text(p.title).font(AppFont.cardTitle)
                Spacer()
                Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
            }
            Text(p.question).font(.caption).foregroundColor(.secondary).lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func matchesSetQuery(_ set: ReadingQuestionSet) -> Bool {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return true }
        let haystack = ([set.title, set.category]
            + set.sentences
            + set.questions.flatMap { question in
                [question.prompt, question.referenceAnswer] + question.evidence.flatMap { [$0.gist, $0.howToSay] }
            })
            .joined(separator: " ")
        return haystack.localizedCaseInsensitiveContains(trimmed)
    }

    private func matchesPassageQuery(_ passage: ReadingPassage) -> Bool {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return true }
        let haystack = ([passage.title, passage.category, passage.question, passage.referenceAnswer]
            + passage.sentences
            + passage.evidence.flatMap { [$0.gist, $0.howToSay] })
            .joined(separator: " ")
        return haystack.localizedCaseInsensitiveContains(trimmed)
    }

    private func setGlobalIndex(_ set: ReadingQuestionSet) -> Int {
        ReadingQuestionSetData.all.firstIndex { $0.id == set.id } ?? 0
    }
}

struct ReadingQuestionSetView: View {
    let set: ReadingQuestionSet
    @State private var selected: Set<Int> = []
    @State private var revealed = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                header
                passageBlock
                questionsBlock
                if revealed { sourceSummary }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(set.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(revealed ? "隐藏答案" : "对答案") {
                    withAnimation { revealed.toggle() }
                }
            }
        }
    }

    private var header: some View {
        HStack(spacing: Spacing.sm) {
            TagChip(text: set.category, color: set.category == "信息类" ? .apexStarBlue : .apexLava)
            TagChip(text: "\(set.questions.count) 问", color: .apexGold)
            TagChip(text: "\(set.totalScore.cleanText) 分", color: .apexEmerald)
            Spacer()
        }
    }

    private var passageBlock: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            SectionHeader(title: revealed ? "原文 · 绿色为题组出处" : "原文 · 点选疑似答案句",
                          systemImage: "doc.text.magnifyingglass", accent: .apexStarBlue)
            ForEach(Array(set.sentences.enumerated()), id: \.offset) { i, s in
                sentenceRow(i, s)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private var questionsBlock: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "题组", systemImage: "list.bullet.rectangle", accent: .apexLava)
            ForEach(Array(set.questions.enumerated()), id: \.element.id) { index, q in
                questionCard(q, number: index + 1)
            }
        }
    }

    private var sourceSummary: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            SectionHeader(title: "定位统计", systemImage: "scope", accent: .apexEmerald)
            Text("你选中了 \(selected.count) 句；本题组涉及 \(set.sourceSet.count) 个答案出处句。")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func sentenceRow(_ i: Int, _ s: String) -> some View {
        let isSource = set.sourceSet.contains(i)
        let isSelected = selected.contains(i)
        let bg: Color = revealed
            ? (isSource ? Color.apexEmerald.opacity(0.22) : Color.clear)
            : (isSelected ? Color.apexGold.opacity(0.28) : Color.clear)
        return Text(s)
            .font(.subheadline)
            .foregroundColor(.primary)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 6)
            .padding(.horizontal, 8)
            .background(bg)
            .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
            .contentShape(Rectangle())
            .onTapGesture {
                guard !revealed else { return }
                if isSelected { selected.remove(i) } else { selected.insert(i) }
            }
    }

    private func questionCard(_ q: ReadingSetQuestion, number: Int) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack(alignment: .top) {
                Text("\(number).").font(.subheadline.bold()).foregroundColor(.apexLava)
                Text(q.prompt).font(.subheadline.weight(.medium))
                    .fixedSize(horizontal: false, vertical: true)
                Spacer()
                Text("\(q.points.cleanText) 分").font(.caption2).foregroundColor(.secondary)
            }
            if revealed {
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("参考答案").font(.caption.bold()).foregroundColor(.apexGold)
                    Text(q.referenceAnswer).font(.caption).foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                ForEach(q.evidence) { e in
                    evidenceLine(e)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.lg)
    }

    private func evidenceLine(_ e: EvidencePoint) -> some View {
        let located = !Set(e.sourceIndices).isDisjoint(with: selected)
        return VStack(alignment: .leading, spacing: 3) {
            HStack(spacing: 6) {
                Image(systemName: located ? "checkmark.circle.fill" : "circle")
                    .font(.caption2)
                    .foregroundColor(located ? .apexEmerald : .secondary)
                Text(e.gist).font(.caption.weight(.semibold))
                Spacer()
                Text("\(e.points.cleanText) 分").font(.caption2).foregroundColor(.secondary)
            }
            Text("出处：第 \(e.sourceIndices.map { String($0 + 1) }.joined(separator: "、")) 句")
                .font(.caption2).foregroundColor(.apexStarBlue)
            Text(e.howToSay).font(.caption2).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, 4)
    }
}

struct EvidenceLocateView: View {
    let passage: ReadingPassage
    @State private var selected: Set<Int> = []
    @State private var revealed = false

    private var sourceSet: Set<Int> { passage.sourceSet }
    /// 命中的采分点数：用户选中句覆盖了该点任一出处即算定位到。
    private var hitCount: Int {
        passage.evidence.filter { !Set($0.sourceIndices).isDisjoint(with: selected) }.count
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                // 题目
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    SectionHeader(title: "题目", systemImage: "questionmark.circle", accent: .apexLava)
                    Text(passage.question).font(.body).fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading).cardSurface()

                // 原文（可点选）
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: revealed ? "原文 · 绿色为答案出处" : "原文 · 点选藏着答案的句子",
                                  systemImage: "doc.text.magnifyingglass", accent: .apexStarBlue)
                    ForEach(Array(passage.sentences.enumerated()), id: \.offset) { i, s in
                        sentenceRow(i, s)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading).cardSurface()

                if !revealed {
                    Button {
                        withAnimation { revealed = true }
                    } label: {
                        Text("对照答案出处")
                            .font(.headline).foregroundColor(.white)
                            .frame(maxWidth: .infinity).padding(Spacing.md)
                            .background(Color.apexLava).clipShape(RoundedRectangle(cornerRadius: Radius.card))
                    }.buttonStyle(.plain)
                    Text("已选 \(selected.count) 句").font(.caption).foregroundColor(.secondary)
                } else {
                    revealBlock
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(passage.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func sentenceRow(_ i: Int, _ s: String) -> some View {
        let isSource = sourceSet.contains(i)
        let isSelected = selected.contains(i)
        // 揭晓后：出处句绿底；揭晓前：选中句黄底
        let bg: Color = revealed
            ? (isSource ? Color.apexEmerald.opacity(0.22) : Color.clear)
            : (isSelected ? Color.apexGold.opacity(0.28) : Color.clear)
        return Text(s)
            .font(.subheadline).foregroundColor(.primary)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 6).padding(.horizontal, 8)
            .background(bg).clipShape(RoundedRectangle(cornerRadius: Radius.chip))
            .overlay(alignment: .topTrailing) {
                if revealed && isSource && selected.contains(i) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.caption).foregroundColor(.apexEmerald).padding(4)
                }
            }
            .contentShape(Rectangle())
            .onTapGesture {
                guard !revealed else { return }
                if isSelected { selected.remove(i) } else { selected.insert(i) }
            }
    }

    private var revealBlock: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            // 命中统计
            HStack {
                Image(systemName: "scope").foregroundColor(.apexLava)
                Text("你定位到 \(hitCount) / \(passage.evidence.count) 处采分点出处")
                    .font(.subheadline.bold())
                Spacer()
            }
            .padding(Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.apexLava.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))

            SectionHeader(title: "采分点 · 答案如何「换说法」", systemImage: "wand.and.stars", accent: .apexEmerald)
            ForEach(passage.evidence) { e in evidenceCard(e) }

            VStack(alignment: .leading, spacing: Spacing.xs) {
                SectionHeader(title: "参考答案", systemImage: "checkmark.seal", accent: .apexGold)
                Text(passage.referenceAnswer).font(.subheadline).foregroundColor(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading).cardSurface()

            Text("记住：先回原文定位，再把原文的话「换个说法」组织成采分点——这是主观题提分最快的一步。")
                .font(.caption).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func evidenceCard(_ e: EvidencePoint) -> some View {
        let located = !Set(e.sourceIndices).isDisjoint(with: selected)
        return VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 6) {
                Image(systemName: located ? "checkmark.circle.fill" : "circle")
                    .font(.caption).foregroundColor(located ? .apexEmerald : .secondary)
                Text(e.gist).font(.subheadline.weight(.medium))
                Spacer()
                Text("\(e.points.cleanText) 分").font(.caption2).foregroundColor(.secondary)
            }
            Text("出处：第 \(e.sourceIndices.map { String($0 + 1) }.joined(separator: "、")) 句")
                .font(.caption2).foregroundColor(.apexStarBlue)
            Text(e.howToSay).font(.caption).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.lg)
    }
}

private extension Double {
    var cleanText: String {
        self == rounded() ? String(Int(self)) : String(format: "%.1f", self)
    }
}
