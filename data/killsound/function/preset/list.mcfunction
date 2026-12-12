tellraw @s [{"text":"当前击杀音效（分数）：","color":"gray"}]
scoreboard players get @s killsound.preset
tellraw @s [{"text":"1 = 钟+电子   2 = 钟(单层)   3 = 紫水晶   4 = 经验球","color":"yellow"}]
tellraw @s [{"text":"切换：/function killsound:preset/1 ~ 4","color":"gray"}]
