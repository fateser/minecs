# ============================================================
#  killsound · 加载（/reload 时执行一次）
# ============================================================
scoreboard objectives add killsound.level dummy
scoreboard objectives add killsound.deaths deathCount
scoreboard objectives add killsound.note dummy
scoreboard objectives add killsound.wait dummy
scoreboard objectives add killsound.preset dummy

# 音高 / 间隔配置
function killsound:config
