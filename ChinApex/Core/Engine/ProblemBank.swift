import Foundation

// MARK: - 题库（P1 样例，覆盖免费档节点；P7 全覆盖扩充）
// 客观题自动判对错；主观题走「采分点自评」(insight)。

enum ProblemBank {

    // 工厂：客观题
    private static func obj(_ id: String, _ stage: Stage, _ topic: ChineseTopic,
                            node: String, weapon: ChineseWeapon?,
                            _ content: String, _ options: [String], _ ans: Int, _ exp: String) -> ChineseProblem {
        ChineseProblem(id: id, stage: stage, topic: topic, kind: .objective,
                       content: content, options: options, answerIndex: ans,
                       explanation: exp, nodeId: node, weapon: weapon)
    }

    // 工厂：主观题（采分点自评）
    private static func subj(_ id: String, _ stage: Stage, _ topic: ChineseTopic,
                             node: String, weapon: ChineseWeapon?,
                             _ content: String, _ exp: String, _ insight: ScoringInsight) -> ChineseProblem {
        ChineseProblem(id: id, stage: stage, topic: topic, kind: .subjective,
                       content: content, explanation: exp, nodeId: node,
                       weapon: weapon, insight: insight)
    }

    static let all: [ChineseProblem] = junior + readingInfo + literary + classical + poetry + dictation + language

    // MARK: 初中 · 字音字形成语
    static let junior: [ChineseProblem] = [
        obj("cb_001", .junior, .charBasics, node: "n_charbasics", weapon: .charDistinguish,
            "下列词语中没有错别字的一项是",
            ["再接再励", "走投无路", "一愁莫展", "迫不急待"], 1,
            "B 正确。A 应为「再接再厉」(厉：磨快)；C 应为「一筹莫展」(筹：计策)；D 应为「迫不及待」(及：赶上)。据义辨形是关键。"),
        obj("cb_002", .junior, .charBasics, node: "n_charbasics", weapon: .charDistinguish,
            "下列加点字注音全部正确的一项是",
            ["发酵 xiào", "潜力 qián", "档案 dàng", "B 和 C 都对"], 3,
            "「发酵」读 jiào，「潜」读 qián，「档」读 dàng。故 B、C 正确。"),
        obj("cb_003", .junior, .charBasics, node: "n_charbasics", weapon: .idiomContext,
            "依次填入横线最恰当的一项是：他做事一向______，从不拖泥带水。",
            ["雷厉风行", "处心积虑", "蔚然成风", "口若悬河"], 0,
            "「雷厉风行」形容行动迅速果断，与「从不拖泥带水」语境一致。其余或含贬义或对象不符——成语对错先看语境。")
    ]

    // MARK: 信息类阅读
    static let readingInfo: [ChineseProblem] = [
        obj("ir_001", .senior, .infoReading, node: "n_inforeading", weapon: .infoLocate,
            "下列对材料相关内容的理解，不正确的一项是（信息比对题）",
            ["选项偷换了原文的范围（把「部分」说成「全部」）",
             "选项与原文一致",
             "选项是原文的合理概括",
             "选项有原文依据"], 0,
            "信息题陷阱高发于「以偏概全/偷换概念/混淆时态」。把选项逐句回原文定位比对，发现把范围扩大即为错项。"),
        subj("ir_002", .senior, .infoReading, node: "n_inforeading", weapon: .scoringPointHit,
            "请结合材料，简要概括「数字阅读」对传统阅读的影响。（4 分）",
            "概括题按点给分，需分条、覆盖材料的不同层面。",
            ScoringInsight(
                referenceAnswer: "①拓宽了阅读的渠道与便捷性，碎片化时间得以利用；②改变了阅读习惯，深度阅读受到一定冲击；③推动出版与传播形态的变革。",
                scoringPoints: [
                    ScoringPoint(id: "ir_002_p1", points: 1.5, keyword: "渠道便捷/碎片化利用", hint: "是否答到「更便捷、利用碎片时间」这一层"),
                    ScoringPoint(id: "ir_002_p2", points: 1.5, keyword: "深度阅读受冲击", hint: "是否答到对阅读习惯/深度阅读的负面影响"),
                    ScoringPoint(id: "ir_002_p3", points: 1.0, keyword: "出版传播变革", hint: "是否答到对行业/传播形态的改变")
                ],
                template: "概括题：分条作答，每条= 一个层面的要点(动词+对象)",
                graderNote: "阅卷按点给分，写成一大段不分条容易漏点、且不便采分；只答一个角度最多 1.5 分。",
                commonTraps: ["只答好处不答冲击", "照抄原文整句不概括"]))
    ]

