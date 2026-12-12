# killsound · 每 tick：死亡清零 + 推进旋律
execute as @a[scores={killsound.deaths=1..}] run function killsound:reset
execute as @a[scores={killsound.note=1..}] at @s run function killsound:melody/tick
