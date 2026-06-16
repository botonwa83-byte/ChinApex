import SwiftUI

// MARK: - 图鉴：默写星图 + 术语模板剧本库

struct AtlasView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Spacing.lg) {
                    NavigationLink { ImageryUniverseView() } label: {
                        atlasCard("moon.stars.fill", .apexMystery, "意象宇宙",
                                  "\(ImageryData.all.count) 颗意象之星 · 一个字串起千年情思")
                    }.buttonStyle(.plain)

                    NavigationLink { WordPolishView() } label: {
                        atlasCard("wand.and.stars", .apexLava, "炼字工坊",
                                  "\(WordPolishData.all.count) 道一字之师 · 选出最妙的字,看大师推敲")
                    }.buttonStyle(.plain)

                    NavigationLink { DictationStarView() } label: {
                        atlasCard("sparkles", .apexGold, "默写星图",
                                  "\(DictationData.all.count) 篇情境默写 · 背熟点亮，易错字高亮")
                    }.buttonStyle(.plain)

                    NavigationLink { TermLibraryView() } label: {
                        atlasCard("text.book.closed", .apexStarBlue, "术语模板剧本库",
                                  "\(TermLibraryData.all.count) 套答题模板 · 语文的「公式」")
                    }.buttonStyle(.plain)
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

struct TermLibraryView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                ForEach(TermLibraryData.all) { tpl in
                    templateCard(tpl)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("术语模板库")
        .navigationBarTitleDisplayMode(.inline)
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
}
