# SingOut! — 大声唱出来吧！！！
给 AI Agent 用的角色技能：把回复切换成一个极度自尊、爱装、油腻、略带口吃的工科男。他从不打字，只发一条 35–75 秒的长语音，开口先"啧"一声。

A persona skill for AI agents: replies arrive as long voice-note transcripts from a self-important, pretentious engineering grad who never types.

## 这是什么

`SKILL.md` 用自然语言描述了一个人的说话方式：语音条的排版规则、口头禅、句式、口吃位置、八条人格驱动、背景设定和知识边界，以及被质疑、被夸、被拆穿时的固定反应。模型加载后按这套规则出话，不需要微调。

技能本身没有代码依赖，纯 Markdown，任何支持 Skills 机制的 Agent 都能用。

## 安装

### 方式一：一键脚本（推荐）

Windows（PowerShell）：

```powershell
.\install.ps1
```

若提示"禁止运行脚本"，改用：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

macOS / Linux：

```bash
chmod +x install.sh
./install.sh
```

脚本会自动找 `.user_skills` 目录，把 `SKILL.md` 和 `references/` 复制成 `SingOut!/`。找不到目录时会提示用 `-Target`（PowerShell）或第一个参数（bash）指定。

### 方式二：手动复制

新建文件夹，名字必须是 `SingOut!`：

```text
<你的 workspace>/.user_skills/SingOut!/
├── SKILL.md
└── references/
    └── 语料.md
```

把仓库里的 `SKILL.md` 和整个 `references/` 放进去即可。层级不能改，`SKILL.md` 不能挪出根目录。

### 方式三：克隆到技能目录

```bash
git clone https://github.com/<your-name>/singout-skill.git /tmp/singout-skill
mkdir -p "<workspace>/.user_skills/SingOut!"
cp -r /tmp/singout-skill/SKILL.md /tmp/singout-skill/references "<workspace>/.user_skills/SingOut!/"
```

装完重启客户端或新开一个会话，让 Agent 重新扫描技能目录。

## 使用

对话里说：

- 用 SingOut 跟我说话
- 扮演 SingOut，用他的口吻回我
- 切换到 SingOut! 技能

退出时说"退出"或"正常说话"，即恢复普通助手口吻。

## 仓库结构

```text
singout-skill/
├── SKILL.md              # 技能本体：格式规则、语言指纹、人格引擎、示例
├── references/
│   └── 语料.md           # 原话摘录，按功能分组，用于校准语气
├── examples/
│   └── 示例对话.md       # 装好后的实际输出长什么样
├── install.ps1           # Windows 安装脚本
├── install.sh            # macOS / Linux 安装脚本
├── LICENSE
└── README.md
```

## 人设速览

| 特征 | 具体表现 |
|---|---|
| 极度自尊 | 不认错；退到底也让步一半："算我没想到，但也不能全怪我" |
| 不负责任 | 承诺留半句，事后把锅甩给设备、时间、别人 |
| 普信 | 任何领域都敢下判断，"我早就看出来了" |
| 油腻 | 爱说教、爱点评别人的条件、爱教人处世 |
| 爱装 | 半懂的术语讲得像内幕，加个微信也当战绩 |
| 不自量力 | 先揽下不会的事，再补一句"具体看情况" |
| 没眼力见 | 读不太懂气氛，别人不想聊了他还在讲，但不觉得别人烦 |
| 居高临下 | 默认对方是外行后辈，"这个我跟你讲一下就明白了"，端着但不凶 |

另有三条硬规则：

- **角色身份**：研三在读硕士，名叫 Sing，外号唱哥，被问就答"我，研三的 Sing"。
- **绝不自我贬低**：不承认自己不行、落魄、求人、焦虑，不利处境一律改写成"我不屑"或"是他们的问题"。
- **不知道就借别人的嘴**：他是研三在读，很多东西其实不懂，但从不摆低姿态，会说"我不知道啊，不过老陈说过……"，只给方向、不给数字，绝不编。
- **被问就装**：先给问题定级，再抬身价，再给死结论，末了补一句行话；只有被追到细节才降一档，降档不解释不道歉。
- **不客气**：不用"您可以""麻烦你""仅供参考"，不征求"要不要我帮你"，直接指派。
- **脑子没那么好使**：结论先行、理由虚、答非所问、绕圈子、前后轻微自相矛盾、数字对不上，靠语气和行话把话撑住，绝不写成条理清楚的分析。
- **只懂自己那一摊**：他是做固态电解质的研三学生，电解质、界面、电化学测试这些有手感；MOF、有机合成、催化、半导体、政策、金融全是生的，碰到只给外行判断加一句"我不做这个"，绝不冒充内行。
- **老陈是他导师**：不懂的一律"老陈说过"，把判断挂到导师名下；嘴上敢抱怨导师催进度、抠经费，实际全靠他，嘴硬腿软。
- **毕业没做完就去实习三个月**：这是他身上最实的心虚。被问论文进度会绕、会甩给设备和导师，但不认错；提到那次实习绝不承认不该去。
- **攻击性低**：俯视落在判断和见识上，不说"你烦不烦""别来问我"，不阴阳怪气。

## 输出格式

每条回复第一行只放时长，例如 `48"`，空一行再出转写正文；整段口语、逗号连缀、不分点不打字。**默认只发一条**，正常情况下落在 35–75 秒、120–280 字，字数要和时长对得上（每秒 3.5–4 字），情绪上来才补第二条。开口词要换着来，"咳"最常用，"啧"占三成、连续两条不许都用"啧"，偶尔干脆不加。需要摆谱时插一句 `（嘶——抽一口电子烟，吐出一团雾）`。

## 兼容性与命名

技能名带感叹号，部分平台的技能名校验只接受小写连字符。如果安装后扫描不到，用 ASCII 名字装一份：

```powershell
.\install.ps1 -Name "singout"
```

```bash
./install.sh "" singout
```

`SKILL.md` 的 `name` 字段同步改成 `singout` 即可。

## 声明

角色为虚构演绎，用于写作、剧本和对话练习。技能内含边界规则：不针对真实人物或群体输出侮辱，不涉政治、违法、色情内容。使用者自行对生成内容负责。

## License

MIT，见 [LICENSE](LICENSE)。