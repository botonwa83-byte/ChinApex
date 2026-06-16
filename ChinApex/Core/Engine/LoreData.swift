import Foundation

// MARK: - 语文巨人 + 诗心文胆档案馆（情感钩子，篇末钩回考点）

enum LoreData {
    static let giants: [Giant] = [
        Giant(id: "g_qu", name: "屈原", era: "战国", title: "辞赋之祖",
              intro: "以《离骚》开创楚辞，忠贞高洁、上下求索，是中国浪漫主义诗歌的源头。",
              masterpieces: ["《离骚》", "《九歌》", "《天问》"],
              examHook: "常考香草美人意象、家国情怀；名句默写高频。", icon: "leaf"),
        Giant(id: "g_du", name: "杜甫", era: "唐", title: "诗圣",
              intro: "诗史般记录时代苦难，沉郁顿挫，忧国忧民，律诗集大成者。",
              masterpieces: ["《登高》", "《春望》", "《茅屋为秋风所破歌》"],
              examHook: "古诗鉴赏常考其家国之悲与对仗艺术；默写高频。", icon: "cloud.rain"),
        Giant(id: "g_su", name: "苏轼", era: "宋", title: "豪放词宗",
              intro: "诗词文书画俱绝，旷达豪放又深含哲思，开豪放一派。",
              masterpieces: ["《念奴娇·赤壁怀古》", "《赤壁赋》", "《定风波》"],
              examHook: "常考旷达情怀、虚实相生、用典；文言与默写双高频。", icon: "moon.stars"),
        Giant(id: "g_lu", name: "鲁迅", era: "现代", title: "民族魂",
              intro: "以笔为刀，深刻批判国民性，现代小说与杂文的奠基者。",
              masterpieces: ["《呐喊》", "《祝福》", "《拿来主义》"],
              examHook: "文学类阅读常考其反讽、人物典型与主题深度。", icon: "pencil.and.outline")
    ]

    static let stories: [LoreStory] = [
        LoreStory(id: "s_chibi", title: "赤壁的两副面孔",
                  body: "苏轼笔下的赤壁，既是周郎谈笑破曹的英雄战场，也是他贬谪黄州、与客泛舟时叩问人生的精神道场。同一处江月，照见豪情，也照见旷达。",
                  examHook: "钩回《念奴娇·赤壁怀古》《赤壁赋》——常考『虚实』与『旷达』。"),
        LoreStory(id: "s_libai", title: "酒入豪肠的盛唐",
                  body: "李白把盛唐的自信与孤傲都酿进了酒里。『天生我材必有用』不是劝慰，而是一个时代给个体的底气。",
                  examHook: "钩回《将进酒》——常考浪漫夸张手法与情感起伏。")
    ]
}
