import SwiftUI

// MARK: - 默写星图（情境默写，背熟点亮）

enum DictationStarGroup: String, CaseIterable, Identifiable {
    case all = "全部"
    case senior = "高中"
    case juniorClassical = "初中文言"
    case juniorPoetry = "初中诗词"

    var id: String { rawValue }

    var title: String { rawValue }

    var subtitle: String {
        switch self {
        case .all: return "高考/中考名篇总览"
        case .senior: return "高考高频篇目"
        case .juniorClassical: return "文言文基础篇"
        case .juniorPoetry: return "诗词曲送分篇"
        }
    }

    var icon: String {
        switch self {
        case .all: return "sparkles"
        case .senior: return "graduationcap.fill"
        case .juniorClassical: return "character.book.closed.fill"
        case .juniorPoetry: return "music.note.list"
        }
    }

    var entries: [DictationEntry] {
        switch self {
        case .all: return DictationData.all
        case .senior: return DictationData.senior
        case .juniorClassical: return DictationData.juniorClassical
        case .juniorPoetry: return DictationData.juniorPoetry
        }
    }
}

struct DictationStarView: View {
    @ObservedObject private var progress = ProgressManager.shared
    @State private var group: DictationStarGroup = .all
    @State private var query = ""

    private let columns = [GridItem(.adaptive(minimum: 156), spacing: Spacing.md)]

    private var litCount: Int {
        DictationData.all.filter { progress.stats(for: $0.id).everCorrect }.count
    }

