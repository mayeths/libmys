---
name: deliverables
description: >-
  控制和提高 Agent 生成内容（交付物）的品味TASTE，包括展示(Powerpoint Slides相关)、绘图(matplotlib相关)等。
---

This is user skill "deliverables". Last modified: 2026-12-10.

### 绘图的Taste

> Use when making figures for meetings, slides, reports or papers, and when reviewing a figure another agent made.

Principle：图只负责让读者看清关键数据，演讲者负责提供解释、口径和结论。

作图应当考虑两种产出：图和 Speaker Note（推荐配套生成）。图让读者看清数据，而解释、口径和结论由演讲者提供。Speaker Note为写给演讲者看的中文要点列表，按本图核心结论、配置、要注意的点、解释等优先级排列。交付时Speaker Note贴在Agent回复中，文件作为存档。

1. 作图前思考：
    - 读者注意力有限，本图要展示什么内容？是否有一到两个核心要点？希望读者看出的多个要点写入 Speaker Note，由演讲者提示。
    - 哪些细节应由演讲者口述？如 Agent 习惯产生的防御性文字、详细的测试环境与方法、各类标注、计时口径、测试次数等，这些对于读者是无效信息，应写入 Speaker Note。
    - 信息过多时，是否应拆分为多张图？图本身只保留看懂数据所必需的文字。
2. Wording: 使用行业大同行的能理解的词（不是做你这个方向，但拥有相关知识背景的人，例如高性能计算领域的人都理解Latency，Bandwidth，End-to-End等），禁止使用过于简单的单个短词或奥涩难懂的词语汇浓缩某些过多含义。
3. Title: 标题是一个完整、自然的短语，说明图展示的内容，如“Allreduce Latency per Iteration”“End-to-End Time Comparison Among XX Solvers”。图内标题默认使用 Regular 字重。结论和要点写入 Speaker Note，由演讲者点出。禁止在标题中使用逗号罗列为长句。
4. Legend: 拒绝在图例中塞入箭头、括号等符号。
    - 数据 Series 的图例应当裁剪式地得到：列出每一个 Series 涉及的概念，删去区分度低的修饰概念（放入 Speaker Note），所有 Series 都相同且已写入标题的修饰概念也可删去，但必须保留说明这条线是什么的主体（如 UCC、NCCL）。每一项一般保留两个概念，最多三到四个。
    - 如标题为“PyTorch 2.14 Allreduce Latency”时，三个 Series 的 Legend 文本为 “PyTorch 2.14 NCCL -> Our Backend (Sync mode)”“PyTorch 2.14 NCCL -> Our Backend (Async mode)”“PyTorch 2.14 NCCL (stock)”应裁剪为“Our Backend Sync”“Our Backend Async”“NCCL”。
5. Axis Label: 除了数值单位可使用括号，其他时候拒绝塞入符号和括号。如“NCCL time / UCC time (>1: UCC faster)”中大部分是低价值信息，写作“Speedup over NCCL”即可。
6. Font Size: 字号决定读者能否看清数据。同一张图尽量只用两种相差不大的整数字号，最多三种。字号大小默认以单张图宽 4.2 英寸时仍清晰可读为准，多张子图时每张子图都按这一标准。默认两档推荐：**Title `11 pt`，其余（Axis Label / Tick / Legend）统一 `10 pt`**（多子图总标题可略大至 `12 pt`）。
7. Font Family: 提供 Sans-serif（默认，现代汇报/PPT/常规图表）与 Serif（衬线风格，显式要求时）两套方案：
   - Sans-serif（黑体方案）：英文、数字及符号字体优先级为 `Arial > Helvetica > Inter 18pt`，中文字体优先级为 `微软雅黑 (Microsoft YaHei) > 苹方 (PingFang SC) > MiSans`。
     - `["Arial", "Helvetica", "Inter 18pt", "Microsoft YaHei", "PingFang SC", "MiSans", "DejaVu Sans"]`。
   - Serif（衬线方案）：英文、数字及符号字体优先级为 `Times New Roman > STIX Two Text`，中文优先级为 `宋体 (SimSun) > Songti SC > 思源宋体 (Noto Serif SC)`。
     - `["Times New Roman", "STIX Two Text", "SimSun", "Songti SC", "Noto Serif SC", "DejaVu Serif"]`。
   - 字体搜索与加载路径顺序：
     1. Office `DFonts` 目录：`/Applications/Microsoft PowerPoint.app/Contents/Resources/DFonts/`（如 `msyh.ttc`、`Simsun.ttc`、`times.ttf` 等）；
     2. 系统字体库（macOS `/System/Library/Fonts` 与 `/Library/Fonts`；Windows `C:\Windows\Fonts`；Linux `/usr/share/fonts` 与 `~/.local/share/fonts`）；
     3. 本 skill 目录的 `fonts/`：
        - Sans-serif：`Inter_18pt-{Regular,SemiBold}.ttf` 与裁剪版中文字体 `MiSans-{Regular,Demibold}.ttf`；
        - Serif：裁剪版中文字体 `NotoSerifSC-{Regular,SemiBold}.ttf`；
        - 裁剪口径均为 GB2312 + 通用规范汉字表 8105 字 + 科研常用符号（拉丁/希腊字母、标点、数学符号与箭头）。粗体字重均采用了 `semibold` / 600 字重。
   - matplotlib 使用时通过 `font_manager.fontManager.addfont(...)` 按上述路径顺序注册对应 `.ttf`/`.otf`/`.ttc`，按本机实际可用字体过滤后，赋给 `plt.rcParams["font.family"]`。另外，只设 `font.sans-serif` 或 `font.serif` 将不会触发回退。
