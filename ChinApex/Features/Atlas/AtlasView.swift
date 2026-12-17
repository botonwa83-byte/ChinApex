import SwiftUI

// MARK: - 图鉴：默写星图 + 术语模板剧本库

private struct AtlasEntry: Identifiable {
    let id: String
    let icon: String
    let color: Color
    let title: String
    let desc: String
    let destination: AnyView
}

struct AtlasView: View {
    private var entries: [AtlasEntry] {
        [
            AtlasEntry(id: "imagery", icon: "moon.stars.fill", color: .apexMystery,
                       title: "意象宇宙", desc: "\(ImageryData.all.count) 颗意象之星 · 一个字串起千年情思",
                       destination: AnyView(ImageryUniverseView())),
            AtlasEntry(id: "wordpolish", icon: "wand.and.stars", color: .apexLava,
                       title: "炼字工坊", desc: "\(WordPolishData.all.count) 道一字之师 · 选出最妙的字,看大师推敲",
                       destination: AnyView(WordPolishView())),
            AtlasEntry(id: "feihua", icon: "die.face.5.fill", color: .apexMystery,
                       title: "飞花令", desc: "\(FeihuaData.topics.count) 个令字 · 与古人 AI 棋手轮流对句,背诵变对战",
                       destination: AnyView(FeihuaView())),
            AtlasEntry(id: "couplet", icon: "rectangle.split.2x1.fill", color: .apexLava,
                       title: "对对子", desc: "\(CoupletData.all.count) 副对联 · 给上联,对出最工整的下联",
                       destination: AnyView(CoupletView())),
            AtlasEntry(id: "idiom", icon: "link.circle.fill", color: .apexStarBlue,
                       title: "成语接龙", desc: "\(IdiomData.allIdioms.count) 个成语 · 尾字接首字,接得越长越好",
                       destination: AnyView(IdiomChainListView())),
            AtlasEntry(id: "rhetoric", icon: "wand.and.rays", color: .apexEmerald,
                       title: "修辞魔法实验室", desc: "\(RhetoricData.cards.count) 张魔法卡 · 同一句话,看不同修辞如何变美",
                       destination: AnyView(RhetoricLabView())),
            AtlasEntry(id: "dictation", icon: "sparkles", color: .apexGold,
                       title: "默写星图", desc: "\(DictationData.all.count) 篇情境默写 · 背熟点亮，易错字高亮",
                       destination: AnyView(DictationStarView())),
            AtlasEntry(id: "term", icon: "text.book.closed", color: .apexStarBlue,
                       title: "术语模板剧本库", desc: "\(TermLibraryData.all.count) 套答题模板 · 语文的「公式」",
                       destination: AnyView(TermLibraryView()))
        ]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                AdaptiveCardGrid(data: entries, narrowColumns: 1, wideColumns: 2) { entry in
                    NavigationLink { entry.destination } label: {
                        atlasCard(entry.icon, entry.color, entry.title, entry.desc)
                    }
                    .buttonStyle(.plain)
                }
                .padding(Spacing.xl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("图鉴")
        }
    }

    private func atlasCard(_ icon: String, _ color: Color, _ title: String, _ desc: String) -> some View {
        HStack(alignment: .top, spacing: Spacing.md) {
            Image(systemName: icon).font(.title).foregroundColor(color)
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text(title).font(.headline)
                Text(desc).font(.subheadline).foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface()
    }
}

// MARK: - 术语模板剧本库

enum TermLibraryFilter: String, CaseIterable, Identifiable {
    case all = "全部"
    case scoring = "采分"
    case reading = "阅读"
    case poetry = "诗歌"
    case classical = "文言"
    case composition = "作文"

    var id: String { rawValue }

