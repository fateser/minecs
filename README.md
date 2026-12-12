# killsound — 击杀音效（独立数据包）

按**连续击杀数**播放音效，只对击杀者本人生效。不修改 minecs 的任何文件，和它并排放进
`datapacks/` 即可。

## 依赖

| 依赖 | 说明 |
| --- | --- |
| **minecs**（必需） | 本包通过 `minecs:gun/gunshot` 这个伤害类型识别「枪杀」。没有 minecs 时，击杀判定不会触发 |

不需要资源包——全部使用原版音效。

## 安装

```
saves/<存档>/datapacks/
└─ killsound/
   ├─ pack.mcmeta
   └─ data/
```

进游戏 `/reload`。

## 效果

| 击杀数 | 播放 |
| --- | --- |
| 1 | 单音，pitch 1.000（基准） |
| 2 | +2 半音（1.123） |
| 3 | +3 半音（1.190） |
| 4 | +5 半音（1.336） |
| 5 及以上 | 四音旋律：1.000 → 0.749 → 0.749 → 1.000 |
| 旋律节奏 | 0 / +1 tick / +0.25 s / +1 tick |
| 死亡 | 档位归 0，回到第 1 档 |

只对击杀者播放（`playsound … @s`），旁人听不到。

## 命令

```mcfunction
/function killsound:menu          # 打开音效选择对话框
/function killsound:preset/1      # 钟 + 电子（默认）
/function killsound:preset/2      # 钟（单层）
/function killsound:preset/3      # 紫水晶
/function killsound:preset/4      # 经验球
/function killsound:preset/list   # 查看当前预设
/function killsound:stop          # 手动停止 + 清零
/function killsound:on_kill       # 手动模拟一次击杀（测试用）
```

## 自定义

| 想改 | 改哪里 |
| --- | --- |
| 音高、旋律音高、节奏 | `data/killsound/function/config.mcfunction`（一行 SNBT，8 个 pitch + 3 个 tick） |
| 乐器 / 音量 / 层数 | `data/killsound/function/sound/*.mcfunction` |
| 增加音色预设 | 加 `sound/<name>.mcfunction` + `emit.mcfunction` 一行 + `preset/<n>.mcfunction` |

音高换算：`p = 2^(n/12)`，`n` 是相对基准的半音数；合法范围 0.5 ~ 2.0。

## 结构

```
data/killsound/
├─ advancement/gun_kill.json     击杀判定（player_killed_entity + 伤害类型标签）
├─ tags/damage_type/gun.json     标签，内容只有 minecs:gun/gunshot
├─ dialog/kill.json              音效选择对话框
└─ function/
   ├─ load / tick / config       加载、每 tick、数字配置
   ├─ on_kill / play / reset / stop
   ├─ emit + sound/*             音色分发与播放
   ├─ melody/n1~n4 + tick        五杀旋律
   └─ preset/1~4 + list + menu
```

## 版本

Minecraft Java 26.3（数据包格式 `121`）。

## 卸载

删掉 `datapacks/killsound/` 即可；计分板对象 `killsound.*` 会留在存档里，可用
`/scoreboard objectives remove` 清掉。
