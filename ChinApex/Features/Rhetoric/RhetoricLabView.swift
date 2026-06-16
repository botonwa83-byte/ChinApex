import SwiftUI

// MARK: - 修辞魔法实验室（旗舰 · 文心）：同一句话，看不同修辞如何变美

struct RhetoricLabView: View {
    @ObservedObject private var manager = RhetoricManager.shared
    private var cards: [RhetoricCard] { RhetoricData.cards }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("一句朴素的话，施上不同的修辞，便会变成另一番模样。先猜是什么修辞，再看它妙在何处。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(cards) { c in
                    NavigationLink { RhetoricCardView(card: c) } label: { cardRow(c) }
                        .buttonStyle(.plain)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("修辞魔法实验室")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func cardRow(_ c: RhetoricCard) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: manager.isBrewed(c.id) ? "wand.and.stars" : "wand.and.rays")
                .font(.title2).foregroundColor(manager.isBrewed(c.id) ? .apexEmerald : .apexStarBlue)
            VStack(alignment: .leading, spacing: 3) {
                Text("「\(c.plain)」").font(AppFont.cardTitle)
                Text("\(c.spells.count) 种修辞变形").font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 实验台

struct RhetoricCardView: View {
    let card: RhetoricCard
    @ObservedObject private var manager = RhetoricManager.shared
    @State private var revealed: Set<String> = []

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                plainBox
                ForEach(card.spells) { spell in
                    SpellLabRow(spell: spell, revealed: revealed.contains(spell.id)) {
                        revealed.insert(spell.id)
                        if revealed.count == card.spells.count { manager.markBrewed(card.id) }
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("修辞变形")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var plainBox: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("朴素原意").font(.caption.bold()).foregroundColor(.secondary)
            Text("「\(card.plain)」")
                .font(.system(size: 20, weight: .medium, design: .serif))
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Spacing.lg)
        .background(Color.secondary.opacity(0.08))
        .cornerRadius(Radius.inner)
    }
}

// MARK: - 单条变形：先猜修辞，再揭晓效果

private struct SpellLabRow: View {
    let spell: RhetoricSpell
    let revealed: Bool
    let onReveal: () -> Void

    @State private var picked: String? = nil

    /// 候选修辞：正确项 + 2 个稳定干扰项，按字符排序使正确项位置不固定。
    private var options: [String] {
        let distractors = RhetoricData.allDevices.filter { $0 != spell.device }.prefix(2)
        return ([spell.device] + distractors).sorted()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text(spell.sentence)
                .font(.system(size: 17, design: .serif))
                .foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)

            if revealed {
                HStack(spacing: 6) {
                    Image(systemName: "sparkles").foregroundColor(.apexEmerald)
                    Text(spell.device).font(.subheadline.bold()).foregroundColor(.apexEmerald)
                    if let p = picked, p != spell.device {
                        Text("(你猜的是「\(p)」)").font(.caption).foregroundColor(.apexDanger)
                    }
                }
                Text(spell.effect).font(.subheadline).foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                Text("猜猜这是什么修辞？").font(.caption).foregroundColor(.secondary)
                HStack(spacing: Spacing.sm) {
                    ForEach(options, id: \.self) { dev in
                        Button { pick(dev) } label: {
                            Text(dev)
                                .font(.subheadline.weight(.medium))
                                .foregroundColor(.apexStarBlue)
                                .padding(.horizontal, 14).padding(.vertical, 7)
                                .background(Color.apexStarBlue.opacity(0.12))
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func pick(_ dev: String) {
        guard picked == nil else { return }
        picked = dev
        withAnimation { onReveal() }
    }
}