    func matches(_ tpl: AnswerTemplate) -> Bool {
        switch self {
        case .all:
            return true
        case .scoring:
            return tpl.weapon == .scoringPointHit || tpl.category.contains("概括") || tpl.category.contains("病句")
        case .reading:
            return [.sentenceTriple, .characterExtract, .infoLocate, .multiAngle].contains(tpl.weapon)
        case .poetry:
            return tpl.weapon == .emotionTemplate || tpl.category.contains("诗歌")
        case .classical:
            return tpl.weapon == .classicalDecode || tpl.category.contains("文言")
        case .composition:
            return tpl.weapon == .upgradeRubric || tpl.category.contains("作文")
        }
    }
}

struct TermLibraryView: View {
    @State private var filter: TermLibraryFilter = .all
    @State private var query = ""

    private var filteredTemplates: [AnswerTemplate] {
        TermLibraryData.all.filter { tpl in
            filter.matches(tpl) && matchesQuery(tpl)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                summaryCard

                Picker("", selection: $filter) {
                    ForEach(TermLibraryFilter.allCases) { f in
                        Text(f.rawValue).tag(f)
                    }
                }
                .pickerStyle(.segmented)

                TextField("搜题型、信号词、作答结构、术语", text: $query)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(Spacing.md)
                    .background(Color.apexCardSurface)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))

                SectionHeader(title: "模板 · \(filteredTemplates.count) / \(TermLibraryData.all.count) 套",
                              systemImage: "text.book.closed",
                              accent: .apexStarBlue)

                if filteredTemplates.isEmpty {
                    emptySearchCard
                } else {
                    ForEach(filteredTemplates) { tpl in
                        templateCard(tpl)
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("术语模板库")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var summaryCard: some View {
        HStack(spacing: Spacing.md) {
            stat("\(TermLibraryData.all.count)", "模板", .apexStarBlue)
            stat("\(TermLibraryData.all.reduce(0) { $0 + $1.terms.count })", "术语", .apexMystery)
            stat("\(Set(TermLibraryData.all.map(\.weapon)).count)", "武器", .apexGold)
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

    private var emptySearchCard: some View {
        VStack(spacing: Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .font(.title2)
                .foregroundColor(.secondary)
            Text("没有匹配的模板")
                .font(.headline)
            Text("换一个题型、术语或筛选分类再搜。")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .cardSurface()
    }

    private func templateCard(_ tpl: AnswerTemplate) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack(spacing: 6) {
                Image(systemName: tpl.weapon.icon).foregroundColor(.apexLava)
                Text(tpl.category).font(AppFont.cardTitle)
            }
            Label(tpl.signal, systemImage: "scope").font(.caption).foregroundColor(.apexStarBlue)

            Text("作答结构").font(.caption.bold()).foregroundColor(.secondary)
            HStack(spacing: 4) {
                ForEach(Array(tpl.structure.enumerated()), id: \.offset) { i, step in
                    if i > 0 { Image(systemName: "arrow.right").font(.system(size: 9)).foregroundColor(.secondary) }
                    Text(step).font(AppFont.chip).padding(.horizontal, 6).padding(.vertical, 3)
                        .background(Color.apexLava.opacity(0.1)).cornerRadius(6)
                }
            }
            .fixedSize(horizontal: false, vertical: true)

            Text("常用术语").font(.caption.bold()).foregroundColor(.secondary)
            FlowLayout(spacing: 6) {
                ForEach(tpl.terms) { t in
                    TagChip(text: t.term, color: .apexMystery)
                }
            }

            Label(tpl.example, systemImage: "text.quote")
                .font(.caption).foregroundColor(.primary)
                .padding(Spacing.sm)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.apexGold.opacity(0.1)).cornerRadius(Radius.chip)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func matchesQuery(_ tpl: AnswerTemplate) -> Bool {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return true }
        let haystack = ([tpl.category, tpl.weapon.name, tpl.signal, tpl.example]
            + tpl.structure
            + tpl.terms.flatMap { [$0.term, $0.meaning] })
            .joined(separator: " ")
        return haystack.localizedCaseInsensitiveContains(trimmed)
    }
}
