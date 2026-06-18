import SwiftUI

// MARK: - 启动广告页（开头首页）：品牌 → 卖点 → 数据 → 开发者 → 版权 → 进入

struct PromoView: View {
    var onEnter: () -> Void

    @State private var appeared = false
    @State private var glow = false

    private let features: [(icon: String, color: Color, title: String, desc: String)] = [
        ("eye.fill", .apexLava, "阅卷人之眼 · 采分点透视", "主观题按点给分，逐题拆关键词、术语、分值与漏分坑"),
        ("pencil.line", .apexGold, "默写星图", "64 篇必背篇目按情境点亮，易错字单独拎出来练"),
        ("character.book.closed", .apexMystery, "文言解码", "120 实词、18 虚词、逐字对译与文化常识，翻译字字落实"),
        ("square.and.pencil", .stageSenior, "作文工坊", "审题立意、素材骨架、升格零件和考场组装法，拆开练再合成文"),
        ("doc.text.magnifyingglass", .apexStarBlue, "原文定位 + 阅读题组", "先找答案在原文哪里，再学会把原句换成得分语言"),
    ]

    private var bg: some View {
        LinearGradient(colors: [Color(UIColor(hex6: 0x101B1A)),
                                Color(UIColor(hex6: 0x173330)),
                                Color(UIColor(hex6: 0x101B1A))],
                       startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }

    var body: some View {
        ZStack {
            bg

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    VStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(LinearGradient(colors: [.apexGold, .apexLava],
                                                     startPoint: .topLeading,
                                                     endPoint: .bottomTrailing))
                                .frame(width: 96, height: 96)
                                .shadow(color: Color.apexGold.opacity(glow ? 0.58 : 0.25),
                                        radius: glow ? 26 : 12)
                            Image(systemName: "scroll.fill")
                                .font(.system(size: 44, weight: .bold))
                                .foregroundColor(.white)
                        }
                        Text("CHIN APEX")
                            .font(.system(size: 30, weight: .heavy, design: .rounded))
                            .tracking(2)
                            .foregroundStyle(LinearGradient(colors: [.apexGold, .apexLava],
                                                            startPoint: .leading,
                                                            endPoint: .trailing))
                        Text("语 文 登 顶 · 踩 点 得 分")
                            .font(.system(size: 14, weight: .medium))
                            .tracking(2)
                            .foregroundColor(.white.opacity(0.62))
                    }
                    .padding(.top, 48)

                    VStack(spacing: 10) {
                        Text("装上 ChinApex，解锁「阅卷人之眼」")
                            .font(.system(size: 18, weight: .bold))
                            .multilineTextAlignment(.center)
                            .foregroundColor(.white)
                        Text("从字词默写，到阅读文言与高考作文\n看见答案背后的采分点，把语文从玄学变成可操作")
                            .font(.system(size: 13))
                            .multilineTextAlignment(.center)
                            .foregroundColor(.white.opacity(0.66))
                            .lineSpacing(4)
                    }
                    .padding(.top, 28)
                    .padding(.horizontal, 24)

                    VStack(spacing: 12) {
                        ForEach(Array(features.enumerated()), id: \.offset) { _, f in
                            HStack(spacing: 14) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(f.color.opacity(0.20))
                                        .frame(width: 46, height: 46)
                                    Image(systemName: f.icon)
                                        .font(.system(size: 20, weight: .semibold))
                                        .foregroundColor(f.color)
                                }
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(f.title)
                                        .font(.system(size: 16, weight: .bold))
                                        .foregroundColor(.white)
                                    Text(f.desc)
                                        .font(.system(size: 13))
                                        .foregroundColor(.white.opacity(0.66))
                                        .lineSpacing(2)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                                Spacer(minLength: 0)
                            }
                            .padding(14)
                            .background(RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.06)))
                        }
                    }
                    .padding(.top, 28)
                    .padding(.horizontal, 24)

                    HStack(spacing: 0) {
                        stat("\(MainLineData.nodes.count)", "登科关卡")
                        statDivider
                        stat("\(DictationData.all.count)", "必背篇目")
                        statDivider
                        stat("\(CompositionData.all.count)", "作文母题")
                    }
                    .padding(.vertical, 18)
                    .padding(.horizontal, 24)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.05)))
                    .padding(.top, 24)
                    .padding(.horizontal, 24)

                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            ZStack {
                                Circle()
                                    .fill(LinearGradient(colors: [.apexGold, .apexLava],
                                                         startPoint: .top,
                                                         endPoint: .bottom))
                                    .frame(width: 44, height: 44)
                                Text("K")
                                    .font(.system(size: 22, weight: .heavy))
                                    .foregroundColor(.white)
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Top King")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.white)
                                Text("独立开发者 / 教育科技探索者")
                                    .font(.system(size: 12))
                                    .foregroundColor(.white.opacity(0.62))
                            }
                            Spacer()
                        }
                        Text("专注教育类 App，用科技让学习更清晰。ChinApex 把语文里的「得分逻辑」拆成可练动作：定位原文、列采分点、审题立意、升格表达，让每一次练习都知道自己在补哪一分。")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.66))
                            .lineSpacing(3)
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.06)))
                    .padding(.top, 24)
                    .padding(.horizontal, 24)

                    VStack(spacing: 4) {
                        Text("ChinApex · 语文登顶  v1.0.0")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.50))
                        Text("© 2026 Top King. All rights reserved.")
                            .font(.system(size: 11))
                            .foregroundColor(.white.opacity(0.35))
                    }
                    .padding(.top, 22)
                    .padding(.bottom, 120)
                }
                .frame(maxWidth: 600)
                .frame(maxWidth: .infinity)
                .opacity(appeared ? 1 : 0)
                .offset(y: appeared ? 0 : 24)
            }

            VStack {
                Spacer()
                Button(action: onEnter) {
                    HStack(spacing: 8) {
                        Text("开 启 语 文 登 顶 之 旅")
                            .fontWeight(.bold)
                            .tracking(1)
                        Image(systemName: "arrow.right")
                    }
                    .font(.system(size: 17, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(LinearGradient(colors: [.apexLava, .apexGold],
                                               startPoint: .leading,
                                               endPoint: .trailing),
                                in: RoundedRectangle(cornerRadius: 16))
                    .shadow(color: Color.apexLava.opacity(0.45), radius: 14, y: 4)
                }
                .frame(maxWidth: 552)
                .padding(.horizontal, 24)
                .padding(.bottom, 20)
                .background(
                    LinearGradient(colors: [Color(UIColor(hex6: 0x101B1A)).opacity(0),
                                            Color(UIColor(hex6: 0x101B1A))],
                                   startPoint: .top,
                                   endPoint: .bottom)
                        .frame(height: 120)
                        .allowsHitTesting(false),
                    alignment: .bottom
                )
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.7)) { appeared = true }
            withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) { glow = true }
        }
    }

    private func stat(_ n: String, _ label: String) -> some View {
        VStack(spacing: 4) {
            Text(n)
                .font(.system(size: 24, weight: .heavy, design: .rounded))
                .foregroundColor(.apexGold)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.62))
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity)
    }

    private var statDivider: some View {
        Rectangle()
            .fill(Color.white.opacity(0.20))
            .frame(width: 1, height: 30)
    }
}
