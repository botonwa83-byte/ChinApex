import SwiftUI

@main
struct ChinApexApp: App {
    @StateObject private var appearance = AppearanceManager.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(appearance.colorScheme)
        }
    }
}

/// 启动先展示广告页（家族约定），点击进入主界面。
/// 启动参数 -skipPromo / -demo* 跳过广告页（截图/UI 自动化用）。
struct RootView: View {
    @State private var passedPromo: Bool = {
        let args = ProcessInfo.processInfo.arguments
        return args.contains("-skipPromo") || args.contains { $0.hasPrefix("-demo") }
    }()

    var body: some View {
        ZStack {
            if passedPromo {
                MainTabView().transition(.opacity)
            } else {
                PromoView { withAnimation(.easeInOut(duration: 0.4)) { passedPromo = true } }
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.4), value: passedPromo)
    }
}

struct MainTabView: View {
    @State private var selectedTab = 0
    // 截图/UI 自动化用：直达意象宇宙
    @State private var demoImagery = ProcessInfo.processInfo.arguments.contains("-demoImagery")
    @State private var demoImageryDetail = ProcessInfo.processInfo.arguments.contains("-demoImageryDetail")
    @State private var demoWordPolish = ProcessInfo.processInfo.arguments.contains("-demoWordPolish")
    @State private var demoScene = ProcessInfo.processInfo.arguments.contains("-demoScene")
    @State private var demoFeihua = ProcessInfo.processInfo.arguments.contains("-demoFeihua")
    @State private var demoRhetoric = ProcessInfo.processInfo.arguments.contains("-demoRhetoric")
    @State private var demoSeed = ProcessInfo.processInfo.arguments.contains("-demoSeed")
    @State private var demoClassical = ProcessInfo.processInfo.arguments.contains("-demoClassical")
    @State private var demoCouplet = ProcessInfo.processInfo.arguments.contains("-demoCouplet")
    @State private var demoIdiom = ProcessInfo.processInfo.arguments.contains("-demoIdiom")
    @State private var demoEvidence = ProcessInfo.processInfo.arguments.contains("-demoEvidence")

    var body: some View {
        TabView(selection: $selectedTab) {
            AscentPathView()
                .tabItem { Label("登科之路", systemImage: "map") }
                .tag(0)

            PracticeHomeView()
                .tabItem { Label("题型场", systemImage: "square.and.pencil") }
                .tag(1)

            AtlasView()
                .tabItem { Label("图鉴", systemImage: "books.vertical") }
                .tag(2)

            MoreView()
                .tabItem { Label("宝藏", systemImage: "sparkles") }
                .tag(3)
        }
        .tint(.apexLava)
        .fullScreenCover(isPresented: $demoImagery) {
            NavigationStack { ImageryUniverseView() }
        }
        .fullScreenCover(isPresented: $demoImageryDetail) {
            if let moon = ImageryData.all.first(where: { $0.id == "im_moon" }) {
                NavigationStack { ImageryDetailView(imagery: moon) }
            }
        }
        .fullScreenCover(isPresented: $demoWordPolish) {
            NavigationStack { WordPolishView() }
        }
        .fullScreenCover(isPresented: $demoScene) {
            if let s = SceneStoryData.all.first { NavigationStack { PoemSceneReaderView(scene: s) } }
        }
        .fullScreenCover(isPresented: $demoFeihua) {
            if let t = FeihuaData.topics.first { NavigationStack { FeihuaBattleView(topic: t) } }
        }
        .fullScreenCover(isPresented: $demoRhetoric) {
            if let c = RhetoricData.cards.first { NavigationStack { RhetoricCardView(card: c) } }
        }
        .fullScreenCover(isPresented: $demoSeed) {
            if let s = CreationSeedData.all.first { NavigationStack { CreationSeedDetailView(seed: s) } }
        }
        .fullScreenCover(isPresented: $demoClassical) {
            if let s = ClassicalData.sentences.first { NavigationStack { ClassicalSentenceDecodeView(sentence: s) } }
        }
        .fullScreenCover(isPresented: $demoCouplet) {
            NavigationStack { CoupletView() }
        }
        .fullScreenCover(isPresented: $demoIdiom) {
            if let c = IdiomData.chains.first { NavigationStack { IdiomChainGameView(chain: c) } }
        }
        .fullScreenCover(isPresented: $demoEvidence) {
            if let p = EvidenceData.all.first { NavigationStack { EvidenceLocateView(passage: p) } }
        }
    }
}

// MARK: - 更多

struct MoreView: View {
    @ObservedObject private var appearance = AppearanceManager.shared
    @ObservedObject private var purchase = PurchaseManager.shared
    @ObservedObject private var progress = ProgressManager.shared
    @State private var showPaywall = false

    private var errorCount: Int { progress.errorProblems(from: ProblemBank.all).count }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                if !purchase.isUnlocked {
                    unlockTreasureCard
                }

