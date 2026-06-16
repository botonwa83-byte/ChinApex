import Foundation

// MARK: - 登科之路：15 关主线（order 由数组位置自动赋值）

enum MainLineData {

    static let nodes: [LearningNode] = assignOrder([
        // 1 初中
        node("n_charbasics", .junior, .charBasics, "字词根基 · 字音字形成语",
             "据义辨形，错别字与成语误用一网打尽",
             kps: [kp("kp_cb", "据义辨形", "先弄清字义再判字形；成语对错先看语境(褒贬/对象/轻重)。", pitfall: "凭语感选，忽略字义")],
             problems: ["cb_001", "cb_002", "cb_003"], weapon: .charDistinguish),
        // 2 初中
        node("n_basedictation", .junior, .baseDictation, "古诗文起步 · 基础默写",
             "从初中名句起步，养成逐字书写的习惯",
             kps: [kp("kp_bd", "情境联想", "抓提示里的意象与情感关键词，锁定对应名句。")],
             problems: [], weapon: .dictationAssoc),
        // 3 高中
        node("n_inforeading", .senior, .infoReading, "信息类阅读 · 筛选与逻辑",
             "回原文定位比对，识破偷换与以偏概全",
             kps: [kp("kp_ir", "定位比对", "选项逐句回原文找依据，警惕扩大范围/混淆时态。")],
             problems: ["ir_001", "ir_002"], weapon: .infoLocate),
        // 4 高中（Boss：人物形象透视）
        node("n_literary", .senior, .literaryReading, "文学类阅读 · 小说",
             "人物形象 = 身份 + 性格(形容词) + 文本依据",
             kps: [kp("kp_lr", "形象提取", "身份概括→性格特征+依据，成对出现才稳拿分。", pitfall: "堆形容词无依据")],
             problems: ["lr_001", "lr_002"], weapon: .characterExtract, boss: "lr_001"),
        // 5 高中
        node("n_literary_prose", .senior, .literaryReading, "文学类阅读 · 散文",
             "句子赏析三角度：修辞/句式/用词 → 分析 → 效果",
             kps: [kp("kp_lp", "句子赏析", "先定角度，再具体分析，最后落到表达效果/情感。")],
             problems: [], weapon: .sentenceTriple),
        // 6 高中（Boss：翻译采分点）
        node("n_classical", .senior, .classical, "文言文 · 实词虚词句式",
             "逐字对译：留删补换调，字字落实",
             kps: [kp("kp_cl", "文言对译", "关键实词+句式+通顺各为采分点，逐点落实。", pitfall: "意译过头丢关键词")],
             problems: ["cl_001", "cl_002"], weapon: .classicalDecode, boss: "cl_002"),
        // 7 高中
        node("n_classical_sum", .senior, .classical, "文言文 · 翻译与概括",
             "归纳概括分条作答，覆盖不同层面",
             kps: [kp("kp_cs", "概括归纳", "按点作答，每条= 一个层面的要点。")],
             problems: [], weapon: .scoringPointHit),
        // 8 高中（Boss：情感题透视）
        node("n_poetry", .senior, .poetry, "古诗鉴赏 · 情感与手法",
             "情感题模板：手法→结合诗句→效果→情感",
             kps: [kp("kp_po", "情感术语", "术语是采分点；情感要具体，忌『感情复杂』。", pitfall: "情感笼统无术语")],
             problems: ["po_001", "po_002"], weapon: .emotionTemplate, boss: "po_001"),
        // 9 高中
        node("n_dictation", .senior, .dictation, "名篇默写 · 64 篇情境",
             "由情境锁名句，一字不差",
             kps: [kp("kp_dc", "情境默写", "抓情境关键词锁句，警惕易错字。")],
             problems: ["dc_001", "dc_002", "dc_003"], weapon: .dictationAssoc),
        // 10 高中
        node("n_language", .senior, .language, "语言文字运用 · 成语病句衔接",
             "病句六大类型 + 关联词搭配 + 语段衔接",
             kps: [kp("kp_la", "病句类型", "成分残缺/搭配不当/两面一面/否定不当…逐类排查。")],
             problems: ["la_001", "la_002", "la_003"], weapon: nil),
        // 11 高中
        node("n_language2", .senior, .language, "语用 · 补写与修辞效果",
             "补写看话题一致与照应；修辞答效果",
             kps: [kp("kp_la2", "语段补写", "保持陈述对象一致，前后照应、句式协调。")],
             problems: [], weapon: nil),
        // 12 高中
        node("n_comp_topic", .senior, .composition, "作文 · 审题立意",
             "抓关键词审题，圈出核心概念与限制",
             kps: [kp("kp_ct", "审题立意", "圈材料关键词→提炼核心概念→对照参考立意与跑题红线。", pitfall: "脱离材料另起炉灶")],
             problems: [], weapon: .promptKeyword),
        // 13 高中
        node("n_comp_struct", .senior, .composition, "作文 · 结构与素材",
             "议论文结构骨架 + 素材一材多用",
             kps: [kp("kp_cm", "结构素材", "并列/递进/驳论骨架；素材标注可论证的多个话题。")],
             problems: [], weapon: nil),
        // 14 高中
        node("n_comp_upgrade", .senior, .composition, "作文 · 语言升格",
             "对照升格量表，找内容/表达/发展的差距",
             kps: [kp("kp_cu", "升格量表", "三维度勾选估分，对照范文亮点定位差距。")],
             problems: [], weapon: .upgradeRubric),
        // 15 冲刺
        node("n_comprehensive", .sprint, .comprehensive, "全卷压轴 · 采分点综合",
             "把采分点意识贯穿全卷",
             kps: [kp("kp_cp", "综合踩点", "各题型综合训练，稳定拿到每一处采分点。")],
             problems: [], weapon: .multiAngle)
    ])

    static func node(id: String) -> LearningNode? { nodes.first { $0.id == id } }

    // MARK: 工厂

    private static func kp(_ id: String, _ title: String, _ detail: String, pitfall: String? = nil) -> KnowledgePoint {
        KnowledgePoint(id: id, title: title, detail: detail, pitfall: pitfall)
    }

    private static func node(_ id: String, _ stage: Stage, _ topic: ChineseTopic,
                             _ title: String, _ tagline: String,
                             kps: [KnowledgePoint], problems: [String],
                             weapon: ChineseWeapon?, boss: String? = nil) -> LearningNode {
        LearningNode(id: id, order: 0, stage: stage, topic: topic, title: title, tagline: tagline,
                     knowledgePoints: kps, problemIds: problems, bossCaseId: boss, weaponUnlocked: weapon)
    }

    private static func assignOrder(_ list: [LearningNode]) -> [LearningNode] {
        list.enumerated().map { idx, n in
            var copy = n; copy.order = idx + 1; return copy
        }
    }
}
