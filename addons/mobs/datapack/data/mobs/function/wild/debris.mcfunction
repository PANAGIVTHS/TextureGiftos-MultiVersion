# As what was just put here (tag mobs.new_part). Macro: {time}
$scoreboard players set @e[type=block_display,tag=mobs.new_part,distance=..6] mobs.time $(time)
tag @e[type=block_display,tag=mobs.new_part,distance=..6] remove mobs.new_part
