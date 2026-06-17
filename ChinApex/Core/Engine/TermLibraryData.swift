import Foundation

// MARK: - 术语模板剧本库（语文的「公式」）

enum TermLibraryData {
    static let all: [AnswerTemplate] = [
        AnswerTemplate(
            id: "tpl_emotion", category: "诗歌情感题", weapon: .emotionTemplate,
            signal: "问「抒发了怎样的思想感情」「情感是如何表达的」",
            structure: ["点手法(术语)", "结合诗句具体分析", "指出表达效果", "落到具体情感"],
            terms: [
                TermEntry(term: "借景抒情", meaning: "借描写景物来抒发情感"),
                TermEntry(term: "以景结情", meaning: "结尾以景物收束，含蓄余韵"),
                TermEntry(term: "直抒胸臆", meaning: "直接抒发内心情感"),
                TermEntry(term: "用典", meaning: "借历史/典故含蓄表意")
            ],
            example: "尾联以景结情，借孤舟远影写离别的不舍与孤寂。"),
        AnswerTemplate(
            id: "tpl_sentence", category: "句子赏析", weapon: .sentenceTriple,
            signal: "问「赏析画线句」「这句话好在哪里」",
            structure: ["定角度(修辞/句式/用词)", "结合内容具体分析", "点出表达效果/情感"],
            terms: [
                TermEntry(term: "比喻", meaning: "化抽象为具体，生动形象"),
                TermEntry(term: "拟人", meaning: "赋予物以人的情态，亲切传神"),
                TermEntry(term: "排比", meaning: "增强语势，层层递进"),
                TermEntry(term: "叠词", meaning: "音韵和谐，强化情态")
            ],
            example: "运用比喻，把……比作……，生动写出……，表达了……之情。"),
        AnswerTemplate(
            id: "tpl_character", category: "人物形象", weapon: .characterExtract,
            signal: "问「分析人物形象」「这是一个怎样的人」",
            structure: ["概括身份", "性格特征(形容词)+文本依据", "(再来一条特征+依据)"],
            terms: [
                TermEntry(term: "正面描写", meaning: "外貌/语言/动作/心理直接刻画"),
                TermEntry(term: "侧面烘托", meaning: "借他人/环境衬托人物"),
                TermEntry(term: "细节描写", meaning: "以小见大，凸显性格")
            ],
            example: "他是一位……(身份)；勤恳敬业——(文本依据)；朴实倔强——(文本依据)。"),
        AnswerTemplate(
            id: "tpl_summary", category: "概括归纳", weapon: .scoringPointHit,
            signal: "问「概括原因/影响/特点」，分值多为偶数(按点)",
            structure: ["分条作答", "每条= 动词+对象的要点", "覆盖材料不同层面"],
            terms: [
                TermEntry(term: "分点作答", meaning: "①②③分条，便于采分"),
                TermEntry(term: "层面齐全", meaning: "正反/多角度覆盖，避免漏点")
            ],
            example: "①拓宽渠道；②冲击深度阅读；③推动行业变革。"),
        AnswerTemplate(
            id: "tpl_classical", category: "文言翻译", weapon: .classicalDecode,
            signal: "翻译画线句，按关键实词+句式+通顺采分",
            structure: ["留(专名)删(虚词)补(省略)换(古今)调(语序)", "字字落实关键词", "调整通顺"],
            terms: [
                TermEntry(term: "古今异义", meaning: "古义与今义不同，需按古义"),
                TermEntry(term: "词类活用", meaning: "名作动/使动/意动等"),
                TermEntry(term: "省略句", meaning: "补出省略的主语/宾语")
            ],
            example: "策之不以其道→驱使它，不按照正确的方法。"),
        AnswerTemplate(
            id: "tpl_segfunc", category: "句段作用", weapon: .sentenceTriple,
            signal: "问「某句/某段有什么作用」「这样写有什么好处」",
            structure: ["结构上(承上启下/铺垫/照应/线索)", "内容上(写了什么/突出什么)", "情感主题(烘托/深化)"],
            terms: [
                TermEntry(term: "承上启下", meaning: "过渡，前后勾连"),
                TermEntry(term: "铺垫", meaning: "为下文作准备、蓄势"),
                TermEntry(term: "首尾呼应", meaning: "照应开头，结构圆合"),
                TermEntry(term: "以景结情", meaning: "结尾写景，含蓄收束"),
                TermEntry(term: "埋下伏笔", meaning: "前伏后应，隐而不露")
            ],
            example: "结构上承上启下，引出下文回忆；内容上交代背景；为人物命运作铺垫。"),
        AnswerTemplate(
            id: "tpl_title", category: "标题作用", weapon: .characterExtract,
            signal: "问「以……为题有什么好处」「标题的含义/作用」",
            structure: ["表层义+深层义(双关/象征)", "线索作用(贯穿全文)", "概括内容+点明主旨", "新颖吸引读者"],
            terms: [
                TermEntry(term: "线索", meaning: "贯穿全文、串联情节的脉络"),
                TermEntry(term: "一语双关", meaning: "表里两层，言此意彼"),
                TermEntry(term: "象征", meaning: "以具体物象寄寓抽象意蕴")
            ],
            example: "「灯」既指实物，又象征希望；是贯穿全文的线索，并点明温暖与传承的主题。"),
        AnswerTemplate(
            id: "tpl_explore", category: "探究题", weapon: .multiAngle,
            signal: "问「谈谈你的看法」「请探究……的意蕴」(开放性)",
            structure: ["亮明观点", "文本依据(扣人物/情节)", "主旨/现实角度再分析", "分点、自圆其说"],
            terms: [
                TermEntry(term: "多角度", meaning: "文本+主旨+现实，立体作答"),
                TermEntry(term: "由实到虚", meaning: "从实指层层揭示象征义"),
                TermEntry(term: "言之有据", meaning: "观点须紧扣文本，不空谈")
            ],
            example: "我认为……(观点)；从人物看……；从主旨看……；联系现实……。"),
        AnswerTemplate(
            id: "tpl_poetic_skill", category: "诗歌表现手法", weapon: .emotionTemplate,
            signal: "问「运用了什么表现手法/技巧」「如何写景抒情」",
            structure: ["指出手法(术语)", "结合诗句分析", "点出表达效果与情感"],
            terms: [
                TermEntry(term: "虚实结合", meaning: "实景与想象/回忆交织"),
                TermEntry(term: "动静结合", meaning: "以动衬静或动静相生"),
                TermEntry(term: "以乐景写哀情", meaning: "乐景反衬，倍增其哀"),
                TermEntry(term: "托物言志", meaning: "借物象寄托志向情怀"),
                TermEntry(term: "对比衬托", meaning: "正衬/反衬突出主体")
            ],
            example: "运用虚实结合，上句实写眼前，下句想象别后，拓展意境，深化思念。"),
        AnswerTemplate(
            id: "tpl_inforead", category: "信息比对", weapon: .infoLocate,
            signal: "信息类选择题「不正确的一项」",
            structure: ["选项回原文定位", "比对范围/程度/时态/因果", "揪出设错点"],
            terms: [
                TermEntry(term: "以偏概全", meaning: "把部分说成全部，扩大范围"),
                TermEntry(term: "偷换概念", meaning: "暗中替换对象或概念"),
                TermEntry(term: "混淆时态", meaning: "已然/未然、将然互换"),
                TermEntry(term: "无中生有", meaning: "原文没有，凭空添加"),
                TermEntry(term: "强加因果", meaning: "本无因果，硬说有因果")
            ],
            example: "选项把原文「部分」改为「所有」，属以偏概全，故为错项。"),
        AnswerTemplate(
            id: "tpl_bingju", category: "病句类型", weapon: .scoringPointHit,
            signal: "辨析、修改病句",
            structure: ["先看主干(主谓宾是否残缺/搭配)", "再查枝叶(语序/搭配)", "辨逻辑(两面/否定/前后)"],
            terms: [
                TermEntry(term: "成分残缺", meaning: "缺主语/宾语中心语等"),
                TermEntry(term: "搭配不当", meaning: "主谓/动宾/修饰语不搭"),
                TermEntry(term: "语序不当", meaning: "并列、修饰语顺序颠倒"),
                TermEntry(term: "句式杂糅", meaning: "两种说法硬糅在一起"),
                TermEntry(term: "两面对一面", meaning: "「能否」对「是」不照应"),
                TermEntry(term: "否定不当", meaning: "「防止…不」等多重否定致反")
            ],
            example: "「通过…使…」主语残缺，删去「通过」或「使」其一即可。"),
        AnswerTemplate(
            id: "tpl_compose", category: "作文升格", weapon: .upgradeRubric,
            signal: "写作时如何把零件写得更出彩",
            structure: ["审题:抓核心概念关系", "分论点:判断句、并列/递进", "论据:叙例扣词+析例回扣", "语言:化用+比喻+整句"],
            terms: [
                TermEntry(term: "辩证立意", meaning: "正反兼顾、揭示关系"),
                TermEntry(term: "叙议结合", meaning: "举例后回扣论点分析"),
                TermEntry(term: "一材多用", meaning: "同一素材多角度论证"),
                TermEntry(term: "整句出彩", meaning: "对偶/排比增强文采气势")
            ],
            example: "苏轼贬谪(叙例扣『逆境』)→困厄是磨刀石(析例回扣论点)。")
    ]
}
