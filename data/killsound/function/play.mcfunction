# killsound · 档位分派（数字在 config）
execute if score @s killsound.level matches 1 run function killsound:emit with storage killsound:data cfg.p1
execute if score @s killsound.level matches 2 run function killsound:emit with storage killsound:data cfg.p2
execute if score @s killsound.level matches 3 run function killsound:emit with storage killsound:data cfg.p3
execute if score @s killsound.level matches 4 run function killsound:emit with storage killsound:data cfg.p4
execute if score @s killsound.level matches 5.. run function killsound:melody/n1
