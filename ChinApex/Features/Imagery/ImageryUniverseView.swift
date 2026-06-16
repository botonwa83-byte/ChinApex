import SwiftUI

// MARK: - 意象宇宙（旗舰 · 文心）：一张可探索的夜空星图

struct ImageryUniverseView: View {
    @ObservedObject private var manager = ImageryManager.shared
    @State private var selected: Imagery?

    private var imageries: [Imagery] { ImageryData.all }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                nightSky
                starfield(in: geo.size)            // 装饰性微光星点
                ForEach(imageries) { im in
                    starButton(im, in: geo.size)
                }
                header
            }
        }
        .navigationTitle("意象宇宙")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .sheet(item: $selected) { im in
            NavigationStack { ImageryDetailView(imagery: im) }
        }
    }

    // 夜空底
    private var nightSky: some View {
        LinearGradient(colors: [Color(red: 0.05, green: 0.07, blue: 0.16),
                                Color(red: 0.09, green: 0.13, blue: 0.26),
                                Color(red: 0.04, green: 0.05, blue: 0.10)],
                       startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }

    // 顶部说明
    private var header: some View {
        VStack {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("点亮 \(manager.litCount) / \(imageries.count) 颗意象之星")
                        .font(.caption).foregroundColor(.white.opacity(0.85))
                    Text("轻点星辰，看一个字串起千年情思")
                        .font(.caption2).foregroundColor(.white.opacity(0.55))
                }
                Spacer()
            }
            .padding(.horizontal, Spacing.xl)
            .padding(.top, Spacing.sm)
            Spacer()
        }
    }

    // 装饰星点
    private func starfield(in size: CGSize) -> some View {
        Canvas { ctx, sz in
            var rng = SeededRNG(seed: 42)
            for _ in 0..<90 {
                let x = Double(rng.next()) / Double(UInt32.max) * sz.width
                let y = Double(rng.next()) / Double(UInt32.max) * sz.height
                let r = Double(rng.next()) / Double(UInt32.max) * 1.6 + 0.4
                let a = Double(rng.next()) / Double(UInt32.max) * 0.5 + 0.15
                ctx.fill(Path(ellipseIn: CGRect(x: x, y: y, width: r, height: r)),
                         with: .color(.white.opacity(a)))
            }
        }
        .allowsHitTesting(false)
    }

    // 意象星
    private func starButton(_ im: Imagery, in size: CGSize) -> some View {
        let lit = manager.isLit(im.id)
        return Button { selected = im } label: {
            ZStack {
                Circle()
                    .fill(lit ? Color.apexGold.opacity(0.9) : Color.white.opacity(0.16))
                    .frame(width: 52, height: 52)
                    .shadow(color: lit ? Color.apexGold.opacity(0.8) : .white.opacity(0.3),
                            radius: lit ? 14 : 6)
                Text(im.symbol)
                    .font(.system(size: 24, weight: .bold, design: .serif))
                    .foregroundColor(lit ? Color(red: 0.2, green: 0.12, blue: 0.0) : .white.opacity(0.9))
            }
        }
        .buttonStyle(.plain)
        .position(x: im.x * size.width, y: im.y * size.height)
    }
}

// 可复现随机（装饰星点用）
private struct SeededRNG {
    var state: UInt32
    init(seed: UInt32) { state = seed == 0 ? 1 : seed }
    mutating func next() -> UInt32 {
        state ^= state << 13; state ^= state >> 17; state ^= state << 5
        return state
    }
}

// MARK: - 意象详情：情感谱系 + 名句 + 考法

struct ImageryDetailView: View {
    let imagery: Imagery
    @ObservedObject private var manager = ImageryManager.shared

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                headerCard
                meaningsCard
                Text("名句串珠").font(.headline)
                ForEach(imagery.lines) { lineCard($0) }
                examCard
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(imagery.name)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { manager.light(imagery.id) }
    }

    private var headerCard: some View {
        HStack(spacing: Spacing.lg) {
            ZStack {
                Circle().fill(Color.apexGold.opacity(0.9)).frame(width: 72, height: 72)
                    .shadow(color: Color.apexGold.opacity(0.6), radius: 12)
                Text(imagery.symbol)
                    .font(.system(size: 36, weight: .bold, design: .serif))
                    .foregroundColor(Color(red: 0.2, green: 0.12, blue: 0.0))
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(imagery.name).font(.title2.bold())
                Text("\(imagery.lines.count) 句名篇 · \(imagery.meanings.count) 种情思")
                    .font(.caption).foregroundColor(.secondary)
            }
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private var meaningsCard: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("情感谱系").font(.subheadline.bold())
            FlowLayout(spacing: 8) {
                ForEach(imagery.meanings, id: \.self) { m in
                    Text(m).font(AppFont.chip).foregroundColor(.apexLava)
                        .padding(.horizontal, 10).padding(.vertical, 5)
                        .background(Color.apexLava.opacity(0.12)).clipShape(Capsule())
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func lineCard(_ l: ImageryLine) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(l.line)
                .font(.system(size: 18, weight: .medium, design: .serif))
                .fixedSize(horizontal: false, vertical: true)
            HStack {
                Text(l.source).font(.caption).foregroundColor(.secondary)
                Spacer()
                Text(l.emotion).font(AppFont.chip).foregroundColor(.apexMystery)
                    .padding(.horizontal, 8).padding(.vertical, 2)
                    .background(Color.apexMystery.opacity(0.12)).cornerRadius(6)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.lg)
    }

    private var examCard: some View {
        HStack(alignment: .top, spacing: Spacing.sm) {
            Image(systemName: "scope").foregroundColor(.apexStarBlue)
            VStack(alignment: .leading, spacing: 2) {
                Text("钩回考点").font(.caption.bold()).foregroundColor(.apexStarBlue)
                Text(imagery.examNote).font(.caption).foregroundColor(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Spacing.md)
        .background(Color.apexStarBlue.opacity(0.1)).cornerRadius(Radius.inner)
    }
}
