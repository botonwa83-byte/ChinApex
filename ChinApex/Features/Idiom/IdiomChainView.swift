import SwiftUI

// MARK: - 成语接龙（旗舰 · 文心）：尾字接首字，接得越长越好

struct IdiomChainListView: View {
    @ObservedObject private var manager = IdiomManager.shared
    private var chains: [IdiomChain] { IdiomData.chains }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("选一条链，接龙规则：下一个成语的首字，要接上一个成语的尾字。接得越长越好。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(chains) { c in
                    NavigationLink { IdiomChainGameView(chain: c) } label: { row(c) }
                        .buttonStyle(.plain)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("成语接龙")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func row(_ c: IdiomChain) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: manager.isCleared(c.id) ? "link.circle.fill" : "link.circle")
                .font(.title2).foregroundColor(manager.isCleared(c.id) ? .apexEmerald : .apexStarBlue)
            VStack(alignment: .leading, spacing: 3) {
                Text(c.title).font(AppFont.cardTitle)
                Text("\(c.idioms.count) 环 · 最佳接到 \(manager.bestReached(c.id))")
                    .font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 接龙

struct IdiomChainGameView: View {
    let chain: IdiomChain
    @ObservedObject private var manager = IdiomManager.shared

    private enum Phase { case playing, won, lost }
    @State private var step = 1               // 已锁定的成语数
    @State private var options: [Idiom] = []
    @State private var phase: Phase = .playing
    @State private var wrongId: String? = nil

    private var current: Idiom { chain.idioms[step - 1] }
    private var needChar: String { current.lastChar }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.md) {
                header

                // 已接好的链
                ForEach(Array(chain.idioms.prefix(step).enumerated()), id: \.element.id) { i, idi in
                    idiomCard(idi, index: i, locked: true)
                }

                if phase == .playing {
                    Text("接「\(needChar)」字 —— 选出首字相符的成语")
                        .font(.caption.bold()).foregroundColor(.apexLava)
                        .padding(.top, Spacing.xs)
                    ForEach(options) { opt in optionRow(opt) }
                } else {
                    resultBlock
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("成语接龙")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { if options.isEmpty && phase == .playing { dealOptions() } }
    }

    private var header: some View {
        HStack(spacing: Spacing.lg) {
            Label("已接 \(step) 环", systemImage: "link").foregroundColor(.apexStarBlue)
            Label("最佳 \(manager.bestReached(chain.id))", systemImage: "trophy.fill").foregroundColor(.apexGold)
            Spacer()
        }
        .font(.caption)
    }

    private func idiomCard(_ idi: Idiom, index: Int, locked: Bool) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(idi.word).font(.system(size: 19, weight: .bold, design: .serif)).foregroundColor(.primary)
            Text(idi.meaning).font(.caption).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Spacing.md)
        .background(Color.apexEmerald.opacity(0.08)).cornerRadius(Radius.inner)
    }

    private func optionRow(_ opt: Idiom) -> some View {
        let isCorrect = step < chain.idioms.count && opt.id == chain.idioms[step].id
        let wrong = wrongId == opt.id
        var border = Color.secondary.opacity(0.3)
        var fg = Color.primary
        if phase != .playing {
            if isCorrect { border = .apexEmerald; fg = .apexEmerald }
            else if wrong { border = .apexDanger; fg = .apexDanger }
        }
        return Button { pick(opt) } label: {
            HStack {
                Text(opt.word).font(.system(size: 17, design: .serif)).foregroundColor(fg)
                Spacer()
                Text("首「\(opt.firstChar)」").font(AppFont.chip).foregroundColor(.secondary)
            }
            .padding(Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.apexCardSurface)
            .overlay(RoundedRectangle(cornerRadius: Radius.inner).stroke(border, lineWidth: 1.5))
            .cornerRadius(Radius.inner)
        }
        .buttonStyle(.plain)
        .disabled(phase != .playing)
    }

    private var resultBlock: some View {
        VStack(spacing: Spacing.md) {
            Image(systemName: phase == .won ? "crown.fill" : "link.badge.plus")
                .font(.system(size: 36)).foregroundColor(phase == .won ? .apexGold : .apexDanger)
            Text(phase == .won ? "接到底了，整条链打通！" : "断在这里了")
                .font(.headline).foregroundColor(.primary)
            Text("本局接成 \(step) 环").font(.subheadline).foregroundColor(.secondary)
            if phase == .lost, step < chain.idioms.count {
                VStack(spacing: 2) {
                    Text("正确应接").font(.caption).foregroundColor(.secondary)
                    Text(chain.idioms[step].word).font(.system(size: 17, design: .serif)).foregroundColor(.apexEmerald)
                }
            }
            Button { restart() } label: {
                Label("再接一次", systemImage: "arrow.clockwise")
                    .font(.subheadline.weight(.semibold)).foregroundColor(.white)
                    .padding(.horizontal, 24).padding(.vertical, 10)
                    .background(Color.apexLava).clipShape(Capsule())
            }
            .padding(.top, Spacing.xs)
        }
        .frame(maxWidth: .infinity)
        .padding(Spacing.lg)
        .background(Color.apexCardSurface).cornerRadius(Radius.card)
    }

    // MARK: 逻辑

    private func dealOptions() {
        guard step < chain.idioms.count else { phase = .won; finish(); return }
        let correct = chain.idioms[step]
        let distractors = IdiomData.allIdioms
            .filter { $0.firstChar != correct.firstChar }
            .shuffled().prefix(3)
        options = ([correct] + distractors).shuffled()
    }

    private func pick(_ opt: Idiom) {
        guard phase == .playing, step < chain.idioms.count else { return }
        if opt.id == chain.idioms[step].id {
            withAnimation { step += 1 }
            if step >= chain.idioms.count { phase = .won; finish() }
            else { dealOptions() }
        } else {
            wrongId = opt.id
            phase = .lost
            finish()
        }
    }

    private func restart() {
        step = 1; phase = .playing; wrongId = nil
        dealOptions()
    }

    private func finish() {
        manager.record(chainId: chain.id, reached: step, won: phase == .won)
    }
}
