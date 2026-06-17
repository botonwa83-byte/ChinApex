import SwiftUI

// MARK: - 知识图谱（按考点/题型/难度聚合题库）

struct KnowledgeMapView: View {
    private enum Mode: String, CaseIterable {
        case examType = "题型"
        case difficulty = "难度"
        case tag = "知识点"

        var groupMode: KnowledgeMapData.Mode {
            switch self {
            case .examType: return .examType
            case .difficulty: return .difficulty
            case .tag: return .tag
            }
        }
    }

    @State private var mode: Mode = .examType
    @State private var query = ""

    private var groups: [KnowledgeGroup] {
        KnowledgeMapData.groups(mode: mode.groupMode, query: query)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                Picker("", selection: $mode) {
                    ForEach(Mode.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)

                TextField("搜索考点、题型、标签", text: $query)
                    .textFieldStyle(.roundedBorder)

                summary

                ForEach(groups) { group in
                    NavigationLink {
                        ProblemSessionView(problems: group.problems, title: group.title)
                    } label: {
                        groupCard(group)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("知识图谱")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var summary: some View {
        HStack(spacing: Spacing.md) {
            stat("\(ProblemBank.all.count)", "总题量", .apexLava)
            stat("\(KnowledgeMapData.examTypeCount)", "题型", .apexStarBlue)
            stat("\(KnowledgeMapData.tagCount)", "标签", .apexEmerald)
        }
    }

    private func stat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value).font(AppFont.bigStat(22)).foregroundColor(color)
            Text(label).font(.caption2).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Spacing.md)
        .background(color.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
    }

    private func groupCard(_ group: KnowledgeGroup) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack(spacing: Spacing.sm) {
                Image(systemName: group.icon)
                    .font(.title3)
                    .foregroundColor(group.color)
                    .frame(width: 24)
                VStack(alignment: .leading, spacing: 2) {
                    Text(group.title).font(AppFont.cardTitle).foregroundColor(.primary)
                    Text(group.subtitle).font(.caption).foregroundColor(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
            }
            ProgressView(value: group.coverage)
                .tint(group.color)
            HStack(spacing: 6) {
                TagChip(text: "\(group.problems.count) 题", color: group.color)
                TagChip(text: "\(group.subjectiveCount) 主观", color: .apexGold)
                TagChip(text: "\(group.avgMinutes) 分钟/题", color: .apexEmerald)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}

struct KnowledgeGroup: Identifiable {
    let id: String
    let title: String
    let problems: [ChineseProblem]
    let color: Color
    let icon: String

    var subjectiveCount: Int { problems.filter { $0.kind == .subjective }.count }
    var avgMinutes: Int {
        guard !problems.isEmpty else { return 0 }
        let total = problems.reduce(0) { $0 + $1.resolvedEstimatedMinutes }
        return max(1, Int((Double(total) / Double(problems.count)).rounded()))
    }
    var coverage: Double {
        guard !ProblemBank.all.isEmpty else { return 0 }
        return Double(problems.count) / Double(ProblemBank.all.count)
    }
    var subtitle: String {
        let topics = Array(Set(problems.map { $0.topic.name })).sorted().prefix(3).joined(separator: " · ")
        return topics.isEmpty ? "暂无题目" : topics
    }
}

enum KnowledgeMapData {
    enum Mode {
        case examType
        case difficulty
        case tag
    }

    static var examTypeCount: Int {
        Set(ProblemBank.all.map { $0.resolvedExamType.rawValue }).count
    }

    static var tagCount: Int {
        Set(ProblemBank.all.flatMap { $0.resolvedKnowledgeTags }).count
    }

    static func groups(mode: Mode, query: String = "") -> [KnowledgeGroup] {
        let grouped: [String: [ChineseProblem]]
        switch mode {
        case .examType:
            grouped = Dictionary(grouping: ProblemBank.all) { $0.resolvedExamType.rawValue }
        case .difficulty:
            grouped = Dictionary(grouping: ProblemBank.all) { $0.resolvedDifficulty.rawValue }
        case .tag:
            var result: [String: [ChineseProblem]] = [:]
            for p in ProblemBank.all {
                for tag in p.resolvedKnowledgeTags {
                    result[tag, default: []].append(p)
                }
            }
            grouped = result
        }

        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return grouped
            .filter { key, problems in
                guard !trimmed.isEmpty else { return true }
                return key.localizedCaseInsensitiveContains(trimmed)
                    || problems.contains { $0.content.localizedCaseInsensitiveContains(trimmed) || $0.topic.name.localizedCaseInsensitiveContains(trimmed) }
            }
            .map { key, problems in
                KnowledgeGroup(
                    id: "\(mode)-\(key)",
                    title: key,
                    problems: problems.sorted { $0.id < $1.id },
                    color: color(for: key, mode: mode, problems: problems),
                    icon: icon(for: key, mode: mode, problems: problems)
                )
            }
            .sorted {
                if $0.problems.count != $1.problems.count { return $0.problems.count > $1.problems.count }
                return $0.title < $1.title
            }
    }

    private static func color(for key: String, mode: Mode, problems: [ChineseProblem]) -> Color {
        switch mode {
        case .difficulty:
            switch key {
            case ProblemDifficulty.foundation.rawValue: return .apexEmerald
            case ProblemDifficulty.standard.rawValue: return .apexStarBlue
            case ProblemDifficulty.advanced.rawValue: return .apexLava
            default: return .apexGold
            }
        default:
            return problems.first?.topic.color ?? .apexLava
        }
    }

    private static func icon(for key: String, mode: Mode, problems: [ChineseProblem]) -> String {
        switch mode {
        case .difficulty:
            return "gauge.with.dots.needle.33percent"
        case .tag:
            return "tag"
        case .examType:
            return problems.first?.topic.icon ?? "doc.text"
        }
    }
}
