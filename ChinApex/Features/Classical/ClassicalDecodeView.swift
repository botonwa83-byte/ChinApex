import SwiftUI

// MARK: - 文言解码（灵魂模块）：实词虚词闪卡 + 文言对译逐字解谜

struct ClassicalDecodeView: View {
    @ObservedObject private var manager = ClassicalManager.shared

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("文言不是天书。先吃透高频实词虚词，再练逐字对译——把难懂的句子，一字一字解开。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                NavigationLink { ClassicalWordGridView() } label: {
                    hubCard("character.book.closed.fill", .apexStarBlue, "实词虚词闪卡",
                            "18 虚词 + 高频实词一词多义 · 已掌握 \(manager.masteredCount)/\(ClassicalData.words.count)")
                }.buttonStyle(.plain)

                NavigationLink { ClassicalSentenceListView() } label: {
                    hubCard("text.magnifyingglass", .apexLava, "文言对译 · 逐字解谜",
                            "\(ClassicalData.sentences.count) 句名句 · 点词揭义,直通翻译采分点 · 已破解 \(manager.decodedCount)")
                }.buttonStyle(.plain)

                NavigationLink { ClassicalCultureListView() } label: {
                    hubCard("building.columns.fill", .apexGold, "文化常识 · 高频背景",
                            "\(ClassicalData.cultureCards.count) 张常识卡 · 科举官职、称谓礼制、纪年地理")
                }.buttonStyle(.plain)
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("文言解码")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func hubCard(_ icon: String, _ color: Color, _ title: String, _ desc: String) -> some View {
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

// MARK: - 文化常识

struct ClassicalCultureListView: View {
    private var cards: [ClassicalCultureCard] { ClassicalData.cultureCards }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("文言阅读里，官职升降、礼制动作、年龄称谓常暗藏人物处境和语气。先把这些背景卡吃透。")
                    .font(.caption).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(cards) { card in
                    NavigationLink { ClassicalCultureDetailView(card: card) } label: {
                        cultureRow(card)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("文化常识")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func cultureRow(_ card: ClassicalCultureCard) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: "building.columns.fill")
                .font(.title3)
                .foregroundColor(.apexGold)
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: Spacing.xs) {
                    Text(card.title).font(AppFont.cardTitle)
                    TagChip(text: card.category, color: .apexGold)
                }
                Text(card.summary)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }
}

struct ClassicalCultureDetailView: View {
    let card: ClassicalCultureCard

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                HStack(spacing: Spacing.sm) {
                    TagChip(text: card.category, color: .apexGold)
                    Spacer()
                }
                Text(card.title)
                    .font(.system(size: 24, weight: .black, design: .serif))

                block("一句话记住", icon: "lightbulb.fill", color: .apexGold) {
                    Text(card.summary)
                        .font(.body)
                        .fixedSize(horizontal: false, vertical: true)
                }

                block("常见信号", icon: "text.quote", color: .apexStarBlue) {
                    ForEach(Array(card.examples.enumerated()), id: \.offset) { _, example in
                        Label(example, systemImage: "checkmark.circle")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                block("考场提醒", icon: "scope", color: .apexLava) {
                    Text(card.examNote)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("常识卡")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func block<Content: View>(_ title: String, icon: String, color: Color,
                                      @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            SectionHeader(title: title, systemImage: icon, accent: color)
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}

// MARK: - 闪卡网格

struct ClassicalWordGridView: View {
    @ObservedObject private var manager = ClassicalManager.shared
    private var words: [ClassicalWord] { ClassicalData.words }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                Text("点开每个字，看它的全部义项与例句。掌握的可标记，便于复盘。")
                    .font(.caption).foregroundColor(.secondary)
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 64), spacing: Spacing.md)], spacing: Spacing.md) {
                    ForEach(words) { w in
                        NavigationLink { ClassicalWordDetailView(word: w) } label: { tile(w) }
                            .buttonStyle(.plain)
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("实词虚词闪卡")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func tile(_ w: ClassicalWord) -> some View {
        let isXu = w.category == "虚词"
        let color: Color = isXu ? .apexStarBlue : .apexLava
        return VStack(spacing: 2) {
            Text(w.word).font(.system(size: 28, weight: .bold, design: .serif))
                .foregroundColor(color)
            Text(w.category).font(.system(size: 9)).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.md)
        .background(color.opacity(0.10))
        .overlay(alignment: .topTrailing) {
            if manager.isMastered(w.id) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 13)).foregroundColor(.apexEmerald)
                    .padding(4)
            }
        }
        .cornerRadius(Radius.inner)
    }
}

