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

    static let all: [ChineseProblem] = junior + charSound + charShape + idiomUse
        + readingInfo + infoReadingExtra + literary + literaryExtra
        + classical + classicalExtra + poetry + poetryExtra + dictation
        + language + languageExtra + composition + comprehensiveExtra + hard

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
    // 直接由「默写星图」64 篇数据(DictationData)生成，确保题型场与图鉴两处一致、全覆盖。
    static let dictation: [ChineseProblem] = DictationData.all.map { dictItem($0) }

    private static func dictItem(_ e: DictationEntry) -> ChineseProblem {
        let pts = e.lines.enumerated().map { idx, line in
            ScoringPoint(id: "dct_\(e.id)_p\(idx+1)", points: 1.0, keyword: line,
                         hint: "是否一字不差写出：\(line)")
        }
        let trickyNote = e.tricky.isEmpty ? "" : "易错字：\(e.tricky.joined(separator: "、"))。"
        return ChineseProblem(
            id: "dct_\(e.id)", stage: .senior, topic: .dictation, kind: .subjective,
            content: "\(e.source) \(e.situation)",
            explanation: "情境默写一字不错。\(trickyNote)",
            nodeId: "n_dictation", weapon: .dictationAssoc,
            insight: ScoringInsight(
                referenceAnswer: e.lines.joined(separator: "，"),
                scoringPoints: pts,
                template: "默写：由情境锁名句，逐字书写，警惕易错字",
                graderNote: "默写有错别字该空不得分；漏字、多字同样扣。\(trickyNote)",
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

    // MARK: 作文 · 主线训练题（审题/结构素材/语言升格）
    // 这些题负责让作文三关在主线可练；作文工坊仍承载完整材料、素材库与升格卡。
    static let composition: [ChineseProblem] = [
        obj("cmp_t01", .senior, .composition, node: "n_comp_topic", weapon: .promptKeyword,
            "材料「工具延伸了人，也可能反向塑造人」的最佳立意是",
            ["科技发展让生活更方便", "善用工具拓展能力，同时警惕被工具异化",
             "工具越先进越好", "人类终将被工具取代"], 1,
            "材料的核心是「人与工具」的双向关系，必须兼顾延伸能力与反向塑造，落到人的主体性。"),
        subj("cmp_t02", .senior, .composition, node: "n_comp_topic", weapon: .promptKeyword,
             "材料：「风可以吹灭蜡烛，也可以助燃篝火。」请提炼一个精准立意。（3 分）",
             "审题先解比喻，再提炼关系，不要只喊「要坚强」。",
             ScoringInsight(
                referenceAnswer: "外部环境/逆境本身并不决定结果，内在力量的强弱才决定一个人被困难压倒，还是借挑战成长。",
                scoringPoints: [
                    ScoringPoint(id: "cmp_t02_p1", points: 1.0, keyword: "风=外部环境/逆境/挑战", hint: "是否解释「风」的比喻义"),
                    ScoringPoint(id: "cmp_t02_p2", points: 1.0, keyword: "蜡烛/篝火=内在力量强弱", hint: "是否解释两类主体的差异"),
                    ScoringPoint(id: "cmp_t02_p3", points: 1.0, keyword: "关系立意", hint: "是否提炼出「内在强大可化挑战为助力」")
                ],
                template: "比喻材料：解喻体 → 找关系 → 提炼价值判断",
                graderNote: "只写「逆境使人成长」还不够，必须答出同一阵风对不同主体产生不同结果。",
                commonTraps: ["只解释材料不立意", "脱离比喻空谈坚强"])),
        obj("cmp_t03", .senior, .composition, node: "n_comp_topic", weapon: .promptKeyword,
            "话题「快与慢」最稳妥的审题方向是",
            ["只批判快节奏生活", "只赞美慢生活", "快以应世，慢以养心，该快则快、该慢则慢", "快慢都无所谓"], 2,
            "关系型作文忌单打一。高分立意要看到两者各自价值，并指出如何统一。"),
        obj("cmp_t04", .senior, .composition, node: "n_comp_topic", weapon: .promptKeyword,
            "材料「一花独放不是春，百花齐放春满园」最适合论证",
            ["个人英雄主义", "多元共生、协同发展", "季节变化", "赏花方法"], 1,
            "先解喻意：「一花/百花」指个体与群体、多元生态，落点是共生共荣。"),
        subj("cmp_t05", .senior, .composition, node: "n_comp_topic", weapon: .promptKeyword,
             "话题「传统与创新」请写出一个不偏题的中心论点。（3 分）",
             "关系型话题要避免只谈保护传统或只谈创新。",
             ScoringInsight(
                referenceAnswer: "守正以立根，创新以开路；传统只有在守住精神内核的同时不断更新表达，才能真正活在当下。",
                scoringPoints: [
                    ScoringPoint(id: "cmp_t05_p1", points: 1.0, keyword: "守正/传统根基", hint: "是否写到守住传统精神内核"),
                    ScoringPoint(id: "cmp_t05_p2", points: 1.0, keyword: "创新/更新表达", hint: "是否写到创新表达或现代转化"),
                    ScoringPoint(id: "cmp_t05_p3", points: 1.0, keyword: "二者统一", hint: "是否点明守正与创新不是对立而是统一")
                ],
                template: "关系型论点：A 的价值 + B 的价值 + 二者如何统一",
                graderNote: "只喊「传承传统文化」缺少创新维度；只谈创新也会丢掉题目另一半。",
                commonTraps: ["只谈一面", "概念边界不清"])),

        obj("cmp_s01", .senior, .composition, node: "n_comp_struct", weapon: .upgradeRubric,
            "下列分论点最适合作为议论文段首句的一项是",
            ["坚持很重要，大家都要坚持", "坚守，是面对诱惑时的不动如山",
             "我觉得坚守真的挺好的", "坚守这个东西不好说"], 1,
            "分论点要短、准、有判断力。B 用「概念+内涵」表达，便于展开论证。"),
        obj("cmp_s02", .senior, .composition, node: "n_comp_struct", weapon: .upgradeRubric,
            "论点「理想要落到实干」最合适的素材是",
            ["苏轼悼亡妻", "袁隆平多年躬耕稻田追逐禾下乘凉梦",
             "李白望月思乡", "王维山水田园诗风"], 1,
            "素材必须服务论点。「梦想+长期实践」最贴合「理想落到实干」。"),
        subj("cmp_s03", .senior, .composition, node: "n_comp_struct", weapon: .upgradeRubric,
             "请为论点「个人价值在于融入时代」设计三个分论点。（6 分）",
             "分论点要并列或递进，句式尽量统一。",
             ScoringInsight(
                referenceAnswer: "①小我融入大我，平凡也能不凡；②时代成就个人，个人也在定义时代；③与时代同频，方能行稳致远。",
                scoringPoints: [
                    ScoringPoint(id: "cmp_s03_p1", points: 2.0, keyword: "小我/大我", hint: "是否写到个人与国家/时代的关系"),
                    ScoringPoint(id: "cmp_s03_p2", points: 2.0, keyword: "时代成就/个人贡献", hint: "是否写到时代与个人的双向成就"),
                    ScoringPoint(id: "cmp_s03_p3", points: 2.0, keyword: "句式统一/可展开", hint: "三个分论点是否清晰、可展开、结构协调")
                ],
                template: "分论点：短判断句 + 并列/递进 + 句式协调",
                graderNote: "分论点不是口号，必须能支撑后文一段论证。",
                commonTraps: ["三点重复", "只有口号没有角度"])),
        obj("cmp_s04", .senior, .composition, node: "n_comp_struct", weapon: .promptKeyword,
            "下列论据使用最规范的一项是",
            ["苏轼很厉害，所以我们要豁达", "苏轼被贬黄州仍写下旷达词章，可见逆境能磨砺心性",
             "苏轼是唐宋八大家之一", "我很喜欢苏轼"], 1,
            "叙例要扣题，析例要回扣论点。B 既有事例又有分析。"),
        obj("cmp_s05", .senior, .composition, node: "n_comp_struct", weapon: .upgradeRubric,
            "议论文主体段最稳的基本结构是",
            ["观点句 → 事例 → 分析回扣 → 小结", "事例 → 事例 → 事例 → 结束",
             "抒情 → 口号 → 抒情", "想到哪里写到哪里"], 0,
            "高考作文主体段要让阅卷人一眼看到观点与论证链条，A 最稳。"),
        obj("cmp_s06", .senior, .composition, node: "n_comp_struct", weapon: .upgradeRubric,
            "材料「根与翼」最适合的三段式结构是",
            ["只写理想远大，不写现实基础", "根的价值 → 翼的价值 → 根与翼如何相成",
             "先写名人故事，再写自己经历", "反复解释根和翼的字面意思"], 1,
            "关系型/比喻型作文要先解两端，再写统一关系。B 的结构能避免只写一边。"),
        subj("cmp_s07", .senior, .composition, node: "n_comp_struct", weapon: .upgradeRubric,
             "请为论点「注意力需要主动守护」设计一个主体段提纲。（4 分）",
             "主体段提纲要有观点句、解释、素材或现象、分析回扣。",
             ScoringInsight(
                referenceAnswer: "示例：观点句：注意力，是人在信息喧嚣中守住自我的能力。解释：海量信息会拓宽视野，也会切碎思考。素材/现象：短视频推送、消息提醒让人不断刷新。分析回扣：只有主动筛选和停顿，注意力才不会被外界牵着走。",
                scoringPoints: [
                    ScoringPoint(id: "cmp_s07_p1", points: 1.0, keyword: "观点句", hint: "是否先写清本段中心判断"),
                    ScoringPoint(id: "cmp_s07_p2", points: 1.0, keyword: "解释注意力/信息喧嚣", hint: "是否解释核心概念关系"),
                    ScoringPoint(id: "cmp_s07_p3", points: 1.0, keyword: "素材或现象", hint: "是否有可支撑观点的现象/素材"),
                    ScoringPoint(id: "cmp_s07_p4", points: 1.0, keyword: "分析回扣", hint: "是否回扣主动守护注意力")
                ],
                template: "主体段：观点句 → 解释句 → 素材句 → 分析回扣",
                graderNote: "只列素材不算提纲完整，关键是能看出论证链。",
                commonTraps: ["只有例子没有观点", "观点和素材脱节"])),

        obj("cmp_u01", .senior, .composition, node: "n_comp_upgrade", weapon: .upgradeRubric,
            "把「理想很重要」升格，最好的一项是",
            ["理想真的特别重要", "理想，是黑夜里的灯，是远航时的帆",
             "理想就是理想", "理想这个词大家都知道"], 1,
            "B 用比喻和整句让抽象概念可感，语言更有文采。"),
        obj("cmp_u02", .senior, .composition, node: "n_comp_upgrade", weapon: .upgradeRubric,
            "把「传统文化需要传承」升格，最好的一项是",
            ["传统文化非常需要我们去传承", "当甲骨文遇见二维码，古老文明正以新姿态活在当下",
             "传统文化就是以前的文化", "我们要好好保护传统文化"], 1,
            "B 用古今意象碰撞呈现「传承+创新」，比口号更鲜活。"),
        subj("cmp_u03", .senior, .composition, node: "n_comp_upgrade", weapon: .upgradeRubric,
             "请把句子「坚持能让人成功」升格为有文采的观点句，并说明升格理由。（4 分）",
             "语言升格要保留原意，同时让表达更凝练、更有画面。",
             ScoringInsight(
                referenceAnswer: "示例：坚持，是在漫长暗夜里仍不熄灭的一束光。理由：用比喻化抽象为具体，突出坚持的方向感与支撑力。",
                scoringPoints: [
                    ScoringPoint(id: "cmp_u03_p1", points: 1.5, keyword: "保留坚持促成成功/前行", hint: "升格句是否保留原句核心意思"),
                    ScoringPoint(id: "cmp_u03_p2", points: 1.5, keyword: "比喻/整句/画面感", hint: "是否使用比喻、整句或有画面感的表达"),
                    ScoringPoint(id: "cmp_u03_p3", points: 1.0, keyword: "说明升格理由", hint: "是否解释为什么更好")
                ],
                template: "语言升格：保原意 → 加画面/修辞 → 说明效果",
                graderNote: "升格不是堆华丽词，先要准确，再追求文采。",
                commonTraps: ["原意跑偏", "只华丽不清楚"])),
        obj("cmp_u04", .senior, .composition, node: "n_comp_upgrade", weapon: .upgradeRubric,
            "下列结尾最有回扣和升华意识的一项是",
            ["所以我们要努力，加油", "愿我们在时代风浪中守住本心，也把微光投向更远的人间",
             "我的作文写完了", "总之这件事很重要"], 1,
            "结尾要回扣中心并适度升华。B 兼具画面、价值与余味。"),
        subj("cmp_u05", .senior, .composition, node: "n_comp_upgrade", weapon: .upgradeRubric,
             "请把「我们要保护环境」升格为更有思辨性的论点。（3 分）",
             "避免空喊环保口号，要写出人与自然、发展与生态的关系。",
             ScoringInsight(
                referenceAnswer: "生态与发展并非对立；守护绿水青山，本身就是创造可持续的金山银山。",
                scoringPoints: [
                    ScoringPoint(id: "cmp_u05_p1", points: 1.0, keyword: "生态/环境保护", hint: "是否保留环保核心"),
                    ScoringPoint(id: "cmp_u05_p2", points: 1.0, keyword: "发展/可持续", hint: "是否写到发展或可持续价值"),
                    ScoringPoint(id: "cmp_u05_p3", points: 1.0, keyword: "关系/思辨", hint: "是否点明生态与发展并非简单对立")
                ],
                template: "思辨升格：口号 → 关系判断 → 价值落点",
                graderNote: "高分表达要从「该不该」推进到「二者是什么关系」。",
                commonTraps: ["只喊口号", "没有关系判断"])),
        subj("cmp_u06", .senior, .composition, node: "n_comp_upgrade", weapon: .upgradeRubric,
             "请把「竞争和合作都很重要」升格为更有文采和思辨的观点句。（3 分）",
             "升格要同时保留竞争、合作，并写出二者不同价值。",
             ScoringInsight(
                referenceAnswer: "示例：竞争让人看见高度，合作让人抵达远方；在相竞而上的砥砺中，也在相携而行的协作中，个体才能真正成长。",
                scoringPoints: [
                    ScoringPoint(id: "cmp_u06_p1", points: 1.0, keyword: "竞争", hint: "是否保留竞争的价值"),
                    ScoringPoint(id: "cmp_u06_p2", points: 1.0, keyword: "合作", hint: "是否保留合作的价值"),
                    ScoringPoint(id: "cmp_u06_p3", points: 1.0, keyword: "关系/文采", hint: "是否写出二者关系并有凝练表达")
                ],
                template: "二元升格：A 让……，B 让……；二者共同……",
                graderNote: "只说都重要不够，要写出各自功能和统一方向。",
                commonTraps: ["只写竞争", "只写合作", "空喊重要"]))
    ]
}