    private var filteredEntries: [DictationEntry] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return group.entries }
        return group.entries.filter { entry in
            entry.source.localizedCaseInsensitiveContains(trimmed)
            || entry.situation.localizedCaseInsensitiveContains(trimmed)
            || entry.lines.joined().localizedCaseInsensitiveContains(trimmed)
            || entry.tricky.joined().localizedCaseInsensitiveContains(trimmed)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                overviewCard

                Picker("", selection: $group) {
                    ForEach(DictationStarGroup.allCases) { g in
                        Text(g.title).tag(g)
                    }
                }
                .pickerStyle(.segmented)

                TextField("搜篇目、情境、名句、易错字", text: $query)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(Spacing.md)
                    .background(Color.apexCardSurface)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))

                SectionHeader(title: "\(group.title) · \(filteredEntries.count) 题",
                              systemImage: group.icon,
                              accent: .apexGold)

                LazyVGrid(columns: columns, spacing: Spacing.md) {
                    ForEach(filteredEntries) { entry in
                        NavigationLink { DictationSessionView(entry: entry) } label: {
                            starCard(entry)
                        }.buttonStyle(.plain)
                    }
                }

                if filteredEntries.isEmpty {
                    emptySearchCard
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("默写星图")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var emptySearchCard: some View {
        VStack(spacing: Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .font(.title2)
                .foregroundColor(.secondary)
            Text("没有匹配的默写条目")
                .font(.headline)
            Text("换一个篇目、名句或易错字再搜。")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .cardSurface()
    }

    private var overviewCard: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(alignment: .top, spacing: Spacing.md) {
                Image(systemName: "sparkles")
                    .font(.title2)
                    .foregroundColor(.apexGold)
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("已点亮 \(litCount) / \(DictationData.all.count)")
                        .font(AppFont.cardTitle)
                        .foregroundColor(.primary)
                    Text("按篇目分组查缺补漏；先看情境，再逐字盯易错字。")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
            }

            HStack(spacing: Spacing.sm) {
                ForEach(DictationStarGroup.allCases.filter { $0 != .all }) { g in
                    progressPill(g)
                }
            }
        }
        .cardSurface()
    }

    private func progressPill(_ g: DictationStarGroup) -> some View {
        let total = g.entries.count
        let lit = g.entries.filter { progress.stats(for: $0.id).everCorrect }.count
        return VStack(alignment: .leading, spacing: 4) {
            Label(g.title, systemImage: g.icon)
                .font(AppFont.chip)
                .foregroundColor(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Text("\(lit)/\(total)")
                .font(.subheadline.bold())
                .foregroundColor(.apexGold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Spacing.sm)
        .background(Color.apexGold.opacity(0.10))
        .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
    }

    private func starCard(_ entry: DictationEntry) -> some View {
        let lit = progress.stats(for: entry.id).everCorrect
        return VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack(alignment: .top, spacing: Spacing.sm) {
                Image(systemName: lit ? "star.fill" : "star")
                    .font(.title2).foregroundColor(lit ? .apexGold : .secondary)
                Spacer()
                if !entry.tricky.isEmpty {
                    Text("\(entry.tricky.count) 易错")
                        .font(AppFont.chip)
                        .foregroundColor(.apexDanger)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Color.apexDanger.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
                }
            }
            Text(entry.source)
                .font(AppFont.cardTitle)
                .foregroundColor(.primary)
                .lineLimit(2)
                .minimumScaleFactor(0.85)
            Text(entry.situation).font(.caption2).foregroundColor(.secondary).lineLimit(2)
            Text(entry.lines.joined(separator: " / "))
                .font(.caption2)
                .foregroundColor(.apexGold)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, minHeight: 142, alignment: .topLeading)
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 情境默写自评

struct DictationSessionView: View {
    let entry: DictationEntry
    @ObservedObject private var progress = ProgressManager.shared
    @State private var revealed = false
    @State private var graded = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    TagChip(text: entry.source, color: .apexGold)
                    Text(entry.situation).font(.body).fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface()

                if !revealed {
                    Button { withAnimation { revealed = true } } label: {
                        Label("显示答案并自评", systemImage: "eye")
                            .font(.subheadline.bold()).foregroundColor(.white)
                            .frame(maxWidth: .infinity).padding(Spacing.md)
                            .background(Color.apexLava).cornerRadius(Radius.inner)
                    }.buttonStyle(.plain)
                } else {
                    answerCard
                    if !graded { gradeButtons } else { gradedBanner }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("情境默写")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var answerCard: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("参考名句").font(.caption.bold()).foregroundColor(.secondary)
            Text(entry.lines.joined(separator: "，"))
                .font(.system(size: 18, weight: .medium, design: .serif))
                .fixedSize(horizontal: false, vertical: true)
            if !entry.tricky.isEmpty {
                HStack(spacing: 6) {
                    Text("易错字").font(.caption.bold()).foregroundColor(.apexDanger)
                    ForEach(entry.tricky, id: \.self) { c in
                        Text(c).font(.subheadline.bold()).foregroundColor(.apexDanger)
                            .padding(.horizontal, 8).padding(.vertical, 2)
                            .background(Color.apexDanger.opacity(0.12)).cornerRadius(6)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private var gradeButtons: some View {
        HStack(spacing: Spacing.md) {
            Button { grade(true) } label: {
                Label("写对了", systemImage: "checkmark")
                    .frame(maxWidth: .infinity).padding(Spacing.md)
                    .background(Color.apexEmerald.opacity(0.15)).foregroundColor(.apexEmerald)
                    .cornerRadius(Radius.inner)
            }.buttonStyle(.plain)
            Button { grade(false) } label: {
                Label("写错了", systemImage: "xmark")
                    .frame(maxWidth: .infinity).padding(Spacing.md)
                    .background(Color.apexDanger.opacity(0.15)).foregroundColor(.apexDanger)
                    .cornerRadius(Radius.inner)
            }.buttonStyle(.plain)
        }
    }

    private var gradedBanner: some View {
        Label("已记入复习排期", systemImage: "checkmark.seal.fill")
            .font(.subheadline).foregroundColor(.apexEmerald)
    }

    private func grade(_ correct: Bool) {
        graded = true
        progress.recordSelfGrade(problemId: entry.id, scoreRate: correct ? 1.0 : 0.0)
    }
}