8. Frame: 默认情况保留坐标轴完整的四边框，而不仅仅只保留左边和下边。
9. Size: 单张图默认宽 4.2 英寸，宽高比 4:3（即 4.2 x 3.15 英寸），DPI 300。
10. Grid: 多张子图按以下方式排布，每张子图仍按单图的可读性要求处理，尺寸见各项。多张子图时用一个总标题加各自的分图标题，单图只用一个标题。
    - 单图：一张图讲一件事，4.2 x 3.15 英寸。
    - 主图加辅助子图：在主图下方补充同一组数据的另一个视角（如加速比、差值），与主图共享横轴，高度约为主图的 2/3；主图本身仍保持 4.2 x 3.15 英寸。
    - 左右并排：同一指标在两种条件下的对比，整图以跨双栏学术论文的可阅读性考虑，每张子图保持 4.2 英寸宽。各自Title使用(a), (b), (c)分为子图。
    - 上下并排：共享横轴的几组数据，每张子图保持 4.2 x 3.15 英寸。各自Title使用(a), (b), (c)分为子图。
    - 组合：如多左右并排、上下并排、带辅助子图等，按以上各项组合。各自Title使用(a), (b), (c)分为子图。
    - 拆成独立的图：不需要直接对比的数据不硬排在一起，每张按单图处理。
11. Color: 同一个对象在所有图中保持同一种颜色。折线图和柱状图配色默认按以下选择，柱状图等大面积填充可用同色加透明度，并配深色描边。对于无法覆盖的情况，可自主考虑。
    - 默认使用 Okabe-Ito：blue #0072B2、vermillion #D55E00、bluish green #009E73、orange #E69F00、sky blue #56B4E9、reddish purple #CC79A7、yellow #F0E442、black #000000。
    - 图中有一个明确主角时使用 Highlight：主角使用 Okabe-Ito 的 blue #0072B2，同一主角的变体使用 sky blue #56B4E9，参照依次使用 gray #444444、#888888、#BBBBBB。
    - 数据 Series 过多或颜色不够、需要更柔和时使用 Tol Muted：rose #CC6677、indigo #332288、sand #DDCC77、green #117733、cyan #88CCEE、wine #882255、teal #44AA99、olive #999933、purple #AA4499。
    - 热力图中以基准为中心的值（如加速比）用发散色 Tol BuRd，从低到高：#2166AC、#4393C3、#92C5DE、#D1E5F0、#F7F7F7、#FDDBC7、#F4A582、#D6604D、#B2182B，白色 #F7F7F7 对应基准，缺失数据用 #FFEE99。

### PPT Slides的Taste

> Use when making powerpoint slides.

Principle：一页Slide只服务一个主题，最多讲两件事。

什么是一件事？完全服务于Title能塞下的概念。对于一行Title塞不下的概念，拆成两页。与绘图一致，配套产出 Speaker Note，将背景铺垫、防御性文字、实验细节与口述过渡放入 Speaker Note，页面只保留听众看懂本页所必需的信息。

1. 制作前思考：
    - 读者注意力有限，本页要展示什么内容？
    - 哪些细节应由演讲者口述？如 Agent 习惯产生的防御性文字、详细的测试环境与方法、各类标注、计时口径、测试次数等，这些对于读者是无效信息，应写入 Speaker Note。
    - 信息过多时，是否应拆分为多页？
