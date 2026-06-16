import SwiftUI

// MARK: - 炼字工坊（一字之师）：选出最妙的字，再看大师推敲

struct WordPolishView: View {
    @ObservedObject private var manager = WordPolishManager.shared
    @State private var index = 0

    private var cards: [WordPolish] { WordPolishData.all }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("已炼成 \(manager.solvedCount) / \(cards.count)")
                    .font(.caption).foregroundColor(.secondary)
                Spacer()
                Text("\(index + 1) / \(cards.count)").font(.caption).foregroundColor(.secondary)
            }
            .padding(.horizontal, Spacing.xl).padding(.top, Spacing.sm)

            ScrollView {
                if cards.indices.contains(index) {
                    WordPolishCard(card: cards[index])
                        .id(cards[index].id)
                        .padding(Spacing.xl)
                        .readableWidth()
                }
            }

            HStack {
                Button("上一题") { if index > 0 { index -= 1 } }.disabled(index == 0)
                Spacer()
                Button("下一题") { if index < cards.count - 1 { index += 1 } }
                    .disabled(index >= cards.count - 1)
            }
            .padding(Spacing.lg)
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("炼字工坊")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct WordPolishCard: View {
    let card: WordPolish
    @ObservedObject private var manager = WordPolishManager.shared
    @State private var picked: Int? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.lg) {
            // 诗句（含空格 / 揭晓后填入最妙字）
            sentence

            // 候选字
            HStack(spacing: Spacing.md) {
                ForEach(Array(card.options.enumerated()), id: \.offset) { i, ch in
                    optionChip(i, ch)
                }
            }

            if picked != nil { reveal }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private var sentence: some View {
        let shown = picked == nil ? card.filled("　▢　") : card.filled(card.best)
        return VStack(alignment: .leading, spacing: 4) {
            Text(shown)
                .font(.system(size: 26, weight: .medium, design: .serif))
                .fixedSize(horizontal: false, vertical: true)
            Text(card.source).font(.caption).foregroundColor(.secondary)
        }
    }

    private func optionChip(_ i: Int, _ ch: String) -> some View {
        let isBest = i == card.bestIndex
        let chosen = picked == i
        var bg = Color.apexCardSurface
        var border = Color.secondary.opacity(0.3)
        var fg = Color.primary
        if picked != nil {
            if isBest { bg = Color.apexEmerald.opacity(0.18); border = .apexEmerald; fg = .apexEmerald }
            else if chosen { bg = Color.apexDanger.opacity(0.15); border = .apexDanger; fg = .apexDanger }
            else { fg = .secondary }
        }
        return Button { pick(i) } label: {
            Text(ch)
                .font(.system(size: 30, weight: .bold, design: .serif))
                .foregroundColor(fg)
                .frame(width: 60, height: 60)
                .background(bg)
                .overlay(RoundedRectangle(cornerRadius: Radius.inner).stroke(border, lineWidth: 1.5))
                .cornerRadius(Radius.inner)
        }
        .buttonStyle(.plain)
        .disabled(picked != nil)
    }

    private var reveal: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Label(picked == card.bestIndex ? "炼成！正是这个字" : "最妙的是「\(card.best)」",
                  systemImage: picked == card.bestIndex ? "sparkles" : "lightbulb.fill")
                .font(.subheadline.bold())
                .foregroundColor(picked == card.bestIndex ? .apexEmerald : .apexGold)

            infoLine("妙在何处", card.why, .apexLava)
            infoLine("大师推敲", card.anecdote, .apexMystery)
        }
        .padding(.top, Spacing.xs)
    }

    private func infoLine(_ title: String, _ body: String, _ color: Color) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title).font(.caption.bold()).foregroundColor(color)
            Text(body).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Spacing.md)
        .background(color.opacity(0.08)).cornerRadius(Radius.inner)
    }

    private func pick(_ i: Int) {
        guard picked == nil else { return }
        picked = i
        if i == card.bestIndex { manager.markSolved(card.id) }
    }
}