// MARK: - 闪卡详情

struct ClassicalWordDetailView: View {
    let word: ClassicalWord
    @ObservedObject private var manager = ClassicalManager.shared

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                HStack(alignment: .center, spacing: Spacing.md) {
                    Text(word.word).font(.system(size: 48, weight: .bold, design: .serif))
                        .foregroundColor(word.category == "虚词" ? .apexStarBlue : .apexLava)
                    TagChip(text: word.category, color: word.category == "虚词" ? .apexStarBlue : .apexLava)
                    Spacer()
                    Button { manager.toggleMastered(word.id) } label: {
                        Label(manager.isMastered(word.id) ? "已掌握" : "标记掌握",
                              systemImage: manager.isMastered(word.id) ? "checkmark.circle.fill" : "circle")
                            .font(.caption.weight(.medium))
                            .foregroundColor(manager.isMastered(word.id) ? .apexEmerald : .secondary)
                    }
                    .buttonStyle(.plain)
                }

                ForEach(Array(word.senses.enumerated()), id: \.element.id) { i, s in
                    senseCard(i + 1, s)
                }

                Label(word.examNote, systemImage: "scope")
                    .font(.caption).foregroundColor(.apexGold)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(Spacing.md)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.apexGold.opacity(0.10)).cornerRadius(Radius.inner)
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("「\(word.word)」字解")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func senseCard(_ n: Int, _ s: ClassicalSense) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top, spacing: 6) {
                Text("\(n)").font(.caption.bold()).foregroundColor(.white)
                    .frame(width: 18, height: 18).background(Color.apexMystery).clipShape(Circle())
                Text(s.meaning).font(.subheadline.weight(.medium))
                    .fixedSize(horizontal: false, vertical: true)
            }
            HStack(alignment: .top, spacing: 6) {
                Image(systemName: "text.quote").font(.caption2).foregroundColor(.secondary)
                VStack(alignment: .leading, spacing: 2) {
                    Text(s.example).font(.system(size: 15, design: .serif))
                        .fixedSize(horizontal: false, vertical: true)
                    Text(s.source).font(.caption2).foregroundColor(.secondary)
                }
            }
            .padding(.leading, 2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.md)
    }
}

// MARK: - 对译句列表

struct ClassicalSentenceListView: View {
    @ObservedObject private var manager = ClassicalManager.shared
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false
    private var sentences: [ClassicalSentence] { ClassicalData.sentences }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("前 \(PurchaseManager.freeClassicalSentenceCount) 句免费练手；完整版解锁全部逐字注释、整句翻译与采分点。")
                    .font(.caption).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(Array(sentences.enumerated()), id: \.element.id) { index, s in
                    let locked = purchase.isClassicalSentencePremiumLocked(index: index)
                    if locked {
                        Button { showPaywall = true } label: { row(s, locked: true) }
                            .buttonStyle(.plain)
                    } else {
                        NavigationLink { ClassicalSentenceDecodeView(sentence: s) } label: { row(s, locked: false) }
                            .buttonStyle(.plain)
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("文言对译")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showPaywall) { PaywallView() }
    }

