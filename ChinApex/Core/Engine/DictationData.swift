import Foundation

// MARK: - 默写星图数据（情境默写；P7 补齐 64 篇）

enum DictationData {
    static let all: [DictationEntry] = [
        DictationEntry(id: "ds_quanxue", source: "《劝学》",
                       situation: "荀子用借助车马、舟楫的比喻，说明君子善于借助外物：",
                       lines: ["假舆马者，非利足也", "而致千里"],
                       tricky: ["舆", "致"]),
        DictationEntry(id: "ds_shishuo", source: "《师说》",
                       situation: "韩愈指出从师学习的原因，强调人非生而知之：",
                       lines: ["人非生而知之者", "孰能无惑"],
                       tricky: ["孰"]),
        DictationEntry(id: "ds_chushi", source: "《出师表》",
                       situation: "诸葛亮自述早年身份与志趣的句子是：",
                       lines: ["臣本布衣", "躬耕于南阳"],
                       tricky: ["躬"]),
        DictationEntry(id: "ds_denggao", source: "《登高》",
                       situation: "杜甫写漂泊之久与多病之苦、把个人身世推向极致的名句：",
                       lines: ["万里悲秋常作客", "百年多病独登台"],
                       tricky: ["作"]),
        DictationEntry(id: "ds_pipa", source: "《琵琶行》",
                       situation: "白居易以「同病相怜」概括与琵琶女共鸣的千古名句：",
                       lines: ["同是天涯沦落人", "相逢何必曾相识"],
                       tricky: ["沦"]),
        DictationEntry(id: "ds_niannu", source: "《念奴娇·赤壁怀古》",
                       situation: "苏轼以江水起兴、引出对英雄人物追慕的开篇句：",
                       lines: ["大江东去", "浪淘尽，千古风流人物"],
                       tricky: ["淘"])
    ]
}
