# killsound · 五杀旋律 n2
function killsound:emit with storage killsound:data cfg.m2
scoreboard players set @s killsound.note 3
execute store result score @s killsound.wait run data get storage killsound:data cfg.w.w2
