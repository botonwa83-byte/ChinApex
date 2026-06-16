import SwiftUI

// MARK: - 对对子（旗舰 · 文心）：给上联，从四句中对出最工整的下联

struct CoupletView: View {
    @ObservedObject private var manager = CoupletManager.shared
    @State private var index = 0
    private var cards: [Couplet] { CoupletData.all }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("已对成 \(manager.solvedCount) / \(cards.count)")
                    .font(.caption).foregroundColor(.secondary)
                Spacer()
                Text("\(index + 1) / \(cards.count)").font(.caption).foregroundColor(.secondary)
            }
            .padding(.horizontal, Spacing.xl).padding(.top, Spacing.sm)

            ScrollView {
                if cards.indices.contains(index) {
                    CoupletCard(card: cards[index])
                        .id(cards[index].id)
                        .padding(Spacing.xl)
                        .readableWidth()
                }
            }

            HStack {
                Button("上一联") { if index > 0 { index -= 1 } }.disabled(index == 0)
                Spacer()
                Button("下一联") { if index < cards.count - 1 { index += 1 } }
                    .disabled(index >= cards.count - 1)
            }
            .padding(Spacing.lg)
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("对对子")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct CoupletCard: View {
    let card: Couplet
    @ObservedObject private var manager = CoupletManager.shared
    @State private var options: [String] = []
    @State private var picked: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.lg) {
            // 上联
            VStack(alignment: .leading, spacing: 4) {
                Text("上联").font(.caption.bold()).foregroundColor(.apexLava)
                Text(card.upper)
                    .font(.system(size: 24, weight: .medium, design: .serif))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Spacing.lg)
            .background(Color.apexLava.opacity(0.08)).cornerRadius(Radius.inner)

            Text(picked == nil ? "请对出最工整的下联" : "下联")
                .font(.caption.bold()).foregroundColor(.secondary)

            ForEach(options, id: \.self) { opt in
                optionRow(opt)
            }

            if picked != nil { reveal }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
        .onAppear {
            if options.isEmpty { options = ([card.lower] + card.distractors).shuffled() }
        }
    }

    private func optionRow(_ opt: String) -> some View {
        let isCorrect = opt == card.lower
        let chosen = picked == opt
        var bg = Color.apexCardSurface
        var border = Color.secondary.opacity(0.3)
        var fg = Color.primary
        if picked != nil {
            if isCorrect { bg = .apexEmerald.opacity(0.15); border = .apexEmerald; fg = .apexEmerald }
            else if chosen { bg = .apexDanger.opacity(0.15); border = .apexDanger; fg = .apexDanger }
            else { fg = .secondary }
        }
        return Button { pick(opt) } label: {
            HStack {
                Text(opt).font(.system(size: 17, design: .serif)).foregroundColor(fg)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer()
                if picked != nil && isCorrect { Image(systemName: "checkmark.circle.fill").foregroundColor(.apexEmerald) }
                else if chosen { Image(systemName: "xmark.circle.fill").foregroundColor(.apexDanger) }
            }
            .padding(Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(bg)
            .overlay(RoundedRectangle(cornerRadius: Radius.inner).stroke(border, lineWidth: 1.5))
            .cornerRadius(Radius.inner)
        }
        .buttonStyle(.plain)
        .disabled(picked != nil)
    }

    private var reveal: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Label(picked == card.lower ? "对成！正是这一句" : "最工整的是「\(card.lower)」",
                  systemImage: picked == card.lower ? "checkmark.seal.fill" : "lightbulb.fill")
                .font(.subheadline.bold())
                .foregroundColor(picked == card.lower ? .apexEmerald : .apexGold)

            Text(card.note).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Text(card.source).font(.caption).foregroundColor(.secondary)
        }
        .padding(.top, Spacing.xs)
    }

    private func pick(_ opt: String) {
        guard picked == nil else { return }
        picked = opt
        if opt == card.lower { manager.markSolved(card.id) }
    }
}
