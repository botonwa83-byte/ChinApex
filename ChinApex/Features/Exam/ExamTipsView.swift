import SwiftUI

// MARK: - 考场锦囊（良师益友·临场层）
// 高频翻看的「保命手册」：时间分配、卷面潜规则、作文应急、各题型铁律。
// 纯展示，零成本、高安抚价值。

struct ExamTip: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let color: Color
    let points: [String]
}

struct ExamTipsView: View {
    private let tips: [ExamTip] = [
        ExamTip(icon: "stopwatch", title: "时间红绿灯", color: .apexLava, points: [
            "作文雷打不动留 55 分钟，宁可阅读题少抠也别压作文。",
            "现代文阅读每篇严格卡 15 分钟，超时先跳，回头再补。",
            "若作文只剩 40 分钟：放弃构思，直接「三问式」写满 800 字。"
        ]),
        ExamTip(icon: "pencil.and.outline", title: "卷面潜规则", color: .apexGold, points: [
            "字写「指甲盖大小」，工整居中、不要顶格——清楚比好看更重要。",
            "写错划「单斜线」，不要涂成黑疙瘩。",
            "主观题分点写①②③，留白分行，方便阅卷老师找采分点。"
        ]),
        ExamTip(icon: "square.and.pencil", title: "作文应急 · 三问式", color: .stageSenior, points: [
            "现状是什么 → 为什么会这样 → 我们怎么办，三段写满即稳住基本分。",
            "第一段一句话亮明观点（如：真正的成长，是学会与残缺和解）。",
            "每段首句都是一个「短判断句」，论据「叙例扣关键词 + 析例回扣论点」。"
        ]),
        ExamTip(icon: "scope", title: "主观题 · 答案在原文", color: .apexEmerald, points: [
            "80% 主观题答案就在原文，只是换了说法——先回原文定位，再组织语言。",
            "圈「但是 / 因此 / 例如」三类词，答案常在这些词附近。",
            "分值是几分，大概率就答几点：6 分题答 3 点，别只答 1 点。"
        ]),
        ExamTip(icon: "scroll", title: "文言翻译 · 保分动作", color: .apexMystery, points: [
            "先圈出人名、地名、官名，照抄不译（这些不丢分）。",
            "其余单字「组双字」：策→鞭策、道→道理，组不出的往往是采分点。",
            "关键实词 + 特殊句式 + 通顺，三类分各拿一点是一点。"
        ]),
        ExamTip(icon: "music.quarternote.3", title: "诗歌鉴赏 · 死公式", color: .apexStarBlue, points: [
            "手法题只写：术语 + 翻译诗句 + 情感，缺一不可。",
            "核心术语记 8 个：借景抒情、虚实结合、动静结合、用典、比喻、拟人、对比、衬托。",
            "情感要具体（思乡/孤寂/壮志难酬），忌写「感情很复杂」。"
        ]),
        ExamTip(icon: "text.book.closed", title: "文学类 · 6 维度组合", color: .apexLava, points: [
            "任何主观题，从 6 维度任选 3 个组合作答：人物 / 情节 / 环境 / 主旨 / 读者 / 语言。",
            "人物形象＝身份 + 性格(形容词) + 文本依据，成对出现才得分。",
            "句子赏析＝角度(修辞/句式/用词) → 具体分析 → 表达效果/情感。"
        ])
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                Text("考前 / 考中翻一翻，稳住节奏、踩准采分点、不丢冤枉分。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(tips) { tip in tipCard(tip) }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("考场锦囊")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func tipCard(_ tip: ExamTip) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Label(tip.title, systemImage: tip.icon)
                .font(AppFont.cardTitle).foregroundColor(tip.color)
            ForEach(Array(tip.points.enumerated()), id: \.offset) { _, p in
                HStack(alignment: .top, spacing: 6) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.caption).foregroundColor(tip.color.opacity(0.7))
                        .padding(.top, 2)
                    Text(p).font(.subheadline).foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}