                    treasureSection("核心提分", icon: "bolt.fill", color: .apexLava) {
                        NavigationLink { ScoringHallView() } label: {
                            treasureCard("eye.fill", .apexLava, "采分殿堂", "阅卷人之眼，拆开主观题采分点")
                        }
                        NavigationLink { CompositionWorkshopView() } label: {
                            treasureCard("square.and.pencil", .stageSenior, "作文工坊", "\(CompositionData.all.count) 题 · \(CompositionUpgradeData.all.count) 升格卡 · 组装法")
                        }
                        NavigationLink { EvidenceTrainingView() } label: {
                            treasureCard("doc.text.magnifyingglass", .apexStarBlue, "原文定位", "完整阅读题组 + 答案出处训练")
                        }
                        NavigationLink { ExamTipsView() } label: {
                            treasureCard("checkmark.shield", .apexGold, "考场锦囊", "时间分配、作文应急、临场铁律")
                        }
                    }

                    treasureSection("创作表达", icon: "leaf.fill", color: .apexEmerald) {
                        NavigationLink { CreationSeedListView() } label: {
                            treasureCard("leaf", .apexEmerald, "创作种子", "仿写、续写、扩写，把读到的变成会写的")
                        }
                        NavigationLink { PoemSceneListView() } label: {
                            treasureCard("scroll", .apexMystery, "诗境穿越", "走进名篇场景，理解背后的情感与考点")
                        }
                    }

                    treasureSection("发现探索", icon: "books.vertical.fill", color: .apexStarBlue) {
                        NavigationLink { ClassicalDecodeView() } label: {
                            treasureCard("character.book.closed", .apexMystery, "文言解码", "实词虚词、句子对译、文化常识")
                        }
                        NavigationLink { GiantsView() } label: {
                            treasureCard("person.3.fill", .apexLava, "语文巨人", "作者、时代、作品气质串起来")
                        }
                        NavigationLink { StoryVaultView() } label: {
                            treasureCard("books.vertical", .apexGold, "诗心文胆档案馆", "典故故事和考点钩子")
                        }
                    }

                    treasureSection("我的练习", icon: "brain.head.profile", color: .apexGold) {
                        NavigationLink { ReviewView() } label: {
                            treasureCard("brain.head.profile", .apexGold, "智能复习", dueSubtitle)
                        }
                        NavigationLink { DiagnosisView() } label: {
                            treasureCard("chart.bar.xaxis", .apexStarBlue, "学情诊断", "按题型和知识标签找薄弱点")
                        }
                        NavigationLink { ErrorBookView() } label: {
                            treasureCard("exclamationmark.triangle", .apexLava, "错题本", errorSubtitle)
                        }
                    }

                    VStack(alignment: .leading, spacing: Spacing.md) {
                        SectionHeader(title: "外观", systemImage: "paintbrush", accent: .apexEmerald)
                        Picker(selection: $appearance.preference) {
                            ForEach(AppearancePreference.allCases) { pref in
                                Label(pref.label, systemImage: pref.icon).tag(pref)
                            }
                        } label: {
                            Label("显示模式", systemImage: "paintbrush")
                        }
                        .pickerStyle(.navigationLink)
                        .padding(Spacing.md)
                        .background(Color.apexCardSurface)
                        .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                    }
                }
                .padding(Spacing.xl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("宝藏")
            .sheet(isPresented: $showPaywall) { PaywallView() }
        }
    }

    private var dueSubtitle: String {
        ReviewScheduler.shared.dueCount > 0
            ? "\(ReviewScheduler.shared.dueCount) 道到期，按遗忘曲线复习"
            : "暂无到期题，保持节奏"
    }

    private var errorSubtitle: String {
        errorCount > 0
            ? "\(errorCount) 道错题，按采分点错因回炉"
            : "错题会自动沉淀到这里"
    }

    private var unlockTreasureCard: some View {
        Button { showPaywall = true } label: {
            HStack(spacing: Spacing.md) {
                Image(systemName: "crown.fill")
                    .font(.title3)
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.18))
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                VStack(alignment: .leading, spacing: 3) {
                    Text("解锁完整版").font(AppFont.cardTitle).foregroundColor(.white)
                    Text("全 \(MainLineData.nodes.count) 关 · 采分 · 阅读 · 作文 · 文言诗歌，一次买断")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
                Text(purchase.product?.displayPrice ?? "¥22")
                    .font(AppFont.cardTitle)
                    .foregroundColor(.white)
            }
            .padding(Spacing.lg)
            .background(LinearGradient(colors: [.apexGold, .apexLava], startPoint: .leading, endPoint: .trailing))
            .clipShape(RoundedRectangle(cornerRadius: Radius.card))
            .shadow(color: Color.apexLava.opacity(0.26), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }

    private func treasureSection<Content: View>(_ title: String, icon: String, color: Color,
                                                @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: title, systemImage: icon, accent: color)
            VStack(spacing: Spacing.md) {
                content()
            }
        }
    }

    private func treasureCard(_ icon: String, _ color: Color, _ title: String, _ subtitle: String) -> some View {
        HStack(alignment: .top, spacing: Spacing.md) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 40, height: 40)
                .background(color.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(AppFont.cardTitle)
                    .foregroundColor(.primary)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.top, 5)
        }
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 采分殿堂（灵魂入口：汇集全部采分点透视战例）

