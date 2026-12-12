# killsound · 五杀旋律 n3
function killsound:emit with storage killsound:data cfg.m3
scoreboard players set @s killsound.note 4
execute store result score @s killsound.wait run data get storage killsound:data cfg.w.w3
