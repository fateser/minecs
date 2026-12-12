# killsound · 五杀旋律 n1
function killsound:emit with storage killsound:data cfg.m1
scoreboard players set @s killsound.note 2
execute store result score @s killsound.wait run data get storage killsound:data cfg.w.w1
