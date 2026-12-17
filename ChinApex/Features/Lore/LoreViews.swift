import SwiftUI

// MARK: - 语文巨人

struct GiantsView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                AdaptiveCardGrid(data: LoreData.giants, narrowColumns: 1, wideColumns: 2) { g in
                    giantCard(g)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("语文巨人")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func giantCard(_ g: Giant) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack(spacing: Spacing.md) {
                Image(systemName: g.icon).font(.title).foregroundColor(.apexLava)
                VStack(alignment: .leading, spacing: 2) {
                    Text(g.name).font(.headline)
                    Text("\(g.era) · \(g.title)").font(.caption).foregroundColor(.secondary)
                }
            }
            Text(g.intro).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            FlowLayout(spacing: 6) {
                ForEach(g.masterpieces, id: \.self) { m in TagChip(text: m, color: .apexMystery) }
            }
            Label(g.examHook, systemImage: "scope")
                .font(.caption).foregroundColor(.primary)
                .padding(Spacing.sm).frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.apexGold.opacity(0.12)).cornerRadius(Radius.chip)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}

// MARK: - 诗心文胆档案馆

struct StoryVaultView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: "故事不是用来背，是用来迁移", systemImage: "books.vertical", accent: .apexGold)
                    Text("每条档案都给出可迁移主题、考场用法和对应考点：作文可当素材，阅读可抓情感，默写可串背景。")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .cardSurface()

                AdaptiveCardGrid(data: LoreData.stories, narrowColumns: 1, wideColumns: 2) { s in
                    storyCard(s)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("诗心文胆档案馆")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func storyCard(_ s: LoreStory) -> some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text(s.title)
                .font(.headline)
            Text(s.body).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            if !s.themes.isEmpty {
                FlowLayout(spacing: 6) {
                    ForEach(s.themes, id: \.self) { theme in
                        TagChip(text: theme, color: .apexGold)
                    }
                }
            }

            if !s.examUse.isEmpty {
                Label(s.examUse, systemImage: "square.and.pencil")
                    .font(.caption)
                    .foregroundColor(.primary)
                    .padding(Spacing.sm)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.apexGold.opacity(0.12))
                    .cornerRadius(Radius.chip)
            }

            Label(s.examHook, systemImage: "link")
                .font(.caption).foregroundColor(.apexStarBlue)
                .padding(Spacing.sm).frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.apexStarBlue.opacity(0.1)).cornerRadius(Radius.chip)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}