    // MARK: 文学类阅读
    static let literary: [ChineseProblem] = [
        subj("lr_001", .senior, .literaryReading, node: "n_literary", weapon: .characterExtract,
            "结合全文，简要分析小说中「老张」这一人物形象。（6 分）",
            "人物形象题 = 身份概括 + 性格特征(形容词) + 文本依据，分点作答。",
            ScoringInsight(
                referenceAnswer: "①身份：一位坚守乡村几十年的老教师；②勤恳敬业、甘于奉献——几十年如一日守着山村小学(文本依据)；③朴实倔强——面对调离机会仍选择留下(文本依据)。",
                scoringPoints: [
                    ScoringPoint(id: "lr_001_p1", points: 1.0, keyword: "身份概括", term: "概括身份", hint: "是否点明人物身份(老教师/乡村坚守者)"),
                    ScoringPoint(id: "lr_001_p2", points: 2.5, keyword: "性格特征1+依据", term: "性格形容词", hint: "是否给出「敬业奉献」类形容词并配文本依据"),
                    ScoringPoint(id: "lr_001_p3", points: 2.5, keyword: "性格特征2+依据", hint: "是否给出第二个性格特征并配文本依据")
                ],
                template: "人物形象：①身份概括 → ②性格特征(形容词)+文本依据 → ③(再来一条)",
                graderNote: "只写形容词不结合文本不给满分；要『特征+依据』成对出现才稳拿分。",
                commonTraps: ["堆形容词无依据", "复述情节当分析"])),
        obj("lr_002", .senior, .literaryReading, node: "n_literary", weapon: .sentenceTriple,
            "对文中画线句的赏析，最恰当的一项是",
            ["仅指出用了比喻，未分析效果",
             "从修辞+具体分析+表达效果三方面赏析到位",
             "只复述句子意思",
             "脱离文本主观发挥"], 1,
            "句子赏析要『角度(修辞/句式/用词)→具体分析→效果/情感』三步到位，只点修辞不分析效果不得满分。")
    ]

    // MARK: 文言文
    static let classical: [ChineseProblem] = [
        obj("cl_001", .senior, .classical, node: "n_classical", weapon: .classicalDecode,
            "下列句中加点词解释不正确的一项是",
            ["「策」之不以其道：鞭打", "食马者不知其能千里而「食」也：喂养",
             "「或」尽粟一石：或许", "「执」策而临之：拿着"], 2,
            "「或」在此为『有时』，非『或许』。文言实词重在结合语境，一词多义需逐句落实。"),
        subj("cl_002", .senior, .classical, node: "n_classical", weapon: .classicalDecode,
            "把文中画线句译成现代汉语：「策之不以其道，食之不能尽其材。」（4 分）",
            "翻译按采分点给分：关键实词、句式、通顺各占分。",
            ScoringInsight(
                referenceAnswer: "驱使它，不按照(驱使千里马的)正确方法；喂养它，又不能让它充分发挥才能。",
                scoringPoints: [
                    ScoringPoint(id: "cl_002_p1", points: 1.0, keyword: "策(驱使/鞭策)", term: "关键实词", hint: "「策」是否译为驱使/鞭策"),
                    ScoringPoint(id: "cl_002_p2", points: 1.0, keyword: "道(正确方法)", hint: "「道」是否译为(正确的)方法"),
                    ScoringPoint(id: "cl_002_p3", points: 1.0, keyword: "尽其材(发挥才能)", hint: "「尽其材」是否译为充分发挥才能"),
                    ScoringPoint(id: "cl_002_p4", points: 1.0, keyword: "语句通顺", hint: "整句是否通顺、补出省略成分")
                ],
                template: "文言翻译：留删补换调 → 字字落实关键词 → 再调整通顺",
                graderNote: "关键实词漏译或错译直接扣该点；句子通顺是独立采分点，别因关键词全对就忽视语序。",
                commonTraps: ["关键实词意译过头", "丢省略成分导致不通"]))
    ]

