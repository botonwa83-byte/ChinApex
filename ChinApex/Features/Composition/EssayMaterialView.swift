import SwiftUI

// MARK: - 精选素材 + 范文骨架（良师益友 P7）

enum EssayMaterialFilter {
    static let allTag = "全部"

    static var figureTags: [String] {
        let facets = EssayMaterialData.figures.flatMap { $0.facets.map(\.facet) }
        let applications = EssayMaterialData.figures.flatMap { figure in
            figure.facets.flatMap { facet in
                facet.apply
                    .replacingOccurrences(of: "可论证：", with: "")
                    .components(separatedBy: CharacterSet(charactersIn: "/／，、"))
                    .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            }
        }
        let tags = Set((facets + applications).filter { !$0.isEmpty })
        return [allTag] + tags.sorted()
    }

    static var skeletonTopics: [String] {
        [allTag] + EssayMaterialData.skeletons.map(\.topic).sorted()
    }
}

struct EssayMaterialView: View {
    private enum Tab: String, CaseIterable { case material = "精选素材", skeleton = "范文骨架" }
    @State private var tab: Tab = .material
    @State private var query = ""
    @State private var selectedFigureTag = EssayMaterialFilter.allTag
    @State private var selectedSkeletonTopic = EssayMaterialFilter.allTag

    private var filteredFigures: [EssayFigure] {
        EssayMaterialData.figures.filter { figure in
            matchesFigureTag(figure) && matchesFigureQuery(figure)
        }
    }

    private var filteredSkeletons: [EssaySkeleton] {
        EssayMaterialData.skeletons.filter { skeleton in
            matchesSkeletonTopic(skeleton) && matchesSkeletonQuery(skeleton)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                summaryCard

                Picker("", selection: $tab) {
                    ForEach(Tab.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)

                TextField(tab == .material ? "搜人物、侧面、事例、适用话题" : "搜话题、论点、开头、分论点",
                          text: $query)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(Spacing.md)
                    .background(Color.apexCardSurface)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))

                if tab == .material {
                    filterScroller(tags: EssayMaterialFilter.figureTags, selection: $selectedFigureTag)
                    SectionHeader(title: "精选素材 · \(filteredFigures.count) / \(EssayMaterialData.figures.count) 人",
                                  systemImage: "person.text.rectangle",
                                  accent: .apexEmerald)
                    if filteredFigures.isEmpty {
                        emptyCard("没有匹配的人物素材", "换一个人物、侧面或适用话题再搜。")
                    } else {
                        ForEach(filteredFigures) { figureCard($0) }
                    }
                } else {
                    filterScroller(tags: EssayMaterialFilter.skeletonTopics, selection: $selectedSkeletonTopic)
                    SectionHeader(title: "范文骨架 · \(filteredSkeletons.count) / \(EssayMaterialData.skeletons.count) 套",
                                  systemImage: "list.bullet.rectangle",
                                  accent: .apexLava)
                    if filteredSkeletons.isEmpty {
                        emptyCard("没有匹配的范文骨架", "换一个话题词、论点或分论点再搜。")
                    } else {
                        ForEach(filteredSkeletons) { skeletonCard($0) }
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("素材 · 骨架")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var summaryCard: some View {
        HStack(spacing: Spacing.md) {
            stat("\(EssayMaterialData.figures.count)", "人物", .apexEmerald)
            stat("\(EssayMaterialData.figures.flatMap(\.facets).count)", "侧面", .apexGold)
            stat("\(EssayMaterialData.skeletons.count)", "骨架", .apexLava)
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

    private func filterScroller(tags: [String], selection: Binding<String>) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.sm) {
                ForEach(tags, id: \.self) { tag in
                    let on = selection.wrappedValue == tag
                    Button { selection.wrappedValue = tag } label: {
                        Text(tag)
                            .font(.subheadline.weight(on ? .bold : .regular))
                            .foregroundColor(on ? .white : .primary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(on ? Color.apexLava : Color.apexCardSurface)
                            .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func emptyCard(_ title: String, _ description: String) -> some View {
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

    // MARK: 素材卡

    private func figureCard(_ f: EssayFigure) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack(spacing: 8) {
                Text(f.name).font(.title3.weight(.black))
                Text(f.title).font(.caption).foregroundColor(.secondary)
            }
            ForEach(f.facets) { facet in
                VStack(alignment: .leading, spacing: 3) {
                    Label(facet.facet, systemImage: "tag.fill")
                        .font(.caption.bold()).foregroundColor(.apexLava)
                    Text(facet.story).font(.subheadline).foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(facet.apply).font(.caption).foregroundColor(.apexEmerald)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(Spacing.sm)
                .background(Color.apexLava.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    // MARK: 骨架卡

    private func skeletonCard(_ s: EssaySkeleton) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                TagChip(text: s.topic, color: .stageSenior)
                Spacer()
            }
            line("中心论点", s.thesis, .apexGold)
            line("开头 · 一句亮观点", s.opening, .apexStarBlue)
            VStack(alignment: .leading, spacing: 4) {
                Label("主体 · 每段首句（短判断句）", systemImage: "list.number")
                    .font(.caption.bold()).foregroundColor(.apexLava)
                ForEach(Array(s.points.enumerated()), id: \.offset) { i, p in
                    Text("\(i + 1). \(p)").font(.subheadline).foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            line("结尾 · 呼应升华", s.closing, .apexEmerald)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func line(_ label: String, _ text: String, _ color: Color) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label).font(.caption.bold()).foregroundColor(color)
            Text(text).font(.subheadline).foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func matchesFigureTag(_ figure: EssayFigure) -> Bool {
        guard selectedFigureTag != EssayMaterialFilter.allTag else { return true }
        return figure.facets.contains { facet in
            facet.facet == selectedFigureTag || facet.apply.contains(selectedFigureTag)
        }
    }

    private func matchesFigureQuery(_ figure: EssayFigure) -> Bool {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return true }
        let haystack = ([figure.name, figure.title]
            + figure.facets.flatMap { [$0.facet, $0.story, $0.apply] })
            .joined(separator: " ")
        return haystack.localizedCaseInsensitiveContains(trimmed)
    }

    private func matchesSkeletonTopic(_ skeleton: EssaySkeleton) -> Bool {
        selectedSkeletonTopic == EssayMaterialFilter.allTag || skeleton.topic == selectedSkeletonTopic
    }

    private func matchesSkeletonQuery(_ skeleton: EssaySkeleton) -> Bool {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return true }
        let haystack = ([skeleton.topic, skeleton.thesis, skeleton.opening, skeleton.closing] + skeleton.points)
            .joined(separator: " ")
        return haystack.localizedCaseInsensitiveContains(trimmed)
    }
}
