<div align="center">

<img src="assets/preview.png" alt="visual-taste-gate — 审美关卡 · Taste is a gate, not a gift." width="100%">

# visual-taste-gate · 审美关卡

**Taste is a gate, not a gift.**
**审美不是天赋，是可拆解、可评分、可检查的流程。**

**给 AI Agent 的视觉交付闸门 —— 出图前问三句，出图后打六维分，不到 7 分不许交。**

[English](#english) · [中文](#中文) · [MIT License](LICENSE) · [Issues](https://github.com/Leo98-sport/visual-taste-gate/issues)

</div>

---

## 这是什么 · What this is

一个 **Agent Skill**，装进 Claude Code / Codex / Cursor / WorkBuddy 后，你的 Agent 在交付任何视觉作品前，
会被强制过一道打分闸门：**概念关三问 → 六维度评分 → AI 味清单 → 一票否决 → 商品真实性关卡**。

A **quality gate for AI-generated visuals**. Install it as an Agent Skill and your agent has to clear a
scoring gate before it hands you anything: concept check → six-dimension scorecard → AI-slop checklist →
veto rules → product authenticity gate.

```bash
npx skills add https://github.com/Leo98-sport/visual-taste-gate --skill "visual-taste-gate"
```

---

## 和已有工具的区别 · How it differs

市面上已有几个同赛道技能，它们和本技能**解决的不是同一个问题**：

| | huashu-design · taste-skill · hallmark | **visual-taste-gate** |
|---|---|---|
| **解决什么** | 怎么做出**不像 AI** 的东西（生成侧） | 做出来了，**敢不敢交**（交付侧） |
| **管什么** | 风格系统、主题库、代码级反 slop | 概念是否成立、层级是否清楚、卖点是否可证 |
| **怎么判** | linter / 浏览器截图 / 主题规则 | **六维打分 + 一票否决**，附扣分点交付 |
| **卡在哪** | 生成过程中 | **交付前最后一米** |
| **电商商品图** | 基本不覆盖 | **商品真实性关卡**：结构/光影/文案对齐 |
| **中文文案** | 有限 | **两步法**：无字底图 + PIL 叠字，禁模型渲染中文 |

**三者互补，可同时安装**：前两者负责生成，本技能负责验收。

They are complementary, not competitors — install all three. The first two generate; this one decides what ships.

---

## 为什么需要它 · Why this exists

AI 出图的失败很少是「技术做不到」，更多是**判断标准缺失**。

Most AI image failures aren't about capability — they're about a missing standard of judgment.

| 症状 | 病因 | 处方 |
|---|---|---|
| 画面说不上哪里不对，就是不像高手做的 | 无判断标准 | 六维度打分 |
| 反复被否，改了方向还是不对 | 修的是执行，病根在概念 | 回概念关三问 |
| 出了很多图，说不清哪张能交付 | 无交付闸门 | 总评 ≥7 才许交付 |
| 一眼就是「AI 做的」 | 命中 AI 味指纹 | 14 条负面清单 |

**核心机制**：交付前强制过一道打分闸门，不达标就不交。

**Core mechanism**: a mandatory scoring gate before delivery. Below the line, nothing ships.

---

## 核心机制 · Core mechanism

| 机制 | 作用 |
|---|---|
| **概念关三问** | 出图前确认「这个设计说了什么」，避免做完工才发现方向错 |
| **六维度评分** | 概念 / 哲学一致性 / 视觉层级 / 细节执行 / 功能性 / 创新性，满分 10 |
| **AI 味负面清单** | 14 条命中即扣分项（渐变玻璃拟态、青紫配色、电路板 cliché……） |
| **一票否决规则** | 概念 ≤5 → 总评封顶 6.0；商品真实性硬伤 → 总评封顶 4.0，直接禁止交付 |
| **商品真实性关卡** | 电商图专用：结构真实性 / 光影逻辑 / 文案对齐 / 平台规格适配 |
| **持续进化** | 每次被否都追加一条实战增量，把主观审美沉淀成可积累规则 |

### 通过线 · The pass line

> 总评 ≥ 7.0 **且** 概念 ≥ 7 **且** 无 AI 味命中 —— 三条同时满足才允许交付。
>
> Overall ≥ 7.0 **and** concept ≥ 7 **and** zero AI-slop hits. All three, or it doesn't ship.

### 输出模板 · Output template

```
## 审美自评
总评 X.X/10 ｜ 概念 X ｜ 层级 X ｜ 执行 X ｜ 功能 X ｜ 创新 X
一句话 idea：______
AI 味检查：命中 ___ 条 / 无
扣分点与已修：______
```

---

<a name="english"></a>

## English

**Taste is a gate, not a gift.** Execution can amplify a concept, but it cannot rescue an empty one — if the concept scores ≤5, no amount of polish makes it deliverable.

This skill turns vague feedback like *"the aesthetic is off"*, *"it feels stiff"*, *"there's no purchase desire"* into an executable, measurable, repeatable self-review process for AI-generated visual work.

### The three pre-flight questions (concept gate)

Before generating anything, you must be able to answer in one line: **what does this design say?**

| Check | Pass condition | If it fails |
|---|---|---|
| State the idea in one line | Sayable and unique | Don't start |
| Cover the text and logo — still recognizable? | The visual carries the meaning | The visual did nothing |
| Does it still work with a different product name? | It **must break** — that's a real concept | It breaks = template, concept scores ≤5 |

**E-commerce specifics**: does it trigger desire or merely awareness? Are you selling *parameters* or *benefits and scenarios*? Can the product actually carry that claim?

### Six-dimension scorecard

| # | Dimension | 9–10 | 5–6 (failing) | How to check |
|---|---|---|---|---|
| 0 | **Concept** (highest weight) | An idea that grew from the content; the motif is irreplaceable | Style without meaning | The three questions above |
| 1 | **Philosophical consistency** | Every detail traces to a system | Surface mimicry with contradictions | Are there self-contradicting decorations? |
| 2 | **Visual hierarchy** | The eye flows along intent, zero friction | Title vs body indistinguishable | Squint test; title ≥ 2.5× body |
| 3 | **Detail execution** | Pixel-exact, no flaws | Roughly aligned, uneven spacing | 8pt grid; ≤3–4 colors; ≤2 typefaces |
| 4 | **Functionality** | Every element serves the goal, zero redundancy | Decoration distracts | "Would deleting it make it worse?" No? Delete it |
| 5 | **Originality** | Genuinely new within the frame | Generic template | Check the AI-slop list below |

**Veto rules**: concept ≤5 caps the overall score at 6.0. For product visuals, any structural / lighting / copy mismatch caps it at 4.0 and blocks delivery outright — that's a "not as described" complaint waiting to happen.

### AI-slop checklist (any hit = deduct)

- [ ] AI palette: cyan on dark, purple-blue gradients, neon accents
- [ ] Gradient text, glassmorphism, glowing dark mode
- [ ] Generic fonts, AI-flavored taglines
- [ ] Gradient orbs, number rain, circuit boards
- [ ] Title/body size ratio < 2.5×
- [ ] More than 5 colors with no hierarchy
- [ ] Arbitrary spacing, no 8pt grid
- [ ] Whitespace < 40% (minimal style: 60%+)
- [ ] More than 2 typefaces
- [ ] Mixed alignment (left + center + right)
- [ ] Decoration competing with content
- [ ] Repeated elements stacked (same product three times) — reads cheap
- [ ] Copy that lists parameters with no benefit, no emotional hook
- [ ] Text rendered directly by an image model

### Two-step text rendering (mandatory for Chinese)

Never let an image model render Chinese text — output is garbled and uncontrollable.

1. **Generate a text-free base** — prompt `absolutely NO TEXT, no letters, no words, no numbers` and reserve clean negative space
2. **Overlay with PIL** — precise typography, starting points chosen to avoid decorative elements in the base

### Product authenticity gate (e-commerce)

Structural defects cause "not as described" complaints — far more serious than taste issues. Verify: tie strings and knots have real attachment points, gathers show a visible cord channel and stitching, cutouts have even edge thickness, seams and topstitching exist, contact shadows are present, every claim is provable from the image itself.

**Honest capability boundary**: AI image-to-image cannot reliably produce fine cord attachments, drawstrings, or cutout thickness. The real fix is a flat-lay product photo plus local retouching, or a real shoot. Generated images can improve lighting and some craft — **they must not pose as deliverable product hero shots.** Always state which details remain unverifiable.

### Platform specs

| Platform | Spec |
|---|---|
| Taobao / Tmall main image | 1:1, ≥800×800 |
| Detail page | width 750 / 790 |
| Xiaohongshu / Douyin vertical | 2:3 |
| Tmall first image | usually white background, no promo text or watermark |

Light products on light backgrounds lose silhouette at thumbnail size — deepen the background or strengthen the shadow.

### Workflow

```
1. Concept gate — three questions; if it fails, re-direct, don't start
2. Lock 1 primary + 1 secondary + 1 accent + greyscale; 8pt grid; 1–2 typefaces
3. Chinese copy: never rendered by the image model → base image + PIL overlay
4. Score against the six dimensions; walk the AI-slop checklist
5. Failing (<7, concept <7, or slop hit) → revise and rescore, or change direction
6. Only at ≥7 do you deliver — attach the scorecard and the deduction notes
```

### Install

```bash
# vercel-labs agent-skills CLI — installs straight from the repo
npx skills add https://github.com/Leo98-sport/visual-taste-gate --skill "visual-taste-gate"
```

Or link it in place, so `git pull` keeps it current:

```bash
git clone https://github.com/Leo98-sport/visual-taste-gate.git
cd visual-taste-gate

./install.sh              # Claude Code
./install.sh --codex      # Codex
./install.sh --workbuddy  # WorkBuddy
./install.sh --all-agents # both Claude Code and Codex
```

<details>
<summary>Claude Code plugin</summary>

```
/plugin marketplace add Leo98-sport/visual-taste-gate
/plugin install visual-taste-gate@visual-taste-gate
```

</details>

<details>
<summary>Codex plugin</summary>

```bash
codex plugin marketplace add Leo98-sport/visual-taste-gate
codex plugin add visual-taste-gate@visual-taste-gate
```

Start a new Codex session afterwards so the skill is loaded.

</details>

<details>
<summary>Manual copy</summary>

```bash
# Claude Code / generic
cp -r skills/visual-taste-gate ~/.claude/skills/visual-taste-gate

# WorkBuddy
cp -r skills/visual-taste-gate ~/.workbuddy/skills/visual-taste-gate
```

</details>

`SKILL.md` is the standard Agent Skill format — works with Claude Code, Codex, Cursor, WorkBuddy, and any SKILL.md-compatible agent. It installs nothing and needs no API keys.

Trigger it by saying "审美关卡", "出图前把关", "taste gate", "design critique", or by calling it proactively on any visual task.

### Structure

```
visual-taste-gate/
├── SKILL.md                      # canonical source: trigger conditions / concept gate / scorecard / slop list / workflow / template / authenticity gate
├── skills/visual-taste-gate/    # the skill package (npx skills, Claude Code & Codex plugins)
├── .claude-plugin/               # Claude Code marketplace manifest
├── .codex-plugin/                # Codex plugin manifest
├── .agents/skills/               # generic agents layout
├── references/
│   └── design-checklist.md       # pre-flight checklist: layout metrics / copy formulas / two-step rendering / 10 common diagnoses
├── assets/
│   ├── preview.png               # README hero image
│   └── social-preview.png        # 1280×640 social preview
├── install.sh                    # links the skill into your agent's skill dir
├── LICENSE                       # MIT
└── .gitignore
```

---

<a name="中文"></a>

## 中文

**审美不是天赋，是可拆解、可评分、可检查的流程。** 执行可以放大概念，但放大不了空洞——概念 ≤5 分的产品，后面做得再精致也不交付。

本技能把「审美不行 / 太生硬 / 没购买欲」这类模糊抱怨，转成一套**可执行、可量化、可复盘**的强制自评机制。

### 这是什么

一个 **Agent Skill**。装进 Claude Code / Codex / Cursor / WorkBuddy 后，你的 Agent 在交付任何视觉作品前，
会被强制过一道打分闸门：**概念关三问 → 六维度评分 → AI 味清单 → 一票否决 → 商品真实性关卡**。

```bash
npx skills add https://github.com/Leo98-sport/visual-taste-gate --skill "visual-taste-gate"
```

### 和已有工具的区别

市面上已有几个同赛道技能，它们和本技能**解决的不是同一个问题**：

| | huashu-design · taste-skill · hallmark | **visual-taste-gate** |
|---|---|---|
| **解决什么** | 怎么做出**不像 AI** 的东西（生成侧） | 做出来了，**敢不敢交**（交付侧） |
| **管什么** | 风格系统、主题库、代码级反 slop | 概念是否成立、层级是否清楚、卖点是否可证 |
| **怎么判** | linter / 浏览器截图 / 主题规则 | **六维打分 + 一票否决**，附扣分点交付 |
| **卡在哪** | 生成过程中 | **交付前最后一米** |
| **电商商品图** | 基本不覆盖 | **商品真实性关卡**：结构/光影/文案对齐 |
| **中文文案** | 有限 | **两步法**：无字底图 + PIL 叠字，禁模型渲染中文 |

**三者互补，可同时安装**：前两者负责生成，本技能负责验收。

### 出片前：概念关三问

动手前必须能用一句话回答：**这个设计说了什么？**

| 检查 | 通过标准 | 不通过的后果 |
|---|---|---|
| 一句话讲出 idea | 讲得出且独一无二 | 讲不出 → 不要开始 |
| 盖住文字和 logo，认得出主题吗 | 视觉本身承担表达 | 认不出 → 视觉没干活 |
| 换个产品名还成立吗 | **不成立**才算有概念 | 成立 = 模板套皮，概念直接 ≤5 |

**电商图专属概念问**：
- 唤起什么情绪/欲望？「想拥有」还是「只是看到了」？
- 卖的是**参数**还是**利益点与场景**？（卖参数 = 概念失败）
- 商品本身撑得起这个卖点吗？（旧损商品要转成"复古/经典"叙事，不能假装全新）

### 出片后：六维度评分（满分 10）

| # | 维度 | 9–10 分 | 5–6 分（不合格线） | 检查方法 |
|---|---|---|---|---|
| 0 | **概念/立意**（权重最高） | 从内容长出的独有 idea，母题不可替换 | 只有风格没有概念 | 上面三问 |
| 1 | **哲学一致性** | 每个细节都有风格体系依据 | 表面模仿，混入矛盾元素 | 是否有自相矛盾的装饰 |
| 2 | **视觉层级** | 视线沿意图流动，零摩擦 | 能分出标题正文 | 眯眼测试；标题≥正文 2.5 倍 |
| 3 | **细节执行** | 像素级精确，无瑕疵 | 基本对齐但间距不统一 | 8pt 网格；颜色≤3-4 种；字体≤2 种 |
| 4 | **功能性** | 每个元素服务目标，零冗余 | 有明显装饰分散注意力 | 删掉它设计会变差吗？不会就删 |
| 5 | **创新性** | 耳目一新，框架内独特表达 | 中规中矩像模板 | 对照下方 AI 味清单 |

**一票否决**：概念 ≤5 分时，总评封顶 6.0，先修概念，别打磨执行。
**商品类视觉**出现「结构不成立 / 光影逻辑矛盾 / 卖点与画面不符」任一条，总评直接封顶 4.0，**禁止交付**——会导致"货不对板"投诉。

### AI 味负面清单（命中即扣分，严重者返工）

- [ ] AI 色板：青配深底、紫蓝渐变、霓虹强调色
- [ ] 渐变文字、玻璃拟态、发光暗色模式
- [ ] 通用字体、AI 味标语
- [ ] 渐变圆球/数字雨/电路板等科技 cliché
- [ ] 标题与正文字号差 <2.5 倍
- [ ] 颜色 >5 种无主次
- [ ] 间距随意，无 8pt 网格
- [ ] 留白 <40%（极简应 60%+）
- [ ] 字体 >2 种
- [ ] 对齐方式混用（左中右都有）
- [ ] 装饰抢内容：「删掉会更差吗」答不出就删
- [ ] 重复元素堆砌（同一商品贴三张）——显廉价
- [ ] 文案堆参数、无利益点、无情绪钩子
- [ ] 文字由图像模型直接渲染（易乱码、不可控）

### 场景侧重

| 场景 | 最重维度 | 可放宽 |
|---|---|---|
| 电商主图/营销海报 | 概念、视觉层级、功能性 | 创新性（清晰优先） |
| 小红书配图/封面 | 创新性、视觉层级 | 细节执行（氛围优先） |
| PPT / 信息图 | 视觉层级、功能性 | 创新性（清晰优先） |

### 执行流程

```
1. 概念关三问 → 不过则重定方向，不开始
2. 确定 1 主色 + 1 辅色 + 1 强调 + 灰阶；定 8pt 网格；定 1-2 种字体
3. 中文文案：绝不让图像模型渲染 → 生成无文字底图 → 用 PIL + 系统字体精确叠加
4. 生成后按六维度自评打分，逐条过 AI 味清单
5. 不过关（<7 或概念<7 或命中 AI 味）→ 修改重评，或换方向
6. 只有在自评 ≥7 后，才交付给用户；交付时附自评分与扣分点
```

### 商品真实性关卡（电商图强制）

> 商品结构不成立会直接导致"货不对板"投诉，比审美问题严重得多。以下三类硬伤任一命中即禁止交付。

**A. 商品结构真实性（最致命，逐条验）**
- 绳带/系带：有无**穿孔或打结固定点**？还是直接"融"进布料？绳尾是否凭空悬空、末端带圆柱形硬头、左右不等长？
- 抽褶：有没有**可见抽绳绳头 + 缝线通道**？只有布料挤压 = 假象
- 镂空/开口：边缘厚薄是否均匀、有无布料厚度？内部死黑 = 只是挖洞
- 包边/转角：白线在转角是否断裂错位、多出无法解释的布边？
- 裆部/裤脚/底端：有无向下突出的尖角？大腿根内侧有无多余平行轮廓线？
- 工艺缝线：肩带连接、侧缝、包边锁边防卷有没有？切口干净得像激光切割 = 不合格
- 面料：有无织纹/纱线颗粒？光泽过于均匀 = 塑料/硅胶/缎面感，不合格

**能力边界（诚实）**：AI 图生图无法可靠生成细绳连接点、抽绳、镂空厚度等工艺细节。根治只有真实商品平铺图 + 局部重绘，或实拍。生成图只能改善光影和部分工艺，**不得冒充可交付的商品主图**。

**B. 光影逻辑一致性**
- 细绳/绳结有无投影？与衣身投影是否来自同一光源？
- 接地阴影（contact shadow）是否存在？没有 = 贴图浮在背景上
- 背景装饰是否被主体边缘截断或融进布料？= 图层叠加错误

**C. 文案与画面对齐**
- 每条卖点必须在画面里**可见可证**：说"可调节"但系带断开 = 不符
- 位置描述精确：镂空在胯部就不能写"侧腰镂空"
- 不写无法从静态图证明的功效（"速干""修饰肩颈""勾勒身形"）——易触发描述不符纠纷
- 编号语义防撞车：系列编号与卖点编号不要都用 01

**D. 电商规格适配**
- 淘宝/天猫主图：**1:1，800×800 以上**；详情页宽 750/790；2:3 竖版只适合小红书/抖音
- 天猫首图一般白底、不带促销文字水印
- 浅色商品配浅色背景对比度低 → 缩略图轮廓看不清 → 拉低点击率，需加深背景或强化投影
- 缺品牌标识/价格/尺码/色卡/行动引导/上身效果图 = 转化短板
- AI 生成标识：国内要求生成合成内容标识，属合规加分项；但不要压在信息区干扰排版

**交付前声明义务**：用 AI 生成图做商品图时，交付必须明确写出**哪些结构细节 AI 无法保证、必须实拍或人工复核**，不得让使用者误以为可直接上架。

### 十类常见病快速诊断

| 症状 | 病因 | 处方 |
|---|---|---|
| "像 AI 做的" | AI 色板/渐变玻璃拟态 | 换有辨识度配色 |
| "生硬" | 层级不足、间距随意 | 拉开字号比，上 8pt 网格 |
| "没购买欲" | 卖参数无情绪 | 重写利益点文案 |
| "廉价" | 重复元素堆砌 | 减到单一主图 + 留白 |
| "乱" | 颜色/字体过多 | 砍到 4 色 2 字体 |
| "没重点" | 对齐混用、层级模糊 | 眯眼测试后重排 |
| "文字怪" | 模型直接渲染中文 | 改两步法 |
| "装饰盖内容" | 删了也不变差 | 直接删 |
| "主题不清" | 概念缺失 | 回概念关三问 |
| "模板感" | 换名字仍成立 | 从内容长母题 |

### 目录结构

```
visual-taste-gate/
├── SKILL.md                      # 技能主文件：触发条件 / 概念关 / 六维度评分 / AI味清单 / 流程 / 模板 / 真实性关卡
├── skills/visual-taste-gate/    # 技能包本体（npx skills、Claude Code 与 Codex 插件读取此目录）
├── .claude-plugin/               # Claude Code marketplace 清单
├── .codex-plugin/                # Codex 插件清单
├── .agents/skills/               # 通用 Agent 目录结构
├── references/
│   └── design-checklist.md       # 出片前对照清单：版式硬指标 / 卖点文案公式 / 两步法出图 / 十类常见病诊断
├── assets/
│   ├── preview.png               # README 首图
│   └── social-preview.png        # 1280×640 社交预览图
├── install.sh                    # 链接式安装脚本
├── LICENSE                       # MIT
└── .gitignore
```

### 安装

```bash
# vercel-labs agent-skills CLI —— 直接从仓库安装
npx skills add https://github.com/Leo98-sport/visual-taste-gate --skill "visual-taste-gate"
```

或克隆后链接安装，`git pull` 即可保持最新：

```bash
git clone https://github.com/Leo98-sport/visual-taste-gate.git
cd visual-taste-gate

./install.sh              # Claude Code
./install.sh --codex      # Codex
./install.sh --workbuddy  # WorkBuddy
./install.sh --all-agents # Claude Code 与 Codex 同时装
```

<details>
<summary>Claude Code 插件</summary>

```
/plugin marketplace add Leo98-sport/visual-taste-gate
/plugin install visual-taste-gate@visual-taste-gate
```

</details>

<details>
<summary>Codex 插件</summary>

```bash
codex plugin marketplace add Leo98-sport/visual-taste-gate
codex plugin add visual-taste-gate@visual-taste-gate
```

装完请新开一个 Codex 会话让技能生效。

</details>

<details>
<summary>手动拷贝</summary>

```bash
# Claude Code / 通用
cp -r skills/visual-taste-gate ~/.claude/skills/visual-taste-gate

# WorkBuddy
cp -r skills/visual-taste-gate ~/.workbuddy/skills/visual-taste-gate
```

</details>

`SKILL.md` 是标准 Agent Skill 格式，Claude Code / Codex / Cursor / WorkBuddy 等均可用。不安装任何依赖，不需要 API key。

触发方式：说出「审美关卡」「出图前把关」「taste gate」「design critique」，或在出图任务中主动调用。

---

## 来源与致谢 · Credits

- **[alchaincyf/huashu-design](https://github.com/alchaincyf/huashu-design)**（31.4k★）—— 六维度评分、一票否决、Top10 常见病（critique-guide v1.0）
- **[yournextstore/yournextstore](https://github.com/yournextstore/yournextstore)** `critique` 技能 —— AI Slop Detection 十维度：AI 色板、渐变文字、发光暗色、玻璃拟态、hero metric 布局、卡片网格雷同、泛用字体
- **[pbakaus/impeccable](https://github.com/pbakaus/impeccable)** —— 设计九原则（层级 / 间距 / 字体 / 对比 / 对齐 / 亲密性 / 一致性）
- 多轮实战纠偏沉淀（2026-11 起）

本仓库在此基础上补充了电商图「商品真实性关卡」与中文文案两步法，并按 Agent Skill 规范重构为可自评、可复盘的闭环。

On top of these sources, this repo adds the e-commerce **product authenticity gate** and the **two-step Chinese text rendering** method, restructured into a self-scoring, repeatable loop under the Agent Skill spec.

> **与同类工具的分工**：huashu-design / taste-skill / hallmark 主要解决**「怎么做出不像 AI 的东西」**（生成侧）；
> 本技能解决**「东西做出来了，敢不敢交」**（交付侧）—— 一道可量化、可一票否决的验收闸门。
> 两者互补，可同时安装。

---

## License

[MIT](LICENSE) © 2026 Leo98-sport

欢迎提 Issue 补充你被否过的真实案例——每一条纠偏理由都会变成一条可复用规则。
Issues welcome — every real rejection becomes a reusable rule.
