import Foundation

// MARK: - 作文工坊数据（审题/立意/范文/升格量表）

enum CompositionData {
    static let standardRubric: [RubricItem] = [
        RubricItem(id: "rb_content", dimension: "内容", descriptor: "立意切题、中心突出、材料丰富", maxScore: 20),
        RubricItem(id: "rb_express", dimension: "表达", descriptor: "结构严谨、语言流畅、文体规范", maxScore: 20),
        RubricItem(id: "rb_develop", dimension: "发展", descriptor: "深刻、丰富、有文采、有创新", maxScore: 20)
    ]

    static let all: [CompositionPrompt] = [
        CompositionPrompt(
            id: "cmp_tools",
            type: "材料作文",
            material: "有人说，工具延伸了人的能力；也有人担心，人会被工具反向塑造。对此，你有怎样的思考？请写一篇文章。",
            interpretKeys: ["核心概念：人与工具的关系", "限制：要有思辨(延伸 vs 被塑造)", "落点：当下/科技时代"],
            validAngles: [
                "工具是人的延伸，善用者拓展自我边界",
                "警惕工具异化：人不应沦为工具的附庸",
                "辩证看：以人为主体驾驭工具，方得自由"
            ],
            offTopicRedlines: ["只谈科技进步不谈『人与工具关系』", "通篇举例无思辨"],
            rubric: standardRubric,
            models: [
                ModelEssay(id: "me_tools_1", title: "执器者，亦养心", level: "一类",
                           excerpt: "工具是手的延长，更是心的镜子。当我们以工具丈量世界，也要以本心丈量工具——莫让算法替我们思考，莫让便捷替我们感受。",
                           highlights: ["开篇立辩证之论", "比喻贴切(镜子)", "落到『本心』有深度"])
            ]),
        CompositionPrompt(
            id: "cmp_fast_slow",
            type: "材料作文",
            material: "时代崇尚『快』，但总有人选择『慢』。快与慢之间，藏着怎样的人生智慧？",
            interpretKeys: ["核心：快与慢的辩证", "限制：要落到『人生智慧/价值选择』"],
            validAngles: ["快以应世，慢以养心", "该快则快、该慢则慢，贵在自主", "警惕盲目求快丢了根本"],
            offTopicRedlines: ["只赞慢或只赞快，无辩证", "脱离『人生智慧』空谈效率"],
            rubric: standardRubric,
            models: [
                ModelEssay(id: "me_fs_1", title: "慢处见真章", level: "满分",
                           excerpt: "快是能力，慢是定力。真正的高手，懂得在奔涌的时代里，为自己留一段可以慢下来的河床。",
                           highlights: ["对举句式有力", "『河床』意象新颖", "辩证不偏废"])
            ])
    ]
}
