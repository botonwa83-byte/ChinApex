import Foundation

// MARK: - 文言解码数据（诚信红线：义项与例句出处准确，基于通行教材解读）

enum ClassicalData {

    // 高考 18 个文言虚词 + 高频实词一词多义
    static let words: [ClassicalWord] = [
        // —— 18 虚词 ——
        ClassicalWord(id: "cw_er", word: "而", category: "虚词", senses: [
            ClassicalSense(id: "er1", meaning: "连词，表转折，译「却 / 但是」", example: "青，取之于蓝，而青于蓝", source: "《劝学》"),
            ClassicalSense(id: "er2", meaning: "连词，表修饰，连接状语，不译", example: "吾尝终日而思矣", source: "《劝学》"),
            ClassicalSense(id: "er3", meaning: "连词，表承接，译「就 / 然后」", example: "登高而招，臂非加长也", source: "《劝学》"),
        ], examNote: "最常考转折(却)与修饰(不译)：看前后语意是否相反判断转折。"),
        ClassicalWord(id: "cw_he", word: "何", category: "虚词", senses: [
            ClassicalSense(id: "he1", meaning: "疑问代词，译「什么」", example: "大王来何操", source: "《鸿门宴》"),
            ClassicalSense(id: "he2", meaning: "副词，译「多么」", example: "水何澹澹，山岛竦峙", source: "《观沧海》"),
        ], examNote: "作宾语常前置(何操=操何)；「何…为」表反问，译「为什么…呢」。"),
        ClassicalWord(id: "cw_hu", word: "乎", category: "虚词", senses: [
            ClassicalSense(id: "hu1", meaning: "语气助词，表疑问 / 反问，译「吗 / 呢」", example: "王侯将相宁有种乎", source: "《陈涉世家》"),
            ClassicalSense(id: "hu2", meaning: "介词，相当于「于」，译「在 / 比」", example: "生乎吾前，其闻道也固先乎吾", source: "《师说》"),
        ], examNote: "句末多为语气词；句中相当于「于」。"),
        ClassicalWord(id: "cw_nai", word: "乃", category: "虚词", senses: [
            ClassicalSense(id: "nai1", meaning: "副词，译「于是 / 才 / 这才」", example: "乃悟前狼假寐，盖以诱敌", source: "《狼》"),
            ClassicalSense(id: "nai2", meaning: "副词，表出乎意料，译「竟然 / 却」", example: "今其智乃反不能及", source: "《师说》"),
            ClassicalSense(id: "nai3", meaning: "代词，译「你 / 你的」", example: "王师北定中原日，家祭无忘告乃翁", source: "《示儿》"),
        ], examNote: "表「竟然」(出乎意料)是难点，勿一律译「于是」。"),
        ClassicalWord(id: "cw_qi", word: "其", category: "虚词", senses: [
            ClassicalSense(id: "qi1", meaning: "代词，译「他(的) / 它(的) / 那 / 其中」", example: "择其善者而从之", source: "《论语》"),
            ClassicalSense(id: "qi2", meaning: "副词，表揣测，译「大概 / 恐怕」", example: "其皆出于此乎", source: "《师说》"),
            ClassicalSense(id: "qi3", meaning: "副词，表反问，译「难道」", example: "其真无马邪？其真不知马也", source: "《马说》"),
        ], examNote: "作语气副词(大概 / 难道)是高频考点，要结合句末语气词判断。"),
        ClassicalWord(id: "cw_qie", word: "且", category: "虚词", senses: [
            ClassicalSense(id: "qie1", meaning: "连词，译「而且 / 况且」", example: "且焉置土石", source: "《愚公移山》"),
            ClassicalSense(id: "qie2", meaning: "副词，译「将要 / 将近 / 暂且」", example: "北山愚公者，年且九十", source: "《愚公移山》"),
        ], examNote: "表「将近 / 将要」(年且九十)易误，要据语境辨。"),
        ClassicalWord(id: "cw_ruo", word: "若", category: "虚词", senses: [
            ClassicalSense(id: "ruo1", meaning: "代词，译「你 / 你们」", example: "若属皆且为所虏", source: "《鸿门宴》"),
            ClassicalSense(id: "ruo2", meaning: "连词，译「如果 / 假如」", example: "若舍郑以为东道主", source: "《烛之武退秦师》"),
            ClassicalSense(id: "ruo3", meaning: "动词，译「像 / 好像」", example: "其翼若垂天之云", source: "《逍遥游》"),
        ], examNote: "可作「你 / 如果 / 像」，据语境辨别。"),
        ClassicalWord(id: "cw_suo", word: "所", category: "虚词", senses: [
            ClassicalSense(id: "suo1", meaning: "助词，「所+动词」构成名词性短语，译「…的(人/事/物)」", example: "道之所存，师之所存也", source: "《师说》"),
            ClassicalSense(id: "suo2", meaning: "「为…所…」表被动", example: "若属皆且为所虏", source: "《鸿门宴》"),
        ], examNote: "「所」字结构与「为…所…」被动句是必考点。"),
        ClassicalWord(id: "cw_wei", word: "为", category: "虚词", senses: [
            ClassicalSense(id: "wei1", meaning: "动词，译「做 / 是 / 担任」", example: "中峨冠而多髯者为东坡", source: "《核舟记》"),
            ClassicalSense(id: "wei2", meaning: "介词，表被动，译「被」", example: "身死人手，为天下笑者", source: "《过秦论》"),
            ClassicalSense(id: "wei3", meaning: "介词，译「替 / 给 / 因为」", example: "为击破沛公军", source: "《鸿门宴》"),
        ], examNote: "读音随义而变；表被动(为…所)、句末语气(何辞为)常考。"),
        ClassicalWord(id: "cw_yan", word: "焉", category: "虚词", senses: [
            ClassicalSense(id: "yan1", meaning: "兼词，相当于「于之 / 于此」，译「从这里 / 在那里」", example: "积土成山，风雨兴焉", source: "《劝学》"),
            ClassicalSense(id: "yan2", meaning: "疑问代词 / 副词，译「哪里 / 怎么」", example: "且焉置土石", source: "《愚公移山》"),
            ClassicalSense(id: "yan3", meaning: "语气助词，不译", example: "于我心有戚戚焉", source: "《齐桓晋文之事》"),
        ], examNote: "作兼词(于此 / 于之)是难点，多在句末表处所。"),
        ClassicalWord(id: "cw_ye", word: "也", category: "虚词", senses: [
            ClassicalSense(id: "ye1", meaning: "句末语气词，表判断 / 陈述", example: "师者，所以传道受业解惑也", source: "《师说》"),
            ClassicalSense(id: "ye2", meaning: "句中语气词，表停顿、舒缓，不译", example: "其闻道也固先乎吾", source: "《师说》"),
        ], examNote: "句末主判断、感叹；句中表停顿不译。"),
        ClassicalWord(id: "cw_yi", word: "以", category: "虚词", senses: [
            ClassicalSense(id: "yi1", meaning: "介词，译「用 / 拿 / 凭借 / 按照」", example: "以刀劈狼首，又数刀毙之", source: "《狼》"),
            ClassicalSense(id: "yi2", meaning: "介词，译「因为」", example: "不以物喜，不以己悲", source: "《岳阳楼记》"),
            ClassicalSense(id: "yi3", meaning: "连词，表目的，译「来 / 用来」", example: "属予作文以记之", source: "《岳阳楼记》"),
        ], examNote: "介词义最杂(用 / 凭 / 因)；连词「以」常表目的(来)。"),
        ClassicalWord(id: "cw_yin", word: "因", category: "虚词", senses: [
            ClassicalSense(id: "yin1", meaning: "介词，译「趁着 / 凭借 / 通过」", example: "因利乘便，宰割天下", source: "《过秦论》"),
            ClassicalSense(id: "yin2", meaning: "副词 / 连词，译「于是 / 就」", example: "相如因持璧却立", source: "《廉颇蔺相如列传》"),
        ], examNote: "表「于是 / 趁机」常考，勿与「因为」混淆。"),
        ClassicalWord(id: "cw_yu", word: "于", category: "虚词", senses: [
            ClassicalSense(id: "yu1", meaning: "介词，表处所 / 对象，译「在 / 到 / 从 / 对」", example: "受任于败军之际", source: "《出师表》"),
            ClassicalSense(id: "yu2", meaning: "介词，表比较，译「比」", example: "苛政猛于虎也", source: "《捕蛇者说》"),
            ClassicalSense(id: "yu3", meaning: "介词，表被动，译「被」", example: "不能容于远近", source: "《五人墓碑记》"),
        ], examNote: "表比较(比)与被动(被)是高频；常构成状语后置。"),
        ClassicalWord(id: "cw_yux", word: "与", category: "虚词", senses: [
            ClassicalSense(id: "yux1", meaning: "介词 / 连词，译「和 / 跟 / 同」", example: "与朋友交而不信乎", source: "《论语》"),
            ClassicalSense(id: "yux2", meaning: "动词，译「给予 / 结交 / 亲附」", example: "与嬴而不助五国也", source: "《六国论》"),
            ClassicalSense(id: "yux3", meaning: "句末语气词，通「欤」，译「吗 / 吧」", example: "无乃尔是过与", source: "《季氏将伐颛臾》"),
        ], examNote: "通「欤」作语气词；动词义(给 / 结交)勿误作介词。"),
        ClassicalWord(id: "cw_ze", word: "则", category: "虚词", senses: [
            ClassicalSense(id: "ze1", meaning: "连词，表承接，译「就 / 那么」", example: "故木受绳则直，金就砺则利", source: "《劝学》"),
            ClassicalSense(id: "ze2", meaning: "副词，用于判断，译「就是」", example: "此则岳阳楼之大观也", source: "《岳阳楼记》"),
        ], examNote: "表承接(就)最常见；「此则…也」表判断强调。"),
        ClassicalWord(id: "cw_zhe", word: "者", category: "虚词", senses: [
            ClassicalSense(id: "zhe1", meaning: "助词，「…者」译「…的(人 / 事 / 物)」", example: "知人者智，自知者明", source: "《老子》"),
            ClassicalSense(id: "zhe2", meaning: "助词，用于判断句主语后表停顿", example: "师者，所以传道受业解惑也", source: "《师说》"),
        ], examNote: "「…者」结构与「者…也」判断句必考。"),
        ClassicalWord(id: "cw_zhi", word: "之", category: "虚词", senses: [
            ClassicalSense(id: "zhi1", meaning: "代词，译「他 / 它 / 这」", example: "学而时习之，不亦说乎", source: "《论语》"),
            ClassicalSense(id: "zhi2", meaning: "助词，译「的」", example: "予独爱莲之出淤泥而不染", source: "《爱莲说》"),
            ClassicalSense(id: "zhi3", meaning: "助词，用于主谓间，取消句子独立性，不译", example: "师道之不传也久矣", source: "《师说》"),
            ClassicalSense(id: "zhi4", meaning: "助词，宾语前置的标志", example: "何陋之有", source: "《陋室铭》"),
            ClassicalSense(id: "zhi5", meaning: "动词，译「到…去」", example: "辍耕之垄上", source: "《陈涉世家》"),
        ], examNote: "用法最多：重点辨「的 / 取消独立性 / 宾前标志 / 动词『去』」。"),

        // —— 高频实词(一词多义) ——
        ClassicalWord(id: "cw_bing", word: "兵", category: "实词", senses: [
            ClassicalSense(id: "bing1", meaning: "兵器、武器", example: "收天下之兵，聚之咸阳", source: "《过秦论》"),
            ClassicalSense(id: "bing2", meaning: "军队", example: "赵亦盛设兵以待秦", source: "《廉颇蔺相如列传》"),
            ClassicalSense(id: "bing3", meaning: "战争、军事", example: "故上兵伐谋", source: "《孙子兵法》"),
        ], examNote: "「兵」常考「兵器 / 军队 / 战争」三义，据搭配辨别。"),
        ClassicalWord(id: "cw_gu", word: "故", category: "实词", senses: [
            ClassicalSense(id: "gu1", meaning: "缘故、原因", example: "既克，公问其故", source: "《曹刿论战》"),
            ClassicalSense(id: "gu2", meaning: "旧的、原来的", example: "温故而知新", source: "《论语》"),
            ClassicalSense(id: "gu3", meaning: "连词，所以", example: "故木受绳则直", source: "《劝学》"),
            ClassicalSense(id: "gu4", meaning: "副词，故意、特意", example: "广故数言欲亡", source: "《陈涉世家》"),
        ], examNote: "「故」义项多：缘故 / 旧 / 所以 / 故意，注意词性。"),
        ClassicalWord(id: "cw_xin", word: "信", category: "实词", senses: [
            ClassicalSense(id: "xin1", meaning: "诚信、信用", example: "与朋友交而不信乎", source: "《论语》"),
            ClassicalSense(id: "xin2", meaning: "副词，确实、的确", example: "烟涛微茫信难求", source: "《梦游天姥吟留别》"),
            ClassicalSense(id: "xin3", meaning: "通「伸」，伸展", example: "孤不度德量力，欲信大义于天下", source: "《隆中对》"),
        ], examNote: "「信」可表诚信、确实，又通「伸」，通假是采分点。"),
        ClassicalWord(id: "cw_dao", word: "道", category: "实词", senses: [
            ClassicalSense(id: "dao1", meaning: "道路", example: "会天大雨，道不通", source: "《陈涉世家》"),
            ClassicalSense(id: "dao2", meaning: "道理、规律、方法", example: "策之不以其道", source: "《马说》"),
            ClassicalSense(id: "dao3", meaning: "学说、主张；风尚", example: "师道之不传也久矣", source: "《师说》"),
            ClassicalSense(id: "dao4", meaning: "动词，说、讲", example: "不足为外人道也", source: "《桃花源记》"),
        ], examNote: "「道」从道路引申出道理、学说、说，活用为动词常考。"),
        ClassicalWord(id: "cw_jian", word: "见", category: "实词", senses: [
            ClassicalSense(id: "jian1", meaning: "看见", example: "见渔人，乃大惊", source: "《桃花源记》"),
            ClassicalSense(id: "jian2", meaning: "拜见、谒见", example: "曹刿请见", source: "《曹刿论战》"),
            ClassicalSense(id: "jian3", meaning: "表被动，译「被」", example: "信而见疑，忠而被谤", source: "《屈原列传》"),
            ClassicalSense(id: "jian4", meaning: "通「现」，显现", example: "才美不外见", source: "《马说》"),
        ], examNote: "「见」表被动(见+动词)与通「现」是两大采分点。"),
        ClassicalWord(id: "cw_jue", word: "绝", category: "实词", senses: [
            ClassicalSense(id: "jue1", meaning: "断、断绝", example: "沿溯阻绝", source: "《三峡》"),
            ClassicalSense(id: "jue2", meaning: "极、非常(高)", example: "绝巘多生怪柏", source: "《三峡》"),
            ClassicalSense(id: "jue3", meaning: "横渡", example: "假舟楫者，非能水也，而绝江河", source: "《劝学》"),
            ClassicalSense(id: "jue4", meaning: "停止、消失", example: "忽然抚尺一下，群响毕绝", source: "《口技》"),
        ], examNote: "「绝」常考「横渡」(绝江河)与「极」(绝巘)，易误。"),
        ClassicalWord(id: "cw_gu2", word: "顾", category: "实词", senses: [
            ClassicalSense(id: "gu21", meaning: "回头看；看", example: "顾野有麦场", source: "《狼》"),
            ClassicalSense(id: "gu22", meaning: "拜访、探望", example: "三顾臣于草庐之中", source: "《出师表》"),
            ClassicalSense(id: "gu23", meaning: "副词，只是、不过；反而", example: "顾不如蜀鄙之僧哉", source: "《为学》"),
        ], examNote: "「顾」表「拜访」(三顾)与反问语气「难道…吗」常考。"),
        ClassicalWord(id: "cw_qi2", word: "期", category: "实词", senses: [
            ClassicalSense(id: "qi21", meaning: "约定；约定的时日", example: "与人期行，相委而去", source: "《陈太丘与友期》"),
            ClassicalSense(id: "qi22", meaning: "(读 jī)满一周年 / 一整月", example: "期年之后，虽欲言，无可进者", source: "《邹忌讽齐王纳谏》"),
            ClassicalSense(id: "qi23", meaning: "期望、希望", example: "良剑期乎断，不期乎镆铘", source: "《吕氏春秋》"),
        ], examNote: "「期」读 jī 时表「满一周年」(期年)，是读音兼词义采分点。"),
        ClassicalWord(id: "cw_ai", word: "爱", category: "实词", senses: [
            ClassicalSense(id: "ai1", meaning: "喜爱、爱慕", example: "予独爱莲之出淤泥而不染", source: "《爱莲说》"),
            ClassicalSense(id: "ai2", meaning: "爱护、疼爱", example: "爱其子，择师而教之", source: "《师说》"),
            ClassicalSense(id: "ai3", meaning: "吝惜、舍不得", example: "齐国虽褊小，吾何爱一牛", source: "《齐桓晋文之事》"),
        ], examNote: "「爱」表「吝惜」(舍不得)是难点，勿一律译「喜爱」。"),
        ClassicalWord(id: "cw_bei", word: "被", category: "实词", senses: [
            ClassicalSense(id: "bei1", meaning: "介词，表被动，译「被」", example: "信而见疑，忠而被谤", source: "《屈原列传》"),
            ClassicalSense(id: "bei2", meaning: "(pī)通「披」，穿着、披着", example: "将军身被坚执锐", source: "《陈涉世家》"),
        ], examNote: "「被」读 pī 通「披」是通假采分点。"),
        ClassicalWord(id: "cw_ben", word: "本", category: "实词", senses: [
            ClassicalSense(id: "ben1", meaning: "草木的根", example: "凡植木之性，其本欲舒", source: "《种树郭橐驼传》"),
            ClassicalSense(id: "ben2", meaning: "根本、基础", example: "王欲行之，则盍反其本矣", source: "《齐桓晋文之事》"),
            ClassicalSense(id: "ben3", meaning: "本来、原来", example: "臣本布衣，躬耕于南阳", source: "《出师表》"),
        ], examNote: "「本」从「树根」引申出「根本、本来」，名词副词皆考。"),
        ClassicalWord(id: "cw_bi", word: "鄙", category: "实词", senses: [
            ClassicalSense(id: "bi1", meaning: "边远地方、边邑", example: "蜀之鄙有二僧", source: "《为学》"),
            ClassicalSense(id: "bi2", meaning: "浅陋、见识短", example: "肉食者鄙，未能远谋", source: "《曹刿论战》"),
            ClassicalSense(id: "bi3", meaning: "意动，以…为边邑", example: "越国以鄙远", source: "《烛之武退秦师》"),
        ], examNote: "「鄙」表「边邑」与意动「以…为边邑」是采分点。"),
        ClassicalWord(id: "cw_bing2", word: "病", category: "实词", senses: [
            ClassicalSense(id: "bing21", meaning: "重病、生病", example: "君之病在肠胃", source: "《扁鹊见蔡桓公》"),
            ClassicalSense(id: "bing22", meaning: "毛病、缺点", example: "人皆嗤吾固陋，吾不以为病", source: "《训俭示康》"),
            ClassicalSense(id: "bing23", meaning: "担忧、忧虑", example: "君子病无能焉", source: "《论语》"),
        ], examNote: "「病」表「担忧」「缺点」勿误为「生病」。"),
        ClassicalWord(id: "cw_chu", word: "除", category: "实词", senses: [
            ClassicalSense(id: "chu1", meaning: "台阶", example: "黎明即起，洒扫庭除", source: "《朱子家训》"),
            ClassicalSense(id: "chu2", meaning: "去掉、清除", example: "攘除奸凶，兴复汉室", source: "《出师表》"),
            ClassicalSense(id: "chu3", meaning: "任命、授官", example: "除臣洗马", source: "《陈情表》"),
        ], examNote: "「除」表「授官、任命」是文言官职词，常考。"),
        ClassicalWord(id: "cw_ci", word: "辞", category: "实词", senses: [
            ClassicalSense(id: "ci1", meaning: "言辞、文辞", example: "其文约，其辞微", source: "《屈原列传》"),
            ClassicalSense(id: "ci2", meaning: "推辞、拒绝", example: "臣死且不避，卮酒安足辞", source: "《鸿门宴》"),
            ClassicalSense(id: "ci3", meaning: "告别、辞别", example: "今者出，未辞也，为之奈何", source: "《鸿门宴》"),
        ], examNote: "「辞」表「推辞」「告别」常考，据语境辨别。"),
        ClassicalWord(id: "cw_dang", word: "当", category: "实词", senses: [
            ClassicalSense(id: "dang1", meaning: "把守、占据", example: "一夫当关，万夫莫开", source: "《蜀道难》"),
            ClassicalSense(id: "dang2", meaning: "应当、应该", example: "当奖率三军，北定中原", source: "《出师表》"),
            ClassicalSense(id: "dang3", meaning: "对着、面对", example: "当窗理云鬓，对镜帖花黄", source: "《木兰诗》"),
            ClassicalSense(id: "dang4", meaning: "抵挡、对等", example: "料大王士卒足以当项王乎", source: "《鸿门宴》"),
        ], examNote: "「当」义项多：把守 / 应当 / 对着 / 抵挡，读音随义而变。"),
        ClassicalWord(id: "cw_fu", word: "负", category: "实词", senses: [
            ClassicalSense(id: "fu1", meaning: "背、负载", example: "负箧曳屣，行深山巨谷中", source: "《送东阳马生序》"),
            ClassicalSense(id: "fu2", meaning: "依仗、凭借", example: "秦贪，负其强，以空言求璧", source: "《廉颇蔺相如列传》"),
            ClassicalSense(id: "fu3", meaning: "辜负、对不起", example: "臣诚恐见欺于王而负赵", source: "《廉颇蔺相如列传》"),
            ClassicalSense(id: "fu4", meaning: "违背", example: "决负约不偿城", source: "《廉颇蔺相如列传》"),
        ], examNote: "「负」从「背负」引申「依仗、辜负、违背」，是一词多义典型。"),
        ClassicalWord(id: "cw_gui", word: "归", category: "实词", senses: [
            ClassicalSense(id: "gui1", meaning: "返回、回去", example: "太守归而宾客从也", source: "《醉翁亭记》"),
            ClassicalSense(id: "gui2", meaning: "归属、归向", example: "周公吐哺，天下归心", source: "《短歌行》"),
            ClassicalSense(id: "gui3", meaning: "女子出嫁", example: "后五年，吾妻来归", source: "《项脊轩志》"),
        ], examNote: "「归」表「女子出嫁」(来归 / 于归)是难点。"),
        ClassicalWord(id: "cw_guo", word: "国", category: "实词", senses: [
            ClassicalSense(id: "guo1", meaning: "国家", example: "国破山河在，城春草木深", source: "《春望》"),
            ClassicalSense(id: "guo2", meaning: "国都、京城", example: "去国怀乡，忧谗畏讥", source: "《岳阳楼记》"),
            ClassicalSense(id: "guo3", meaning: "地区、地方", example: "逝将去女，适彼乐国", source: "《诗经·硕鼠》"),
        ], examNote: "「国」表「国都」(去国)勿误为「国家」。"),
        ClassicalWord(id: "cw_jian2", word: "间", category: "实词", senses: [
            ClassicalSense(id: "jian21", meaning: "(jiān)中间、期间", example: "奉命于危难之间", source: "《出师表》"),
            ClassicalSense(id: "jian22", meaning: "(jiàn)缝隙、空隙", example: "彼节者有间，而刀刃者无厚", source: "《庖丁解牛》"),
            ClassicalSense(id: "jian23", meaning: "(jiàn)间或、偶尔", example: "数月之后，时时而间进", source: "《邹忌讽齐王纳谏》"),
            ClassicalSense(id: "jian24", meaning: "(jiàn)抄小路、秘密地", example: "从郦山下，道芷阳间行", source: "《鸿门宴》"),
        ], examNote: "「间」读 jiàn 时义项极多(缝隙 / 间或 / 离间 / 抄小路)，是高频难点。"),
        ClassicalWord(id: "cw_ju", word: "举", category: "实词", senses: [
            ClassicalSense(id: "ju1", meaning: "举起、抬起", example: "举头望明月，低头思故乡", source: "《静夜思》"),
            ClassicalSense(id: "ju2", meaning: "推举、选拔", example: "后刺史臣荣举臣秀才", source: "《陈情表》"),
            ClassicalSense(id: "ju3", meaning: "攻克、占领", example: "戍卒叫，函谷举", source: "《阿房宫赋》"),
            ClassicalSense(id: "ju4", meaning: "全、整个", example: "举世皆浊我独清", source: "《屈原列传》"),
        ], examNote: "「举」表「攻克」(函谷举，被攻占)「全」(举世)勿误。"),
        ClassicalWord(id: "cw_wang", word: "亡", category: "实词", senses: [
            ClassicalSense(id: "wang1", meaning: "逃跑", example: "今亡亦死，举大计亦死", source: "《陈涉世家》"),
            ClassicalSense(id: "wang2", meaning: "灭亡、丢失", example: "此诚危急存亡之秋也", source: "《出师表》"),
            ClassicalSense(id: "wang3", meaning: "(wú)通「无」，没有", example: "河曲智叟亡以应", source: "《愚公移山》"),
        ], examNote: "「亡」表「逃跑」与通「无」(wú)是两大采分点。"),
        ClassicalWord(id: "cw_wangw", word: "王", category: "实词", senses: [
            ClassicalSense(id: "wangw1", meaning: "(wáng)君王、帝王", example: "王侯将相宁有种乎", source: "《陈涉世家》"),
            ClassicalSense(id: "wangw2", meaning: "(wàng)称王、统一天下", example: "然而不王者，未之有也", source: "《寡人之于国也》"),
        ], examNote: "「王」读 wàng 作动词「称王」是词类活用采分点。"),
        ClassicalWord(id: "cw_wangv", word: "望", category: "实词", senses: [
            ClassicalSense(id: "wangv1", meaning: "远看、眺望", example: "吾尝跂而望矣，不如登高之博见也", source: "《劝学》"),
            ClassicalSense(id: "wangv2", meaning: "盼望、希望", example: "日夜望将军至，岂敢反乎", source: "《鸿门宴》"),
            ClassicalSense(id: "wangv3", meaning: "名望、声望", example: "先达德隆望尊", source: "《送东阳马生序》"),
            ClassicalSense(id: "wangv4", meaning: "农历每月十五", example: "壬戌之秋，七月既望", source: "《赤壁赋》"),
        ], examNote: "「望」表「农历十五」(既望)是文化常识与实词双考点。"),
        ClassicalWord(id: "cw_an", word: "安", category: "实词", senses: [
            ClassicalSense(id: "an1", meaning: "疑问，怎么、哪里", example: "安能摧眉折腰事权贵", source: "《梦游天姥吟留别》"),
            ClassicalSense(id: "an2", meaning: "安稳、安定", example: "风雨不动安如山", source: "《茅屋为秋风所破歌》"),
            ClassicalSense(id: "an3", meaning: "安逸、安乐", example: "然后知生于忧患而死于安乐也", source: "《生于忧患，死于安乐》"),
        ], examNote: "「安」表疑问「怎么 / 哪里」是高频，勿一律译「安定」。"),
        ClassicalWord(id: "cw_fux", word: "复", category: "实词", senses: [
            ClassicalSense(id: "fux1", meaning: "再、又", example: "黄鹤一去不复返，白云千载空悠悠", source: "《黄鹤楼》"),
            ClassicalSense(id: "fux2", meaning: "恢复", example: "师道之不复，可知矣", source: "《师说》"),
            ClassicalSense(id: "fux3", meaning: "回答、回复", example: "不敢出一言以复", source: "《送东阳马生序》"),
        ], examNote: "「复」表「再 / 又」最常见，亦表「恢复、回答」。"),
        ClassicalWord(id: "cw_gud", word: "固", category: "实词", senses: [
            ClassicalSense(id: "gud1", meaning: "本来、原来", example: "生乎吾前，其闻道也固先乎吾", source: "《师说》"),
            ClassicalSense(id: "gud2", meaning: "使…巩固、坚固", example: "固国不以山溪之险", source: "《得道多助，失道寡助》"),
            ClassicalSense(id: "gud3", meaning: "顽固、固执", example: "汝心之固，固不可彻", source: "《愚公移山》"),
        ], examNote: "「固」表「本来」(固先乎吾)与「使…巩固」(固国)勿误。"),
        ClassicalWord(id: "cw_guoc", word: "过", category: "实词", senses: [
            ClassicalSense(id: "guoc1", meaning: "经过、走过", example: "雷霆乍惊，宫车过也", source: "《阿房宫赋》"),
            ClassicalSense(id: "guoc2", meaning: "过失、过错", example: "群臣吏民能面刺寡人之过者", source: "《邹忌讽齐王纳谏》"),
            ClassicalSense(id: "guoc3", meaning: "责备", example: "闻大王有意督过之", source: "《鸿门宴》"),
            ClassicalSense(id: "guoc4", meaning: "拜访、探望", example: "一日，大母过余曰", source: "《项脊轩志》"),
        ], examNote: "「过」表「责备」(督过)、「拜访」(过余)是难点。"),
        ClassicalWord(id: "cw_huan", word: "患", category: "实词", senses: [
            ClassicalSense(id: "huan1", meaning: "祸患、灾难", example: "生于忧患，死于安乐", source: "《生于忧患，死于安乐》"),
            ClassicalSense(id: "huan2", meaning: "担忧、忧虑", example: "不患寡而患不均", source: "《季氏将伐颛臾》"),
        ], examNote: "「患」表「担忧」(不患…)与「祸患」常考。"),
        ClassicalWord(id: "cw_ji", word: "疾", category: "实词", senses: [
            ClassicalSense(id: "ji1", meaning: "病", example: "君有疾在腠理，不治将恐深", source: "《扁鹊见蔡桓公》"),
            ClassicalSense(id: "ji2", meaning: "痛恨、痛心", example: "屈平疾王听之不聪也", source: "《屈原列传》"),
            ClassicalSense(id: "ji3", meaning: "快、迅速", example: "老臣病足，曾不能疾走", source: "《触龙说赵太后》"),
            ClassicalSense(id: "ji4", meaning: "(声音)强、大", example: "顺风而呼，声非加疾也，而闻者彰", source: "《劝学》"),
        ], examNote: "「疾」表「痛恨」「迅速」「(声音)大」，勿一律译「疾病」。"),
        ClassicalWord(id: "cw_jid", word: "及", category: "实词", senses: [
            ClassicalSense(id: "jid1", meaning: "赶上、追上", example: "怀王悔，追张仪，不及", source: "《屈原列传》"),
            ClassicalSense(id: "jid2", meaning: "到、等到", example: "及鲁肃过寻阳", source: "《孙权劝学》"),
            ClassicalSense(id: "jid3", meaning: "比得上", example: "君美甚，徐公何能及君也", source: "《邹忌讽齐王纳谏》"),
        ], examNote: "「及」表「比得上」(何能及)与「等到」(及…)常考。"),
        ClassicalWord(id: "cw_jia", word: "假", category: "实词", senses: [
            ClassicalSense(id: "jia1", meaning: "借助、凭借", example: "假舟楫者，非能水也，而绝江河", source: "《劝学》"),
            ClassicalSense(id: "jia2", meaning: "借给、借", example: "以是人多以书假余", source: "《送东阳马生序》"),
            ClassicalSense(id: "jia3", meaning: "假如、假使", example: "假令仆伏法受诛", source: "《报任安书》"),
        ], examNote: "「假」表「借 / 借助」是高频；「以书假余」即「把书借给我」。"),
        ClassicalWord(id: "cw_jiu", word: "就", category: "实词", senses: [
            ClassicalSense(id: "jiu1", meaning: "靠近、接近", example: "金就砺则利", source: "《劝学》"),
            ClassicalSense(id: "jiu2", meaning: "完成、成就", example: "轲自知事不就，倚柱而笑", source: "《荆轲刺秦王》"),
            ClassicalSense(id: "jiu3", meaning: "赴、就(任 / 死)", example: "臣具以表闻，辞不就职", source: "《陈情表》"),
        ], examNote: "「就」表「靠近」(就砺)、「完成」(事不就)、「赴任」(就职)常考。"),
        ClassicalWord(id: "cw_kan", word: "堪", category: "实词", senses: [
            ClassicalSense(id: "kan1", meaning: "经得起、忍受", example: "可堪孤馆闭春寒，杜鹃声里斜阳暮", source: "《踏莎行》"),
            ClassicalSense(id: "kan2", meaning: "能够、可以", example: "出师一表真名世，千载谁堪伯仲间", source: "《书愤》"),
        ], examNote: "「堪」表「忍受」(不堪 / 可堪)与「能够」(谁堪)。"),
        ClassicalWord(id: "cw_ke", word: "克", category: "实词", senses: [
            ClassicalSense(id: "ke1", meaning: "战胜、攻克", example: "彼竭我盈，故克之", source: "《曹刿论战》"),
            ClassicalSense(id: "ke2", meaning: "能够", example: "如其克谐，天下可定也", source: "《赤壁之战》"),
        ], examNote: "「克」表「战胜」(故克之)与「能够」(克谐)。"),
        ClassicalWord(id: "cw_lian", word: "怜", category: "实词", senses: [
            ClassicalSense(id: "lian1", meaning: "怜爱、疼爱", example: "丈夫亦爱怜其少子乎", source: "《触龙说赵太后》"),
            ClassicalSense(id: "lian2", meaning: "可爱(「可怜」古义)", example: "自名秦罗敷，可怜体无比", source: "《陌上桑》"),
            ClassicalSense(id: "lian3", meaning: "可惜、可叹(「可怜」古义)", example: "可怜九月初三夜，露似真珠月似弓", source: "《暮江吟》"),
        ], examNote: "「怜」古义多为「疼爱 / 可爱」；「可怜」常非「可悲」，须据语境辨。"),

        // —— 第五批新增高频实词（向 120 实词推进）——
        ClassicalWord(id: "cw_bei_double", word: "倍", category: "实词", senses: [
            ClassicalSense(id: "beid1", meaning: "通「背」，背弃、违背", example: "愿伯具言臣之不敢倍德也", source: "《鸿门宴》"),
            ClassicalSense(id: "beid2", meaning: "加倍、更加", example: "每逢佳节倍思亲", source: "《九月九日忆山东兄弟》"),
        ], examNote: "通「背」(背弃)是难点，勿一律译「加倍」。"),
        ClassicalWord(id: "cw_cha", word: "察", category: "实词", senses: [
            ClassicalSense(id: "cha1", meaning: "观察、看清", example: "徐而察之，则山下皆石穴罅", source: "《石钟山记》"),
            ClassicalSense(id: "cha2", meaning: "考察、了解（明察）", example: "小大之狱，虽不能察，必以情", source: "《曹刿论战》"),
            ClassicalSense(id: "cha3", meaning: "考察后推举（察举）", example: "前太守臣逵察臣孝廉", source: "《陈情表》"),
        ], examNote: "「察孝廉」指考察推举人才，是古代选官制度用语。"),
        ClassicalWord(id: "cw_chao", word: "朝", category: "实词", senses: [
            ClassicalSense(id: "chao1", meaning: "zhāo，早晨", example: "朝辞白帝彩云间", source: "《早发白帝城》"),
            ClassicalSense(id: "chao2", meaning: "cháo，朝廷", example: "于是入朝见威王", source: "《邹忌讽齐王纳谏》"),
            ClassicalSense(id: "chao3", meaning: "cháo，朝见、（使）来朝", example: "序八州而朝同列", source: "《过秦论》"),
        ], examNote: "读音随义变；「朝同列」是使动「使……来朝」。"),
        ClassicalWord(id: "cw_ceng", word: "曾", category: "实词", senses: [
            ClassicalSense(id: "ceng1", meaning: "céng，曾经", example: "同是天涯沦落人，相逢何必曾相识", source: "《琵琶行》"),
            ClassicalSense(id: "ceng2", meaning: "zēng，竟、简直（「曾不」＝竟然不）", example: "曾不能毁山之一毛", source: "《愚公移山》"),
            ClassicalSense(id: "ceng3", meaning: "zēng，通「增」，增加", example: "曾益其所不能", source: "《生于忧患，死于安乐》"),
        ], examNote: "「曾不」(竟然不)、通「增」是难点。"),
        ClassicalWord(id: "cw_cheng_v", word: "乘", category: "实词", senses: [
            ClassicalSense(id: "cheng1", meaning: "chéng，驾、坐", example: "乘犊车，从吏卒", source: "《赤壁之战》"),
            ClassicalSense(id: "cheng2", meaning: "chéng，趁着、凭借", example: "因利乘便，宰割天下", source: "《过秦论》"),
            ClassicalSense(id: "cheng3", meaning: "shèng，量词，一车四马为一乘", example: "致万乘之势", source: "《过秦论》"),
        ], examNote: "作量词读 shèng，「万乘」极言兵车之多。"),
        ClassicalWord(id: "cw_cheng_a", word: "诚", category: "实词", senses: [
            ClassicalSense(id: "cheng_a1", meaning: "真心、诚意", example: "帝感其诚", source: "《愚公移山》"),
            ClassicalSense(id: "cheng_a2", meaning: "确实、的确", example: "此诚危急存亡之秋也", source: "《出师表》"),
            ClassicalSense(id: "cheng_a3", meaning: "如果、果真（表假设）", example: "诚能见可欲，则思知足以自戒", source: "《谏太宗十思疏》"),
        ], examNote: "表假设「如果」是难点，勿一律译「诚心」。"),
        ClassicalWord(id: "cw_cong", word: "从", category: "实词", senses: [
            ClassicalSense(id: "cong1", meaning: "跟随；使……跟随（率领）", example: "沛公旦日从百余骑来见项王", source: "《鸿门宴》"),
            ClassicalSense(id: "cong2", meaning: "听从、依顺", example: "民弗从也", source: "《曹刿论战》"),
            ClassicalSense(id: "cong3", meaning: "参与、从事", example: "弟走从军阿姨死", source: "《琵琶行》"),
        ], examNote: "「从百余骑」是使动「使……跟从」(率领)。"),
        ClassicalWord(id: "cw_dai", word: "殆", category: "实词", senses: [
            ClassicalSense(id: "dai1", meaning: "危险", example: "知己知彼，百战不殆", source: "《孙子兵法》"),
            ClassicalSense(id: "dai2", meaning: "疑惑（一说精神疲倦）", example: "思而不学则殆", source: "《论语》"),
            ClassicalSense(id: "dai3", meaning: "大概、几乎、恐怕", example: "郦元之所见闻，殆与余同", source: "《石钟山记》"),
        ], examNote: "作「大概」(表推测)与「危险」是常考义。"),
        ClassicalWord(id: "cw_de", word: "得", category: "实词", senses: [
            ClassicalSense(id: "de1", meaning: "得到、获得", example: "二者不可得兼", source: "《鱼我所欲也》"),
            ClassicalSense(id: "de2", meaning: "能够、可以", example: "沛公军霸上，未得与项羽相见", source: "《鸿门宴》"),
            ClassicalSense(id: "de3", meaning: "通「德」，感恩、感激", example: "所识穷乏者得我与", source: "《鱼我所欲也》"),
            ClassicalSense(id: "de4", meaning: "对、正确、得当", example: "此言得之", source: "《六国论》"),
        ], examNote: "通「德」(感激)、「得之」(对、正确)是难点。"),
        ClassicalWord(id: "cw_fei", word: "非", category: "实词", senses: [
            ClassicalSense(id: "fei1", meaning: "不是", example: "人非生而知之者", source: "《师说》"),
            ClassicalSense(id: "fei2", meaning: "责备、认为……不对（意动）", example: "是己而非人，俗之同病", source: "《问说》"),
            ClassicalSense(id: "fei3", meaning: "副词，不（加在动词前）", example: "登高而招，臂非加长也", source: "《劝学》"),
        ], examNote: "「非人」(认为别人不对，意动用法)易误。"),
        ClassicalWord(id: "cw_gai", word: "盖", category: "实词", senses: [
            ClassicalSense(id: "gai1", meaning: "遮盖；车盖", example: "日初出大如车盖", source: "《两小儿辩日》"),
            ClassicalSense(id: "gai2", meaning: "副词，表推测，大概、原来是", example: "盖余所至，比好游者尚不能十一", source: "《游褒禅山记》"),
            ClassicalSense(id: "gai3", meaning: "连词，承上文说明原因，因为", example: "盖追先帝之殊遇，欲报之于陛下也", source: "《出师表》"),
        ], examNote: "句首「盖」多表推测或承上说明原因，一般不实译。"),
        ClassicalWord(id: "cw_hen", word: "恨", category: "实词", senses: [
            ClassicalSense(id: "hen1", meaning: "遗憾、不满（古义，程度轻）", example: "未尝不叹息痛恨于桓、灵也", source: "《出师表》"),
            ClassicalSense(id: "hen2", meaning: "怨恨", example: "商女不知亡国恨", source: "《泊秦淮》"),
        ], examNote: "古义「恨」多指「遗憾」，「痛恨」＝痛心遗憾，非今义「极恨」。"),
        ClassicalWord(id: "cw_huo", word: "或", category: "实词", senses: [
            ClassicalSense(id: "huo1", meaning: "有的人、有时（无定代词）", example: "或师焉，或不焉", source: "《师说》"),
            ClassicalSense(id: "huo2", meaning: "也许、或许", example: "当与秦相较，或未易量", source: "《六国论》"),
            ClassicalSense(id: "huo3", meaning: "通「惑」，迷惑", example: "无或乎王之不智也", source: "《孟子》"),
        ], examNote: "「有的(人)」最常见；通「惑」是难点。"),
        ClassicalWord(id: "cw_ji_v", word: "即", category: "实词", senses: [
            ClassicalSense(id: "ji_v1", meaning: "就、便、立即", example: "项伯即入见沛公", source: "《鸿门宴》"),
            ClassicalSense(id: "ji_v2", meaning: "就是", example: "闻鸡鸣，即起", source: "《李愬雪夜入蔡州》"),
            ClassicalSense(id: "ji_v3", meaning: "靠近、走近", example: "匪来贸丝，来即我谋", source: "《氓》"),
            ClassicalSense(id: "ji_v4", meaning: "如果、即使（表假设）", example: "即不忍其觳觫", source: "《齐桓晋文之事》"),
        ], examNote: "「来即我谋」(靠近)、表假设是难点。"),
        ClassicalWord(id: "cw_ji_a", word: "既", category: "实词", senses: [
            ClassicalSense(id: "ji_a1", meaning: "已经；……以后", example: "既克，公问其故", source: "《曹刿论战》"),
            ClassicalSense(id: "ji_a2", meaning: "尽、完", example: "言未既", source: "《柳毅传》"),
            ClassicalSense(id: "ji_a3", meaning: "既然", example: "既来之，则安之", source: "《论语》"),
        ], examNote: "「既」＋动词表「……之后」；「既……且/又」表并列。"),
        ClassicalWord(id: "cw_jie", word: "解", category: "实词", senses: [
            ClassicalSense(id: "jie1", meaning: "剖开、分割（本义）", example: "庖丁为文惠君解牛", source: "《庖丁解牛》"),
            ClassicalSense(id: "jie2", meaning: "解开、解除", example: "今有一言，可以解燕国之患", source: "《荆轲刺秦王》"),
            ClassicalSense(id: "jie3", meaning: "理解、懂得", example: "惑而不从师，其为惑也终不解矣", source: "《师说》"),
        ], examNote: "本义「剖牛」，引申「解除/理解」。"),
        ClassicalWord(id: "cw_lei", word: "类", category: "实词", senses: [
            ClassicalSense(id: "lei1", meaning: "种类；事例", example: "举类迩而见义远", source: "《屈原列传》"),
            ClassicalSense(id: "lei2", meaning: "类似、像", example: "中绘殿阁，类兰若", source: "《促织》"),
            ClassicalSense(id: "lei3", meaning: "大都、大抵", example: "近岁风俗尤多奢靡，走卒类士服", source: "《训俭示康》"),
        ], examNote: "「类」作「像/事例/大抵」常考。"),
        ClassicalWord(id: "cw_mo", word: "莫", category: "实词", senses: [
            ClassicalSense(id: "mo1", meaning: "没有谁、没有什么（无定代词）", example: "曰：不可，直不百步耳，是亦走也", source: "《寡人之于国也》"),
            ClassicalSense(id: "mo2", meaning: "不要", example: "莫愁前路无知己", source: "《别董大》"),
            ClassicalSense(id: "mo3", meaning: "通「暮」，傍晚", example: "莫春者，春服既成", source: "《子路曾皙冉有公西华侍坐》"),
        ], examNote: "作「没有谁」(否定代词)与通「暮」是要点。"),
        ClassicalWord(id: "cw_qiong", word: "穷", category: "实词", senses: [
            ClassicalSense(id: "qiong1", meaning: "困窘、不得志（与「达」相对）", example: "穷则独善其身，达则兼济天下", source: "《孟子》"),
            ClassicalSense(id: "qiong2", meaning: "穷尽、尽头", example: "而不知其所穷", source: "《赤壁赋》"),
            ClassicalSense(id: "qiong3", meaning: "走到尽头、穷究", example: "复前行，欲穷其林", source: "《桃花源记》"),
        ], examNote: "「穷」指「不得志/困厄」，非今义「贫穷」。"),
        ClassicalWord(id: "cw_qu", word: "去", category: "实词", senses: [
            ClassicalSense(id: "qu1", meaning: "离开（古今相反）", example: "去国怀乡，忧谗畏讥", source: "《岳阳楼记》"),
            ClassicalSense(id: "qu2", meaning: "距离", example: "西蜀之去南海，不知几千里也", source: "《为学》"),
            ClassicalSense(id: "qu3", meaning: "除掉、去掉", example: "为汉家除残去秽", source: "《赤壁之战》"),
        ], examNote: "古义「离开」与今义「前往」相反，是常考点。"),
        ClassicalWord(id: "cw_qing", word: "请", category: "实词", senses: [
            ClassicalSense(id: "qing1", meaning: "请求", example: "臣请完璧归赵", source: "《廉颇蔺相如列传》"),
            ClassicalSense(id: "qing2", meaning: "请允许我（谦辞）", example: "君不如肉袒伏斧质请罪", source: "《廉颇蔺相如列传》"),
            ClassicalSense(id: "qing3", meaning: "谒见、拜访", example: "公子闻之，往请，欲厚遗之", source: "《信陵君窃符救赵》"),
        ], examNote: "「请＋动词」常是「请允许我做某事」。"),
        ClassicalWord(id: "cw_sheng_v", word: "胜", category: "实词", senses: [
            ClassicalSense(id: "sheng_v1", meaning: "shèng，胜利、战胜", example: "终不能加胜于赵", source: "《廉颇蔺相如列传》"),
            ClassicalSense(id: "sheng_v2", meaning: "shèng，超过、胜过", example: "此时无声胜有声", source: "《琵琶行》"),
            ClassicalSense(id: "sheng_v3", meaning: "shēng，尽", example: "刑人如恐不胜", source: "《鸿门宴》"),
            ClassicalSense(id: "sheng_v4", meaning: "shèng，优美的（胜景）", example: "予观夫巴陵胜状", source: "《岳阳楼记》"),
        ], examNote: "「不胜」(shēng，尽)、「胜状」(美景)常考。"),
        ClassicalWord(id: "cw_shi_v", word: "识", category: "实词", senses: [
            ClassicalSense(id: "shi_v1", meaning: "shí，知道、认识", example: "相逢何必曾相识", source: "《琵琶行》"),
            ClassicalSense(id: "shi_v2", meaning: "zhì，通「志」，记住", example: "默而识之", source: "《论语》"),
            ClassicalSense(id: "shi_v3", meaning: "zhì，标记、记号", example: "公拆袄，出珠授之，封识宛然", source: "《记王忠肃公翱事》"),
        ], examNote: "通「志」(记住)读 zhì，是难点。"),
        ClassicalWord(id: "cw_qian", word: "迁", category: "实词", senses: [
            ClassicalSense(id: "qian1", meaning: "调动官职（升迁或贬谪）", example: "迁客骚人，多会于此", source: "《岳阳楼记》"),
            ClassicalSense(id: "qian2", meaning: "升迁、升任", example: "再迁为太史令", source: "《张衡传》"),
            ClassicalSense(id: "qian3", meaning: "迁移、变迁", example: "战、守、迁皆不及施", source: "《〈指南录〉后序》"),
        ], examNote: "「左迁」是贬官，「迁」亦可指升迁，须据语境辨。"),
    ]

