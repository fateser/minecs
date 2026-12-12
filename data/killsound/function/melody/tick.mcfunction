# killsound · 旋律每 tick 倒数
scoreboard players remove @s killsound.wait 1
execute if score @s killsound.wait matches ..0 if score @s killsound.note matches 2 run function killsound:melody/n2
execute if score @s killsound.wait matches ..0 if score @s killsound.note matches 3 run function killsound:melody/n3
execute if score @s killsound.wait matches ..0 if score @s killsound.note matches 4 run function killsound:melody/n4