struct ScoringHallView: View {
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false

    private var cases: [ChineseProblem] {
        MainLineData.nodes.compactMap { $0.bossCaseId }
            .compactMap { id in ProblemBank.all.first { $0.id == id } }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.md) {
                Text("用阅卷人的眼睛看穿每一道主观题的采分点")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(Array(cases.enumerated()), id: \.offset) { idx, c in
                    caseLink(idx, c)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("采分殿堂")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showPaywall) { PaywallView() }
    }

    @ViewBuilder
    private func caseLink(_ idx: Int, _ c: ChineseProblem) -> some View {
        let locked = purchase.isCasePremiumLocked(index: idx)
        Group {
            if locked {
                Button { showPaywall = true } label: { caseRow(c, locked: true) }.buttonStyle(.plain)
            } else {
                NavigationLink { ScoringInsightView(problem: c) } label: { caseRow(c, locked: false) }.buttonStyle(.plain)
            }
        }
    }

    private func caseRow(_ c: ChineseProblem, locked: Bool) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: locked ? "lock.fill" : "eye.fill")
                .font(.title3).foregroundColor(locked ? .secondary : .apexLava)
            VStack(alignment: .leading, spacing: 2) {
                Text(c.topic.name).font(AppFont.cardTitle)
                Text(c.content).font(.caption).foregroundColor(.secondary).lineLimit(2)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 错题本

struct ErrorBookView: View {
    @ObservedObject private var progress = ProgressManager.shared
    private var problems: [ChineseProblem] { progress.errorProblems(from: ProblemBank.all) }
    private var ranking: [(trap: TrapType, count: Int)] { progress.trapRanking() }

    var body: some View {
        Group {
            if problems.isEmpty {
                ContentUnavailableViewCompat(title: "还没有错题",
                                             systemImage: "checkmark.seal",
                                             description: "答错或自评未达标的题会自动收录。给每道错题标上「命题陷阱」，复盘时只看陷阱，提分最快。")
            } else {
                List {
                    if !ranking.isEmpty {
                        Section("高发陷阱榜") {
                            ForEach(ranking, id: \.trap) { item in
                                HStack {
                                    Label(item.trap.rawValue, systemImage: item.trap.icon)
                                        .font(.subheadline)
                                    Spacer()
                                    Text("\(item.count) 次").font(.caption.bold()).foregroundColor(.apexLava)
                                }
                            }
                        }
                    }
                    Section("错题 · 点开标注陷阱") {
                        ForEach(problems) { p in
                            NavigationLink { ErrorDetailView(problem: p) } label: { errorRow(p) }
                        }
                    }
                }
            }
        }
        .navigationTitle("错题本")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func errorRow(_ p: ChineseProblem) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(p.content).font(.subheadline).lineLimit(2)
            HStack(spacing: 6) {
                TagChip(text: p.topic.name, color: p.topic.color)
                if let t = progress.trap(for: p.id) {
                    TagChip(text: t.rawValue, color: .apexLava)
                } else {
                    Text("未标陷阱").font(AppFont.chip).foregroundColor(.secondary)
                }
            }
        }.padding(.vertical, 2)
    }
}

// MARK: - 错题详情（复盘 + 陷阱归因）

struct ErrorDetailView: View {
    let problem: ChineseProblem
    @ObservedObject private var progress = ProgressManager.shared

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                ProblemCard(problem: problem)

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: "这道题踩了什么陷阱？", systemImage: "scope", accent: .apexLava)
                    Text("只记陷阱，不抄全题——下次见到同类陷阱就能躲开。")
                        .font(.caption).foregroundColor(.secondary)
                    let cur = progress.trap(for: problem.id)
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: Spacing.sm) {
                        ForEach(TrapType.allCases) { t in
                            trapChip(t, selected: cur == t)
                        }
                    }
                    if let cur {
                        Label(cur.hint, systemImage: "lightbulb")
                            .font(.caption).foregroundColor(.secondary)
                            .padding(.top, 2)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface()
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("错题复盘")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func trapChip(_ t: TrapType, selected: Bool) -> some View {
        Button {
            progress.setTrap(selected ? nil : t, for: problem.id)
        } label: {
            HStack(spacing: 5) {
                Image(systemName: t.icon).font(.caption2)
                Text(t.rawValue).font(.caption)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .foregroundColor(selected ? .white : .primary)
            .background(selected ? Color.apexLava : Color.apexCardSurface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
        }
        .buttonStyle(.plain)
    }
}
