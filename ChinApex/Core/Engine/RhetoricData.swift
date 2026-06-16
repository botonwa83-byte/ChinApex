import Foundation

// MARK: - 修辞对比卡（AI 预置精彩范例：原创改写，效果说明对接赏析/语用考点）

enum RhetoricData {
    static let cards: [RhetoricCard] = [
        RhetoricCard(id: "rh_time", plain: "时间过得快", spells: [
            RhetoricSpell(id: "time_a", device: "比喻",
                sentence: "时光像握不住的流沙，从指缝间悄悄漏尽。",
                effect: "把抽象的「快」化为可见的流沙，化虚为实，可触可感。"),
            RhetoricSpell(id: "time_b", device: "拟人",
                sentence: "时间踮着脚尖溜走，连一声招呼也不打。",
                effect: "赋时间以人的动作神态，亲切之中暗藏怅惘。"),
            RhetoricSpell(id: "time_c", device: "夸张",
                sentence: "一眨眼，十年就从眉梢滑了过去。",
                effect: "以极言之短突出流逝之疾，强化惊心之感。"),
        ]),
        RhetoricCard(id: "rh_road", plain: "这条路很长", spells: [
            RhetoricSpell(id: "road_a", device: "比喻",
                sentence: "这条路像一条没有尽头的灰绸带，一直铺到天边。",
                effect: "以绸带喻路，把「长」转成可见的画面，形象鲜明。"),
            RhetoricSpell(id: "road_b", device: "夸张",
                sentence: "走了仿佛一个世纪，路还在脚下不停地生长。",
                effect: "夸大行程与时间，凸显跋涉的漫长与疲惫。"),
        ]),
        RhetoricCard(id: "rh_spring", plain: "春天来了，万物复苏", spells: [
            RhetoricSpell(id: "spring_a", device: "拟人",
                sentence: "春天揉了揉惺忪的眼睛，把绿色一笔一笔涂满山野。",
                effect: "把季节写成苏醒的人，画面灵动，富有生机。"),
            RhetoricSpell(id: "spring_b", device: "排比",
                sentence: "草绿了，花开了，溪水也叮叮咚咚地唱起歌来了。",
                effect: "三句铺排，层层渲染，写尽春的蓬勃气象。"),
        ]),
        RhetoricCard(id: "rh_happy", plain: "他很高兴", spells: [
            RhetoricSpell(id: "happy_a", device: "夸张",
                sentence: "他高兴得几乎要从地上跳到云里去。",
                effect: "夸大情态，把喜悦推向极致，富有感染力。"),
            RhetoricSpell(id: "happy_b", device: "比喻",
                sentence: "他的笑像三月的暖阳，一下子照亮了整间屋子。",
                effect: "以暖阳喻笑，温度与亮度俱出，可感可触。"),
        ]),
        RhetoricCard(id: "rh_quiet", plain: "夜晚很安静", spells: [
            RhetoricSpell(id: "quiet_a", device: "拟人",
                sentence: "夜把喧嚣轻轻收进口袋，整座城市都屏住了呼吸。",
                effect: "化静为动，「屏息」反衬出寂静的深沉。"),
            RhetoricSpell(id: "quiet_b", device: "通感",
                sentence: "静得能听见月光落在窗台上的声音。",
                effect: "以听觉写视觉，让「静」被「听见」，新奇而深邃。"),
        ]),
        RhetoricCard(id: "rh_flower", plain: "这朵花很美", spells: [
            RhetoricSpell(id: "flower_a", device: "比喻",
                sentence: "那朵花像一团燃烧的晚霞，停在枝头不肯散去。",
                effect: "以晚霞喻花，色彩与姿态俱现，画面绚烂。"),
            RhetoricSpell(id: "flower_b", device: "拟人",
                sentence: "那朵花歪着头，对每一个路过的人轻轻地笑。",
                effect: "赋花以神态，娇憨可爱，更见生趣。"),
        ]),
        RhetoricCard(id: "rh_miss", plain: "我很想念家乡", spells: [
            RhetoricSpell(id: "miss_a", device: "比喻",
                sentence: "思念是一根看不见的线，一头系着我，一头系着远方的炊烟。",
                effect: "化无形为有形，把牵挂写得具体可感。"),
            RhetoricSpell(id: "miss_b", device: "反复",
                sentence: "想家了，真的想家了，连做梦都梦见门口那棵老槐树。",
                effect: "反复咏叹，情感层层加重，缠绵而真切。"),
        ]),
        RhetoricCard(id: "rh_brave", plain: "困难再多也不怕", spells: [
            RhetoricSpell(id: "brave_a", device: "排比",
                sentence: "风来，我迎风；雨来，我顶雨；山挡在前，我便翻山。",
                effect: "排比层进，气势如虹，尽显坚定无畏。"),
            RhetoricSpell(id: "brave_b", device: "反问",
                sentence: "区区几道坎，又怎能拦得住一颗向前的心？",
                effect: "以问代答，语气更坚决，态度不容置疑。"),
        ]),
        RhetoricCard(id: "rh_book", plain: "这本书很有价值", spells: [
            RhetoricSpell(id: "book_a", device: "比喻",
                sentence: "这本书像一盏灯，照亮了我心里许久未明的角落。",
                effect: "以灯喻书，把启迪之功写得具象可感。"),
            RhetoricSpell(id: "book_b", device: "夸张",
                sentence: "读完它，仿佛一夜之间多活了几十年的见识。",
                effect: "夸大收获，凸显这本书分量之重。"),
        ]),
        RhetoricCard(id: "rh_autumn", plain: "秋天到了，树叶落了", spells: [
            RhetoricSpell(id: "autumn_a", device: "拟人",
                sentence: "秋风一声令下，叶子们纷纷松了手，打着旋儿回到大地。",
                effect: "赋落叶以动作，凋零之中反见从容。"),
            RhetoricSpell(id: "autumn_b", device: "对偶",
                sentence: "寒霜染红枫，冷露凋黄叶。",
                effect: "句式整齐，对仗工稳，色彩对照鲜明。"),
            RhetoricSpell(id: "autumn_c", device: "比喻",
                sentence: "一片片落叶像疲倦的蝴蝶，慢慢飘向泥土的怀抱。",
                effect: "以蝶喻叶，凄美而轻盈，化萧瑟为诗意。"),
        ]),
        RhetoricCard(id: "rh_dish", plain: "这道菜很好吃", spells: [
            RhetoricSpell(id: "dish_a", device: "夸张",
                sentence: "这道菜一上桌，香气就先把人的魂儿勾走了一半。",
                effect: "夸大香气的诱惑，未尝其味先夺其神，引人垂涎。"),
            RhetoricSpell(id: "dish_b", device: "比喻",
                sentence: "一口下去，鲜得像把整个春天的鲜嫩都嚼碎在了舌尖。",
                effect: "以「春天的鲜嫩」喻味，化味觉为可感的画面，新鲜可触。"),
        ]),
        RhetoricCard(id: "rh_cherish", plain: "我们要珍惜时间", spells: [
            RhetoricSpell(id: "cherish_a", device: "引用",
                sentence: "正如古人所叹「一寸光阴一寸金」，时间一去，便再不回头。",
                effect: "引用名句增强说服力与文化底蕴，是议论文常用的论证手法。"),
            RhetoricSpell(id: "cherish_b", device: "设问",
                sentence: "时间为何如此宝贵？因为它从不为任何人停留一秒。",
                effect: "自问自答，引发思考，使道理的呈现更有波澜、更醒目。"),
        ]),
        RhetoricCard(id: "rh_toil", plain: "他工作很辛苦", spells: [
            RhetoricSpell(id: "toil_a", device: "借代",
                sentence: "为了这个家，他的双手磨出了一层又一层老茧。",
                effect: "以「老茧」这一特征借代辛劳，以局部见全貌，含蓄而有力。"),
            RhetoricSpell(id: "toil_b", device: "夸张",
                sentence: "他恨不得把一天掰成四十八小时来用。",
                effect: "夸大对时间的需求，凸显忙碌与拼命。"),
        ]),
        RhetoricCard(id: "rh_fail", plain: "考试失利后他并不气馁", spells: [
            RhetoricSpell(id: "fail_a", device: "比喻",
                sentence: "这次失利，不过是漫长航程里的一阵逆风罢了。",
                effect: "以「逆风」喻挫折，化大为小，写出他的豁达与从容。"),
            RhetoricSpell(id: "fail_b", device: "对比",
                sentence: "别人因一次失利而萎靡不振，他却把它当作下一程的起跑线。",
                effect: "一萎靡、一奋起的对比，鲜明地衬托出他的坚韧。"),
        ]),
        RhetoricCard(id: "rh_hot", plain: "夏天的中午很热", spells: [
            RhetoricSpell(id: "hot_a", device: "夸张",
                sentence: "太阳像是下了狠心，要把整条街都烤化。",
                effect: "夸张兼拟人，把酷热写到极致，如在目前。"),
            RhetoricSpell(id: "hot_b", device: "通感",
                sentence: "蝉声聒得人耳朵里都仿佛冒出了热气。",
                effect: "以触觉(热)写听觉(蝉声)，通感写尽烦躁难耐的暑热。"),
        ]),
        RhetoricCard(id: "rh_home", plain: "家乡的变化很大", spells: [
            RhetoricSpell(id: "home_a", device: "对比",
                sentence: "从前的泥泞小路，如今铺成了宽阔平整的柏油大道。",
                effect: "今昔对比，变化一目了然，最见说服力。"),
            RhetoricSpell(id: "home_b", device: "排比",
                sentence: "楼高了，路宽了，人们脸上的笑容也比从前更舒展了。",
                effect: "排比铺陈，从物到人，层层写出家乡的崭新面貌。"),
        ]),
    ]

    /// 全部出现过的修辞手法（供「猜修辞」给出候选）。
    static let allDevices: [String] = {
        var seen: [String] = []
        for c in cards { for s in c.spells where !seen.contains(s.device) { seen.append(s.device) } }
        return seen
    }()
}
