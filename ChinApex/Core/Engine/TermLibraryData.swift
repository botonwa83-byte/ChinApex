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
            example: "策之不以其道→驱使它，不按照正确的方法。")
    ]
}
