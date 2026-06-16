import Foundation

// MARK: - 意象宇宙数据（诚信红线：诗句出处准确，释义基于通行解读）

enum ImageryData {
    static let all: [Imagery] = [
        Imagery(id: "im_moon", symbol: "月", name: "明月",
                meanings: ["思乡", "团圆", "清幽", "永恒之思"],
                lines: [
                    ImageryLine(line: "举头望明月，低头思故乡", source: "李白《静夜思》", emotion: "思乡"),
                    ImageryLine(line: "海上生明月，天涯共此时", source: "张九龄《望月怀远》", emotion: "团圆 · 共情"),
                    ImageryLine(line: "明月松间照，清泉石上流", source: "王维《山居秋暝》", emotion: "清幽"),
                    ImageryLine(line: "人生代代无穷已，江月年年望相似", source: "张若虚《春江花月夜》", emotion: "永恒哲思"),
                    ImageryLine(line: "我寄愁心与明月，随风直到夜郎西", source: "李白《闻王昌龄左迁…》", emotion: "寄托思念"),
                    ImageryLine(line: "但愿人长久，千里共婵娟", source: "苏轼《水调歌头》", emotion: "祝愿团圆")
                ],
                examNote: "古诗鉴赏高频意象。看到月，先问：是思乡、团圆，还是清幽、永恒？结合语境定情感，忌一律答『思乡』。",
                x: 0.50, y: 0.16),
        Imagery(id: "im_willow", symbol: "柳", name: "杨柳",
                meanings: ["离别", "挽留(谐音留)", "春景"],
                lines: [
                    ImageryLine(line: "昔我往矣，杨柳依依", source: "《诗经·采薇》", emotion: "离别 · 时光"),
                    ImageryLine(line: "渭城朝雨浥轻尘，客舍青青柳色新", source: "王维《送元二使安西》", emotion: "送别"),
                    ImageryLine(line: "今宵酒醒何处？杨柳岸，晓风残月", source: "柳永《雨霖铃》", emotion: "离愁"),
                    ImageryLine(line: "羌笛何须怨杨柳，春风不度玉门关", source: "王之涣《凉州词》", emotion: "怨别 · 边塞")
                ],
                examNote: "「柳」谐音「留」，多与送别相关。答题常落『以柳写离别不舍』。",
                x: 0.20, y: 0.30),
        Imagery(id: "im_cuckoo", symbol: "鹃", name: "杜鹃(子规)",
                meanings: ["哀怨", "思归", "凄凉"],
                lines: [
                    ImageryLine(line: "又闻子规啼夜月，愁空山", source: "李白《蜀道难》", emotion: "凄凉"),
                    ImageryLine(line: "庄生晓梦迷蝴蝶，望帝春心托杜鹃", source: "李商隐《锦瑟》", emotion: "哀怨"),
                    ImageryLine(line: "杜鹃啼血猿哀鸣", source: "白居易《琵琶行》", emotion: "悲苦"),
                    ImageryLine(line: "可堪孤馆闭春寒，杜鹃声里斜阳暮", source: "秦观《踏莎行》", emotion: "羁旅愁")
                ],
                examNote: "杜鹃啼声似『不如归去』，多写哀怨、思归、凄凉，常用于羁旅与悲情。",
                x: 0.34, y: 0.46),
        Imagery(id: "im_geese", symbol: "雁", name: "鸿雁",
                meanings: ["思乡", "书信", "孤旅", "壮阔"],
                lines: [
                    ImageryLine(line: "乡书何处达？归雁洛阳边", source: "王湾《次北固山下》", emotion: "思乡 · 家书"),
                    ImageryLine(line: "雁字回时，月满西楼", source: "李清照《一剪梅》", emotion: "盼信 · 思念"),
                    ImageryLine(line: "塞下秋来风景异，衡阳雁去无留意", source: "范仲淹《渔家傲》", emotion: "边塞思归"),
                    ImageryLine(line: "长风万里送秋雁，对此可以酣高楼", source: "李白《宣州谢朓楼饯别…》", emotion: "壮阔")
                ],
                examNote: "鸿雁传书，多寄思乡与家书之盼；秋雁南飞亦写边塞与孤旅。",
                x: 0.78, y: 0.24),
        Imagery(id: "im_chrys", symbol: "菊", name: "菊花",
                meanings: ["隐逸", "高洁", "孤傲", "重阳"],
                lines: [
                    ImageryLine(line: "采菊东篱下，悠然见南山", source: "陶渊明《饮酒》", emotion: "隐逸"),
                    ImageryLine(line: "待到重阳日，还来就菊花", source: "孟浩然《过故人庄》", emotion: "田园 · 重阳"),
                    ImageryLine(line: "宁可枝头抱香死，何曾吹落北风中", source: "郑思肖《寒菊》", emotion: "高洁气节"),
                    ImageryLine(line: "莫道不销魂，帘卷西风，人比黄花瘦", source: "李清照《醉花阴》", emotion: "相思憔悴")
                ],
                examNote: "菊象征隐逸与高洁(陶渊明)，亦关联重阳。注意黄花(菊)也可写憔悴相思。",
                x: 0.66, y: 0.58),
        Imagery(id: "im_plum", symbol: "梅", name: "梅花",
                meanings: ["高洁", "坚贞", "报春", "孤傲"],
                lines: [
                    ImageryLine(line: "墙角数枝梅，凌寒独自开", source: "王安石《梅花》", emotion: "坚贞"),
                    ImageryLine(line: "遥知不是雪，为有暗香来", source: "王安石《梅花》", emotion: "高洁"),
                    ImageryLine(line: "零落成泥碾作尘，只有香如故", source: "陆游《卜算子·咏梅》", emotion: "坚守气节"),
                    ImageryLine(line: "疏影横斜水清浅，暗香浮动月黄昏", source: "林逋《山园小梅》", emotion: "清雅孤高")
                ],
                examNote: "梅凌寒先开，象征高洁坚贞、不畏严寒，常用于咏物言志。",
                x: 0.84, y: 0.70),
        Imagery(id: "im_water", symbol: "水", name: "流水",
                meanings: ["时光流逝", "愁绪绵长", "阻隔"],
                lines: [
                    ImageryLine(line: "抽刀断水水更流，举杯销愁愁更愁", source: "李白《宣州谢朓楼饯别…》", emotion: "愁绪难断"),
                    ImageryLine(line: "问君能有几多愁？恰似一江春水向东流", source: "李煜《虞美人》", emotion: "愁之深广"),
                    ImageryLine(line: "逝者如斯夫，不舍昼夜", source: "《论语·子罕》", emotion: "时光流逝"),
                    ImageryLine(line: "无边落木萧萧下，不尽长江滚滚来", source: "杜甫《登高》", emotion: "时空 · 壮阔悲慨")
                ],
                examNote: "流水多喻时光流逝与愁绪绵长(化抽象为具体)。常考『以水喻愁』的妙处。",
                x: 0.46, y: 0.38),
        Imagery(id: "im_fallen", symbol: "落", name: "落花",
                meanings: ["伤春惜时", "生命无常", "无私奉献"],
                lines: [
                    ImageryLine(line: "夜来风雨声，花落知多少", source: "孟浩然《春晓》", emotion: "惜春"),
                    ImageryLine(line: "落红不是无情物，化作春泥更护花", source: "龚自珍《己亥杂诗》", emotion: "奉献"),
                    ImageryLine(line: "流水落花春去也，天上人间", source: "李煜《浪淘沙》", emotion: "亡国之哀"),
                    ImageryLine(line: "无可奈何花落去，似曾相识燕归来", source: "晏殊《浣溪沙》", emotion: "时光感伤")
                ],
                examNote: "落花多写伤春惜时、生命无常；龚自珍则翻出『奉献』新意。注意正反两解。",
                x: 0.30, y: 0.62),
        Imagery(id: "im_wine", symbol: "酒", name: "酒",
                meanings: ["豪情", "愁绪", "送别", "旷达"],
                lines: [
                    ImageryLine(line: "人生得意须尽欢，莫使金樽空对月", source: "李白《将进酒》", emotion: "豪情"),
                    ImageryLine(line: "劝君更尽一杯酒，西出阳关无故人", source: "王维《送元二使安西》", emotion: "送别"),
                    ImageryLine(line: "何以解忧？唯有杜康", source: "曹操《短歌行》", emotion: "借酒消忧"),
                    ImageryLine(line: "艰难苦恨繁霜鬓，潦倒新停浊酒杯", source: "杜甫《登高》", emotion: "潦倒")
                ],
                examNote: "酒可载豪情(李白)、消愁绪、寄送别。结合诗人处境判断情感色彩。",
                x: 0.50, y: 0.66),
        Imagery(id: "im_dusk", symbol: "夕", name: "夕阳(斜阳)",
                meanings: ["迟暮", "苍凉", "羁旅愁", "历史兴衰"],
                lines: [
                    ImageryLine(line: "夕阳无限好，只是近黄昏", source: "李商隐《登乐游原》", emotion: "迟暮"),
                    ImageryLine(line: "大漠孤烟直，长河落日圆", source: "王维《使至塞上》", emotion: "壮阔苍凉"),
                    ImageryLine(line: "夕阳西下，断肠人在天涯", source: "马致远《天净沙·秋思》", emotion: "羁旅愁"),
                    ImageryLine(line: "浮云游子意，落日故人情", source: "李白《送友人》", emotion: "惜别")
                ],
                examNote: "夕阳/落日多写迟暮、苍凉、思乡，亦可营造壮阔之境(王维)。",
                x: 0.84, y: 0.44),
        Imagery(id: "im_wutong", symbol: "桐", name: "梧桐",
                meanings: ["凄苦", "孤独", "离愁"],
                lines: [
                    ImageryLine(line: "梧桐更兼细雨，到黄昏、点点滴滴", source: "李清照《声声慢》", emotion: "凄苦"),
                    ImageryLine(line: "寂寞梧桐深院锁清秋", source: "李煜《相见欢》", emotion: "孤寂"),
                    ImageryLine(line: "春风桃李花开日，秋雨梧桐叶落时", source: "白居易《长恨歌》", emotion: "凄凉")
                ],
                examNote: "梧桐常与秋雨、深院相伴，渲染凄苦孤寂之境，是典型的悲情意象。",
                x: 0.16, y: 0.52),
        Imagery(id: "im_pine", symbol: "松", name: "松柏",
                meanings: ["坚贞", "气节", "高洁"],
                lines: [
                    ImageryLine(line: "岂不罹凝寒，松柏有本性", source: "刘桢《赠从弟》", emotion: "坚贞"),
                    ImageryLine(line: "岁寒，然后知松柏之后凋也", source: "《论语·子罕》", emotion: "气节"),
                    ImageryLine(line: "明月松间照，清泉石上流", source: "王维《山居秋暝》", emotion: "清幽高洁")
                ],
                examNote: "松柏经冬不凋，象征坚贞气节，咏物言志常用。",
                x: 0.16, y: 0.74),
        Imagery(id: "im_pavilion", symbol: "亭", name: "长亭",
                meanings: ["送别", "行旅", "思归"],
                lines: [
                    ImageryLine(line: "寒蝉凄切，对长亭晚", source: "柳永《雨霖铃》", emotion: "离别"),
                    ImageryLine(line: "何处是归程？长亭更短亭", source: "李白《菩萨蛮》", emotion: "行旅思归"),
                    ImageryLine(line: "长亭外，古道边，芳草碧连天", source: "李叔同《送别》", emotion: "离别")
                ],
                examNote: "长亭是古人送别之地，见『长亭』多与离别、行旅相关。",
                x: 0.55, y: 0.85),
        Imagery(id: "im_cloud", symbol: "云", name: "浮云",
                meanings: ["游子漂泊", "谗邪蔽日", "高远"],
                lines: [
                    ImageryLine(line: "浮云游子意，落日故人情", source: "李白《送友人》", emotion: "游子漂泊"),
                    ImageryLine(line: "总为浮云能蔽日，长安不见使人愁", source: "李白《登金陵凤凰台》", emotion: "谗邪蔽贤 · 忧国"),
                    ImageryLine(line: "不畏浮云遮望眼，自缘身在最高层", source: "王安石《登飞来峰》", emotion: "高瞻远瞩")
                ],
                examNote: "浮云可喻游子漂泊，也常喻奸邪蔽日(忧谗忧国)；王安石则反用作『不畏』。",
                x: 0.74, y: 0.16),
        Imagery(id: "im_bamboo", symbol: "竹", name: "竹",
                meanings: ["高洁", "气节", "虚心", "隐逸"],
                lines: [
                    ImageryLine(line: "独坐幽篁里，弹琴复长啸", source: "王维《竹里馆》", emotion: "隐逸清幽"),
                    ImageryLine(line: "咬定青山不放松，立根原在破岩中", source: "郑燮《竹石》", emotion: "坚韧"),
                    ImageryLine(line: "千磨万击还坚劲，任尔东西南北风", source: "郑燮《竹石》", emotion: "坚贞不屈"),
                    ImageryLine(line: "宁可食无肉，不可居无竹", source: "苏轼《于潜僧绿筠轩》", emotion: "高雅脱俗")
                ],
                examNote: "竹中空有节、经冬不凋，象征虚心、气节、高洁，常用于咏物言志。",
                x: 0.36, y: 0.80),
        Imagery(id: "im_lotus", symbol: "莲", name: "莲(荷)",
                meanings: ["高洁", "纯洁", "怜爱(谐音怜)"],
                lines: [
                    ImageryLine(line: "出淤泥而不染，濯清涟而不妖", source: "周敦颐《爱莲说》", emotion: "高洁自守"),
                    ImageryLine(line: "接天莲叶无穷碧，映日荷花别样红", source: "杨万里《晓出净慈寺送林子方》", emotion: "盛景明丽"),
                    ImageryLine(line: "小荷才露尖尖角，早有蜻蜓立上头", source: "杨万里《小池》", emotion: "初夏生趣"),
                    ImageryLine(line: "江南可采莲，莲叶何田田", source: "汉乐府《江南》", emotion: "采莲之乐")
                ],
                examNote: "莲「出淤泥而不染」，象征高洁；「莲」谐音「怜」，亦可写爱情怜惜。",
                x: 0.62, y: 0.32),
        Imagery(id: "im_snow", symbol: "雪", name: "雪",
                meanings: ["高洁", "壮阔", "酷寒", "纯净"],
                lines: [
                    ImageryLine(line: "忽如一夜春风来，千树万树梨花开", source: "岑参《白雪歌送武判官归京》", emotion: "奇丽壮美"),
                    ImageryLine(line: "孤舟蓑笠翁，独钓寒江雪", source: "柳宗元《江雪》", emotion: "孤高清绝"),
                    ImageryLine(line: "遥知不是雪，为有暗香来", source: "王安石《梅花》", emotion: "高洁"),
                    ImageryLine(line: "千里黄云白日曛，北风吹雁雪纷纷", source: "高适《别董大》", emotion: "苍凉送别")
                ],
                examNote: "雪多写高洁、壮阔或酷寒；边塞诗以雪写苦寒，咏物诗常以雪喻高洁。",
                x: 0.28, y: 0.14),
        Imagery(id: "im_grass", symbol: "草", name: "芳草",
                meanings: ["离愁绵远", "顽强生命力", "荒凉", "思乡"],
                lines: [
                    ImageryLine(line: "离离原上草，一岁一枯荣", source: "白居易《赋得古原草送别》", emotion: "生命力"),
                    ImageryLine(line: "又送王孙去，萋萋满别情", source: "白居易《赋得古原草送别》", emotion: "离别"),
                    ImageryLine(line: "晴川历历汉阳树，芳草萋萋鹦鹉洲", source: "崔颢《黄鹤楼》", emotion: "思乡"),
                    ImageryLine(line: "国破山河在，城春草木深", source: "杜甫《春望》", emotion: "荒凉")
                ],
                examNote: "芳草连绵不尽，多喻离愁别绪之绵远；亦写顽强生命力或荒芜之景。",
                x: 0.40, y: 0.56),
        Imagery(id: "im_flute", symbol: "笛", name: "笛声(羌笛)",
                meanings: ["思乡", "离愁", "边塞苦寒"],
                lines: [
                    ImageryLine(line: "羌笛何须怨杨柳，春风不度玉门关", source: "王之涣《凉州词》", emotion: "边塞怨别"),
                    ImageryLine(line: "谁家玉笛暗飞声，散入春风满洛城", source: "李白《春夜洛城闻笛》", emotion: "思乡"),
                    ImageryLine(line: "此夜曲中闻折柳，何人不起故园情", source: "李白《春夜洛城闻笛》", emotion: "故园情"),
                    ImageryLine(line: "黄鹤楼中吹玉笛，江城五月落梅花", source: "李白《与史郎中钦听黄鹤楼上吹笛》", emotion: "迁谪之愁")
                ],
                examNote: "笛声(尤羌笛)多在夜晚、边塞响起，常勾起思乡离愁；「闻折柳」即闻《折杨柳》曲，寓离别。",
                x: 0.70, y: 0.78),
        Imagery(id: "im_ape", symbol: "猿", name: "猿啼",
                meanings: ["悲愁", "凄厉", "羁旅哀伤"],
                lines: [
                    ImageryLine(line: "风急天高猿啸哀，渚清沙白鸟飞回", source: "杜甫《登高》", emotion: "悲凉"),
                    ImageryLine(line: "巴东三峡巫峡长，猿鸣三声泪沾裳", source: "郦道元《水经注·江水》", emotion: "悲苦"),
                    ImageryLine(line: "两岸猿声啼不住，轻舟已过万重山", source: "李白《早发白帝城》", emotion: "轻快(反衬)"),
                    ImageryLine(line: "杜鹃啼血猿哀鸣", source: "白居易《琵琶行》", emotion: "凄厉")
                ],
                examNote: "猿啼凄厉，多渲染悲愁哀伤；但李白「猿声啼不住」反衬行舟之轻快，须看语境。",
                x: 0.22, y: 0.44),
        Imagery(id: "im_redbean", symbol: "豆", name: "红豆",
                meanings: ["相思", "爱情", "思念"],
                lines: [
                    ImageryLine(line: "红豆生南国，春来发几枝", source: "王维《相思》", emotion: "相思"),
                    ImageryLine(line: "愿君多采撷，此物最相思", source: "王维《相思》", emotion: "寄托思念"),
                    ImageryLine(line: "玲珑骰子安红豆，入骨相思知不知", source: "温庭筠《南歌子词》", emotion: "刻骨相思"),
                    ImageryLine(line: "红豆不堪看，满眼相思泪", source: "牛希济《生查子》", emotion: "相思之泪")
                ],
                examNote: "红豆即相思子，是相思与爱情的典型象征，见红豆多写思念。",
                x: 0.60, y: 0.48),
        Imagery(id: "im_swallow", symbol: "燕", name: "燕",
                meanings: ["春景", "爱情双栖", "物是人非", "兴衰"],
                lines: [
                    ImageryLine(line: "几处早莺争暖树，谁家新燕啄春泥", source: "白居易《钱塘湖春行》", emotion: "早春生机"),
                    ImageryLine(line: "旧时王谢堂前燕，飞入寻常百姓家", source: "刘禹锡《乌衣巷》", emotion: "兴衰沧桑"),
                    ImageryLine(line: "无可奈何花落去，似曾相识燕归来", source: "晏殊《浣溪沙》", emotion: "物是人非"),
                    ImageryLine(line: "落花人独立，微雨燕双飞", source: "晏几道《临江仙》", emotion: "孤独(以双燕反衬)")
                ],
                examNote: "燕双飞多写爱情或反衬孤独；「王谢堂前燕」写朝代兴衰、物是人非。",
                x: 0.80, y: 0.58),
        Imagery(id: "im_partridge", symbol: "鸪", name: "鹧鸪",
                meanings: ["离愁别绪", "羁旅艰难", "思乡", "盛衰之叹"],
                lines: [
                    ImageryLine(line: "江晚正愁余，山深闻鹧鸪", source: "辛弃疾《菩萨蛮·书江西造口壁》", emotion: "愁苦"),
                    ImageryLine(line: "宫女如花满春殿，只今惟有鹧鸪飞", source: "李白《越中览古》", emotion: "盛衰之叹"),
                    ImageryLine(line: "游子乍闻征袖湿，佳人才唱翠眉低", source: "郑谷《鹧鸪》", emotion: "羁旅思乡"),
                    ImageryLine(line: "座中亦有江南客，莫向春风唱鹧鸪", source: "郑谷《席上贻歌者》", emotion: "离愁")
                ],
                examNote: "鹧鸪啼声似「行不得也哥哥」，多写离愁别绪、羁旅艰难与思乡。",
                x: 0.32, y: 0.38),
        Imagery(id: "im_cicada", symbol: "蝉", name: "蝉(寒蝉)",
                meanings: ["高洁", "悲凉", "离别", "幽愤"],
                lines: [
                    ImageryLine(line: "居高声自远，非是藉秋风", source: "虞世南《蝉》", emotion: "高洁自信"),
                    ImageryLine(line: "本以高难饱，徒劳恨费声", source: "李商隐《蝉》", emotion: "高洁困顿"),
                    ImageryLine(line: "寒蝉凄切，对长亭晚", source: "柳永《雨霖铃》", emotion: "离别凄凉"),
                    ImageryLine(line: "西陆蝉声唱，南冠客思深", source: "骆宾王《在狱咏蝉》", emotion: "幽愤思归")
                ],
                examNote: "蝉栖高饮露，常喻高洁(虞世南/李商隐)；「寒蝉」则多写悲凉离别(柳永)。",
                x: 0.56, y: 0.18),
        Imagery(id: "im_boat", symbol: "舟", name: "孤舟",
                meanings: ["漂泊", "孤独", "行旅", "归隐自在"],
                lines: [
                    ImageryLine(line: "孤舟蓑笠翁，独钓寒江雪", source: "柳宗元《江雪》", emotion: "孤高"),
                    ImageryLine(line: "仍怜故乡水，万里送行舟", source: "李白《渡荆门送别》", emotion: "思乡"),
                    ImageryLine(line: "亲朋无一字，老病有孤舟", source: "杜甫《登岳阳楼》", emotion: "漂泊孤苦"),
                    ImageryLine(line: "春潮带雨晚来急，野渡无人舟自横", source: "韦应物《滁州西涧》", emotion: "闲适自在")
                ],
                examNote: "舟多写漂泊行旅与孤独(孤舟)；「舟自横」则写归隐的闲适自在。",
                x: 0.48, y: 0.50),
        Imagery(id: "im_anvil", symbol: "砧", name: "捣衣(砧声)",
                meanings: ["思妇怀远", "游子思乡", "秋夜清冷"],
                lines: [
                    ImageryLine(line: "长安一片月，万户捣衣声", source: "李白《子夜吴歌·秋歌》", emotion: "思念征人"),
                    ImageryLine(line: "玉户帘中卷不去，捣衣砧上拂还来", source: "张若虚《春江花月夜》", emotion: "相思"),
                    ImageryLine(line: "寒衣处处催刀尺，白帝城高急暮砧", source: "杜甫《秋兴八首》", emotion: "秋思乡愁")
                ],
                examNote: "古人秋日捣衣制寒衣寄远，捣衣声(砧声)多写思妇怀远、游子思乡。",
                x: 0.26, y: 0.68),
        Imagery(id: "im_pass", symbol: "关", name: "关塞",
                meanings: ["边塞征戍", "思乡离别", "山河险阻"],
                lines: [
                    ImageryLine(line: "秦时明月汉时关，万里长征人未还", source: "王昌龄《出塞》", emotion: "征戍之苦"),
                    ImageryLine(line: "羌笛何须怨杨柳，春风不度玉门关", source: "王之涣《凉州词》", emotion: "边塞怨别"),
                    ImageryLine(line: "劝君更尽一杯酒，西出阳关无故人", source: "王维《送元二使安西》", emotion: "送别"),
                    ImageryLine(line: "雄关漫道真如铁，而今迈步从头越", source: "毛泽东《忆秦娥·娄山关》", emotion: "豪迈")
                ],
                examNote: "关(关塞)多写边塞征戍之苦、思乡离别(阳关)，或山河险阻。",
                x: 0.88, y: 0.32),
        Imagery(id: "im_candle", symbol: "烛", name: "烛(蜡炬)",
                meanings: ["相思", "离别", "时光", "清冷寂寥"],
                lines: [
                    ImageryLine(line: "春蚕到死丝方尽，蜡炬成灰泪始干", source: "李商隐《无题》", emotion: "相思"),
                    ImageryLine(line: "何当共剪西窗烛，却话巴山夜雨时", source: "李商隐《夜雨寄北》", emotion: "盼重逢"),
                    ImageryLine(line: "蜡烛有心还惜别，替人垂泪到天明", source: "杜牧《赠别》", emotion: "离别"),
                    ImageryLine(line: "银烛秋光冷画屏，轻罗小扇扑流萤", source: "杜牧《秋夕》", emotion: "清冷寂寥")
                ],
                examNote: "烛(蜡炬)多写相思、离别(替人垂泪)；「剪烛」表盼重逢夜话。",
                x: 0.72, y: 0.64)
    ]
}
