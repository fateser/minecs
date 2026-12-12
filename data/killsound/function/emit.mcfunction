# ============================================================
#  killsound · 音色分发（按玩家预设选一个播放函数）
#  想换乐器：改 sound/ 下的文件
# ============================================================
$execute if score @s killsound.preset matches 1 run function killsound:sound/bell_bit {pitch:$(pitch)}
$execute if score @s killsound.preset matches 2 run function killsound:sound/bell {pitch:$(pitch)}
$execute if score @s killsound.preset matches 3 run function killsound:sound/amethyst {pitch:$(pitch)}
$execute if score @s killsound.preset matches 4 run function killsound:sound/orb {pitch:$(pitch)}