    private func row(_ s: ClassicalSentence, locked: Bool) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: locked ? "lock.fill" : (manager.isDecoded(s.id) ? "checkmark.seal.fill" : "text.magnifyingglass"))
                .font(.title3).foregroundColor(locked ? .apexGold : (manager.isDecoded(s.id) ? .apexEmerald : .apexLava))
            VStack(alignment: .leading, spacing: 3) {
                Text(s.tokens.map(\.text).joined())
                    .font(.system(size: 16, design: .serif)).foregroundColor(.primary)
                    .lineLimit(1).truncationMode(.tail)
                HStack(spacing: Spacing.xs) {
                    Text(s.source).font(.caption).foregroundColor(.secondary)
                    if locked { TagChip(text: "完整版", color: .apexGold) }
                }
            }
            Spacer()
            Image(systemName: locked ? "crown.fill" : "chevron.right")
                .font(.caption).foregroundColor(locked ? .apexGold : .secondary)
        }
        .cardSurface(padding: Spacing.lg)
        .opacity(locked ? 0.92 : 1)
    }
}

// MARK: - 逐字解谜

struct ClassicalSentenceDecodeView: View {
    let sentence: ClassicalSentence
    @ObservedObject private var manager = ClassicalManager.shared
    @State private var revealedTokens: Set<String> = []
    @State private var showTranslation = false

    private var glossTokens: [GlossToken] { sentence.tokens.filter { !$0.gloss.isEmpty } }
    private var allRevealed: Bool { glossTokens.allSatisfy { revealedTokens.contains($0.id) } }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                Text("点开每个词，看它的今译。全部点开后，再揭晓整句翻译。")
                    .font(.caption).foregroundColor(.secondary)

                // 原文 + 逐词注释
                FlowLayout(spacing: 8) {
                    ForEach(sentence.tokens) { tk in
                        tokenView(tk)
                    }
                }
                .padding(Spacing.lg)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.apexCardSurface).cornerRadius(Radius.card)

                Text(sentence.source).font(.caption).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .trailing)

                if showTranslation {
                    translationBlock
                } else {
                    Button { revealTranslation() } label: {
                        Label(allRevealed ? "揭晓整句翻译" : "我读懂了,看翻译", systemImage: "text.bubble")
                            .font(.subheadline.weight(.semibold)).foregroundColor(.white)
                            .frame(maxWidth: .infinity).padding(.vertical, 12)
                            .background(Color.apexLava).cornerRadius(Radius.inner)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("逐字解谜")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func tokenView(_ tk: GlossToken) -> some View {
        if tk.gloss.isEmpty {
            Text(tk.text).font(.system(size: 20, design: .serif)).foregroundColor(.primary)
                .padding(.vertical, 6)
        } else {
            let shown = revealedTokens.contains(tk.id)
            Button { _ = revealedTokens.insert(tk.id) } label: {
                VStack(spacing: 2) {
                    Text(tk.text).font(.system(size: 20, weight: .medium, design: .serif))
                        .foregroundColor(shown ? .apexLava : .primary)
                    Text(shown ? tk.gloss : "？")
                        .font(.system(size: 11)).foregroundColor(shown ? .secondary : .apexStarBlue)
                        .lineLimit(2).multilineTextAlignment(.center)
                }
                .padding(.horizontal, 8).padding(.vertical, 6)
                .frame(minWidth: 44)
                .background((shown ? Color.apexLava : Color.apexStarBlue).opacity(0.10))
                .cornerRadius(Radius.chip)
            }
            .buttonStyle(.plain)
        }
    }

    private var translationBlock: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Label("整句翻译", systemImage: "text.bubble.fill").font(.subheadline.bold()).foregroundColor(.apexLava)
            Text(sentence.translation)
                .font(.system(size: 17, design: .serif)).foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(Spacing.md).frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.apexLava.opacity(0.08)).cornerRadius(Radius.inner)

            Label("翻译采分点", systemImage: "scope").font(.caption.bold()).foregroundColor(.apexGold)
            Text(sentence.examPoint).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func revealTranslation() {
        withAnimation {
            for t in glossTokens { revealedTokens.insert(t.id) }
            showTranslation = true
        }
        manager.markDecoded(sentence.id)
    }
}
