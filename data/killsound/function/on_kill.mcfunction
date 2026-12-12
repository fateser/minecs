# ============================================================
#  killsound · 击杀入口（由进度 killsound:gun_kill 触发，执行者 = 击杀者）
#  也可以手动调用：/function killsound:on_kill
# ============================================================
advancement revoke @s only killsound:gun_kill

# 默认预设
execute unless score @s killsound.preset matches 1.. run scoreboard players set @s killsound.preset 1

scoreboard players add @s killsound.level 1
execute if score @s killsound.level matches 6.. run scoreboard players set @s killsound.level 5

stopsound @s player minecraft:block.note_block.bell
stopsound @s player minecraft:block.note_block.bit
stopsound @s player minecraft:block.amethyst_block.chime
stopsound @s player minecraft:entity.experience_orb.pickup

function killsound:play
