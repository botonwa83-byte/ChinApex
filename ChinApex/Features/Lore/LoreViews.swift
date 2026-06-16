import SwiftUI

// MARK: - 语文巨人

struct GiantsView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                ForEach(LoreData.giants) { g in giantCard(g) }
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
            VStack(spacing: Spacing.lg) {
                ForEach(LoreData.stories) { s in storyCard(s) }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("诗心文胆档案馆")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func storyCard(_ s: LoreStory) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text(s.title).font(.headline)
            Text(s.body).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Label(s.examHook, systemImage: "link")
                .font(.caption).foregroundColor(.apexStarBlue)
                .padding(Spacing.sm).frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.apexStarBlue.opacity(0.1)).cornerRadius(Radius.chip)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}