2. Template: 模板见本 skill 目录的 `templates/` 子目录。
    - SlideTS: `Tsinghua TH-HPCA Group Template.pptx`, 标准画布 16:9（13.33 x 7.50 英寸），适合Tsinghua Weekly组会与学术汇报等。
    - SlideNV: `NVIDIA Qingchun Team Template.pptx`, 超大画布 16:9（40.00 x 22.50 英寸，标准宽屏的 3 倍），适合以 NVIDIA 身份汇报。
    - 若无指定，默认使用 SlideTS 模板。若无指定，Font Family、Font Size等默认使用模板内设置。
    - 插图尺寸、字体大小等按所选模板的画布尺寸等比适配。
    - 模板复用纪律：修改封面、致谢等预置页时，按原段落槽位逐行保形替换（只改 `run.text`），严禁清空重构或把多行揉成一行；正文页直接继承母版 `Title` 原生颜色与字号，清理多余占位符时保留 `SLIDE_NUMBER` 与 `FOOTER`。
3. Page Type: 先确定结构页与整份 PPT 的主基调（Top-down），内容页逐页按表达目的灵活混用。
    - 结构页（`Cover` / `Agenda & Section` / `Closing`）：
        - `Cover`（封面）与 `Closing`（致谢）：严格保形复用模板预置页（`SlideTS` 封面标题用 `44pt`）。
        - `Agenda & Section`（目录提纲 / 章节过渡）：单独使用 `Agenda`（`SlideTS` 模板已内置 `Layout[3]`，32pt 无项目符号）/ `Section Header` 版式；Agenda 页即将进入的章节使用 `Bold Black`，其余章节使用 `Gray Regular`。
    - Talk Page (叙事驱动，常见于大会报告、答辩、正式分享、阶段总结页)
        - 结论先行、强 Takeaway：Title 直接点明主题或核心结论，画面以 Visual 与量化短语为主（单页要点尽量不超过 3 条，不写完整段落），把细节口述留给 Speaker Note。
        - Takeaway 类似于 Subtitle，塞下比 Title 更多的关键要点。
        - 一页只谈一件事，如背景页、动机页、挑战页、整体方案页等。
        - 不堆砌未整理的原始数据表或中间试错过程，可多页共用同一母题标题，每页推进一个子论点。
    - Discussion Page (内容驱动，常见于组会进展、周会汇报、方案评审、合作方技术对接等)
        - 显式交代实验口径与关键现象：允许将测试配置、现象对比、备选方案权衡、核心代码/截图或待拍板的开放问题直接上屏，方便听众盯着页面讨论。
        - 信息密度可适度提高，但一页只谈一到两件事。若某件事内容太少，则去与另一页合并，或将另一页的内容搬过来。
4. Font Family: Office 套件、PowerPoint 等应用已自带对应的字体包，如 `/Applications/Microsoft PowerPoint.app/Contents/Resources/DFonts/msyh.ttc`。
    - SlideTS: 使用 `Arial + 微软雅黑`（模板主题默认东亚字体为 `Arial`，脚本生成时建议显式指定英文 `Arial`、中文 `Microsoft YaHei`，避免跨平台回退不一致）。
    - SlideNV: 英文已内嵌 `NVIDIA Sans`（中文可配微软雅黑）。
    - 若 Template 或 Slides 未存在预定义字体，则使用 `Arial + 微软雅黑`。
5. Font Size: 字号决定投影仪前的读者能否看清内容。除了标题使用独立的 Heading 字体大小，提供 **Large** 与 **Default** 两套离散字号档位，**每一页只选其中一套使用，严禁跨套混用**，也禁止发明档位外的中间字号（如 19、17、15）；**在选定档位后，若本页只用两个字号，只允许使用相邻的两档**（如 `Large` 档只许 `24+20` 或 `20+16`，`Default` 档只许 `18+16` 或 `16+14`，禁止跳档如 `24+16` 或 `18+14`）；塞不下时优先精简文案或拆页，不得跳过主体字号直接用最小档冒充正文。图下方的 Caption / Description 默认居中对齐于对应 Visual，Takeaway 居中或左对齐。
    - 表格字号：尽量落在所选档位内（常规表 `16`，高密度大表 `14`，仅多栏极窄小表允许下探至 `12`）。
    - SlideTS (13.33 x 7.50 in):
        - Cover Title: `44`; Agenda: `32`; Section: `28`.
        - Large 档（常用于 Talk Page / 精炼页）: `24` (Takeaway) / `20` (Body & Description) / `16` (Short Caption).
        - Default 档（常用于 Discussion Page / 信息较密页）: `18` (Takeaway / Body) / `16` (Small Body / Description) / `14` (Caption & Footnote).
    - SlideNV (40.00 x 22.50 in，按 3x 比例换算):
        - Large 档: `72` / `60` / `48`.
        - Default 档: `54` / `48` / `42`.