    // 文言对译·逐字解谜（每句揭示句式 / 活用 / 通假，直通翻译采分点）
    static let sentences: [ClassicalSentence] = [
        ClassicalSentence(id: "cs_qing", source: "《劝学》",
            tokens: [
                GlossToken(id: "t1", text: "青", gloss: "靛青(染料)"),
                GlossToken(id: "t2", text: "，", gloss: ""),
                GlossToken(id: "t3", text: "取之", gloss: "提取它"),
                GlossToken(id: "t4", text: "于蓝", gloss: "从蓝草中(状语后置)"),
                GlossToken(id: "t5", text: "，", gloss: ""),
                GlossToken(id: "t6", text: "而", gloss: "却(表转折)"),
                GlossToken(id: "t7", text: "青于蓝", gloss: "比蓝草更青(于：比)"),
            ],
            translation: "靛青，是从蓝草中提取的，但(颜色)比蓝草更青。",
            examPoint: "「于蓝」状语后置(应为『于蓝取之』)，翻译要调整语序；后一「于」表比较，译「比」。"),
        ClassicalSentence(id: "cs_shi", source: "《师说》",
            tokens: [
                GlossToken(id: "s1", text: "师者", gloss: "老师(者：表停顿)"),
                GlossToken(id: "s2", text: "，", gloss: ""),
                GlossToken(id: "s3", text: "所以", gloss: "用来…的"),
                GlossToken(id: "s4", text: "传道", gloss: "传授道理"),
                GlossToken(id: "s5", text: "受业", gloss: "教授学业(受：通『授』)"),
                GlossToken(id: "s6", text: "解惑", gloss: "解答疑惑"),
                GlossToken(id: "s7", text: "也", gloss: "表判断"),
            ],
            translation: "老师，是用来传授道理、教授学业、解答疑惑的人。",
            examPoint: "「者…也」判断句；「所以」译「用来…的」；「受」通「授」，通假必须译出。"),
        ClassicalSentence(id: "cs_jin", source: "《烛之武退秦师》",
            tokens: [
                GlossToken(id: "j1", text: "夫", gloss: "发语词，不译"),
                GlossToken(id: "j2", text: "晋", gloss: "晋国"),
                GlossToken(id: "j3", text: "，", gloss: ""),
                GlossToken(id: "j4", text: "何厌", gloss: "什么满足(厌：满足)"),
                GlossToken(id: "j5", text: "之", gloss: "宾语前置的标志"),
                GlossToken(id: "j6", text: "有", gloss: "有"),
            ],
            translation: "晋国，哪里有满足的时候呢？",
            examPoint: "「何厌之有」即「有何厌」，宾语前置，「之」是标志；「厌」译「满足」，非「厌恶」。"),
        ClassicalSentence(id: "cs_yue", source: "《岳阳楼记》",
            tokens: [
                GlossToken(id: "y1", text: "不以", gloss: "不因为(以：因为)"),
                GlossToken(id: "y2", text: "物", gloss: "外物(的好坏)"),
                GlossToken(id: "y3", text: "喜", gloss: "高兴"),
                GlossToken(id: "y4", text: "，", gloss: ""),
                GlossToken(id: "y5", text: "不以", gloss: "不因为"),
                GlossToken(id: "y6", text: "己", gloss: "自己(的得失)"),
                GlossToken(id: "y7", text: "悲", gloss: "悲伤"),
            ],
            translation: "不因外物(的好坏)和自己(的得失)而或喜或悲。",
            examPoint: "互文见义，须把上下句合并理解，不可拆成两件事；「以」译「因为」。"),
        ClassicalSentence(id: "cs_ma", source: "《马说》",
            tokens: [
                GlossToken(id: "m1", text: "马之千里者", gloss: "日行千里的马(定语后置)"),
                GlossToken(id: "m2", text: "，", gloss: ""),
                GlossToken(id: "m3", text: "一食", gloss: "吃一顿"),
                GlossToken(id: "m4", text: "或", gloss: "有时"),
                GlossToken(id: "m5", text: "尽", gloss: "吃尽"),
                GlossToken(id: "m6", text: "粟一石", gloss: "一石粮食"),
            ],
            translation: "日行千里的马，吃一顿有时能吃尽一石粮食。",
            examPoint: "「马之千里者」定语后置(即『千里马』)；「或」译「有时」，非「或者」。"),
        ClassicalSentence(id: "cs_hong", source: "《鸿门宴》",
            tokens: [
                GlossToken(id: "h1", text: "沛公", gloss: "刘邦"),
                GlossToken(id: "h2", text: "军", gloss: "驻军(名词作动词)"),
                GlossToken(id: "h3", text: "霸上", gloss: "(在)霸上(省略『于』)"),
            ],
            translation: "刘邦(率军)驻扎在霸上。",
            examPoint: "「军」名词作动词，译「驻军 / 驻扎」；「军霸上」省略介词「于」，是省略句。"),
    ]
}