    // MARK: 古诗鉴赏
    static let poetry: [ChineseProblem] = [
        subj("po_001", .senior, .poetry, node: "n_poetry", weapon: .emotionTemplate,
            "这首诗的尾联抒发了诗人怎样的思想感情？请简要分析。（6 分）",
            "情感题模板：手法(术语)→结合诗句→表达效果→抒发的情感。",
            ScoringInsight(
                referenceAnswer: "①借景抒情/以景结情(手法)：尾联以孤舟远影之景收束；②结合诗句：写友人乘舟渐远、江水空流；③抒发了与友人离别的不舍与孤寂之情。",
                scoringPoints: [
                    ScoringPoint(id: "po_001_p1", points: 2.0, keyword: "手法术语", term: "借景抒情/以景结情", hint: "是否点明手法术语(借景抒情等)"),
                    ScoringPoint(id: "po_001_p2", points: 2.0, keyword: "结合诗句分析", hint: "是否结合尾联具体诗句展开"),
                    ScoringPoint(id: "po_001_p3", points: 2.0, keyword: "情感落点", hint: "是否答出『离别不舍/孤寂』等具体情感")
                ],
                template: "诗歌情感：手法(术语) → 结合诗句 → 表达效果 → 抒发情感",
                graderNote: "只写『表达了思念之情』而无手法、无诗句支撑，最多得情感那 2 分。术语是采分点。",
                commonTraps: ["情感笼统(只说『感情复杂』)", "无手法术语"])),
        obj("po_002", .senior, .poetry, node: "n_poetry", weapon: .emotionTemplate,
            "下列对这首诗的理解和赏析，不正确的一项是",
            ["对意象的解读符合诗意", "对手法的判断准确",
             "把『以乐景写哀情』误读为单纯写乐", "对情感基调把握正确"], 2,
            "诗歌选择题常在『手法误判/情感错位』设错。『以乐景衬哀情』被读成写欢乐，即为错项。")
    ]

    // MARK: 名篇默写（情境默写，按主观采分点：一句一点，一字不错）
    static let dictation: [ChineseProblem] = [
        dictItem("dc_001", "《劝学》中，荀子用『_____，_____』强调借助外物的重要性。",
                 ["假舆马者，非利足也", "而致千里"]),
        dictItem("dc_002", "《出师表》中诸葛亮自述身份的句子是『_____，_____』。",
                 ["臣本布衣", "躬耕于南阳"]),
        dictItem("dc_003", "《登高》中道出诗人漂泊与多病的名句是『_____，_____』。",
                 ["万里悲秋常作客", "百年多病独登台"])
    ]

    private static func dictItem(_ id: String, _ situation: String, _ lines: [String]) -> ChineseProblem {
        let pts = lines.enumerated().map { idx, line in
            ScoringPoint(id: "\(id)_p\(idx+1)", points: 1.0, keyword: line,
                         hint: "是否一字不差写出：\(line)")
        }
        return ChineseProblem(
            id: id, stage: .senior, topic: .dictation, kind: .subjective,
            content: situation,
            explanation: "情境默写一字不错，注意易错字。",
            nodeId: "n_dictation", weapon: .dictationAssoc,
            insight: ScoringInsight(
                referenceAnswer: lines.joined(separator: "，"),
                scoringPoints: pts,
                template: "默写：由情境锁名句，逐字书写，警惕易错字",
                graderNote: "默写有错别字该空不得分；漏字、多字同样扣。",
                commonTraps: ["写错易错字", "情境对应错句"]))
    }

    // MARK: 语言文字运用
    static let language: [ChineseProblem] = [
        obj("la_001", .senior, .language, node: "n_language", weapon: nil,
            "下列各句中，没有语病的一项是",
            ["通过这次活动，使我深受教育", "能否成功取决于是否努力",
             "他是全班同学中学习最好的之一", "我们要避免类似事故不再发生"], 1,
            "A 滥用介词致主语残缺；C『最好的之一』矛盾；D『避免…不再』否定不当。B 正确(两面对两面)。"),
        obj("la_002", .senior, .language, node: "n_language", weapon: nil,
            "依次填入横线处的词语，最恰当的一项是",
            ["即使／但", "尽管／却", "既然／就", "无论／都"], 1,
            "前后为转折关系，『尽管…却…』最恰当。关联词搭配要前后呼应。"),
        obj("la_003", .senior, .language, node: "n_language", weapon: nil,
            "下列句子衔接最恰当的一项是（语段补写）",
            ["话题不一致，主语跳脱", "前后照应、话题连贯、句式协调",
             "时间顺序颠倒", "指代不明"], 1,
            "补写/衔接看『话题一致、前后照应、句式协调』。保持陈述对象一致是关键。")
    ]
}
