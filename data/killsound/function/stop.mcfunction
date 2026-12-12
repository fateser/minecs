# killsound · 手动停止（/execute as @s run function killsound:stop）
scoreboard players set @s killsound.level 0
scoreboard players set @s killsound.note 0
scoreboard players set @s killsound.wait 0
stopsound @s player minecraft:block.note_block.bell
stopsound @s player minecraft:block.note_block.bit
stopsound @s player minecraft:block.amethyst_block.chime
stopsound @s player minecraft:entity.experience_orb.pickup