6. Title: 用一行完整短语说清本页唯一主题，不用逗号、不折行、不堆砌多个概念。
7. Layout: 每页最多 1–2 个主体信息区块（不含标题、Takeaway 条与简短图注）。
    - 禁止满屏塞入 3–4 个花哨纯文字小卡片或密集长段文字。
    - 优先从以下内容版式中选取（其中 `Visual` 泛指曲线图、架构图、表格、截图等展示内容）：
    - `Top_Takeaway_Bottom_Visual`：结论先行，上方粗体 1–2 行 Takeaway，下方放架构图、对比表、多图等 Visual；Visual 下方可按需附简短 Description（Optional，2~4 行）。
    - `Top_Visual_Bottom_Takeaway`：证据先行、底部收束，上方放主 Visual，底部用粗体 1–2 行 Takeaway 一锤定音；Visual 与 Takeaway 之间可按需附简短 Description（Optional）。
    - `Left_Text_Right_Visual`：左右两栏，左侧列文字核心要点或机制拆解，右侧放图、表等内容物。
    - `Right_Text_Left_Visual`：左图右文；当上一页为 `Left_Text_Right_Visual` 时用于下一页交替变换节奏。
    - `Top_Text_Bottom_Visual`：上方 20%–30% 放 Bulletpoint，下方 55%–65% 放图、表及简短图注。
    - `Multi_Visual_Grid`：2 / 3 / 4 列图文并排（可选顶部一行 Takeaway），每列严格统一为「图/表 + 简短 Caption」，用于案例图展或方案对照。
    - `Full_Visual_Layout`：Title 下方整块铺满单张高密度大表或全景架构图。
    - `Text_Layout`：用于目录提纲、未来计划页等。
8. Color: 一切正文默认纯黑色。
    - **默认强调一律使用 `Bold Black`（`#000000`）**；整句已加粗的 Takeaway 默认纯黑，不无故局部染红。
    - 彩色加粗必须有明确语义才允许使用：`Bold Dark Red`（`#A8001F`）**仅用于痛点、瓶颈、警示或最关键的异常数据**；`Bold Dark Green`（`#4B6C38`）**仅用于正向收益或改进结果**。另有备用 `Bold Dark Orange`（`#9A4C02`）、`Bold Dark Blue`（`#1A7A92`）。
    - 需要两种强调色时，从 `Bold Black` / `Bold Dark Red` / `Bold Dark Green` 中选择两个，或使用 `Bold Dark Orange` + `Bold Dark Blue`。
    - 尽最大可能不使用三种以上强调色（如打算用太多颜色时，不如统一单色 `Bold Black`），除非要与 Visual Shape（如实验图的 Legend 色）进行一对一匹配。
    - 本条款不负责结构图等 Visual Shape 内的 Text Shape。
9. Table: 默认采用学术三线表（白底无填充、纯黑文字、无多余内部网格线与彩色斑马纹），具体模板复用方式待定。
10. Implementation Redlines (`python-pptx`):
    - **Never use decorative cards / Bento boxes**：禁止用带浅色底填充、边框、圆角或阴影的矩形“卡片”包裹正文、要点或目录项；信息分组与层级一律靠留白、对齐、字号与加粗实现，不靠画框硬隔开。
    - 正文列表优先复用并缩放母版原生 Placeholder（`idx=1`，自带原生 bullet、悬挂缩进与无阴影）；自由文字（Caption / Takeaway）用真正的 `add_textbox()`；**禁止用 `add_shape(RECTANGLE)` 冒充文本框**（会触发模板主题 Drop Shadow 阴影）。
    - 复用 `SlideTS` 工具箱里的纯矢量/文本组件时（全部无外部 `rId` 引用），可直接 `deepcopy` 到目标页并重编号 `<p:cNvPr id>`；若需高频调用特定组件，建议在 PowerPoint 选择窗格中赋予固定名称便于按 `sp.name` 定位。
    - 遇到原 PPT 中的复杂矢量组合图（Group / `.emf`）无法直接提取单张位图时，留干净的虚线文字占位框（去除主题阴影），并在 Speaker Note 中注明原页码，待人工从原 PPT 复制覆盖，不硬拼碎片形状。
