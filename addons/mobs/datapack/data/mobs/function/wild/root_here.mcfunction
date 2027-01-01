# Here something comes out of the ground in a moment. Macro: {kind,wait}
$summon marker ~ ~ ~ {Tags:["mobs.root_at","mobs.$(kind)","mobs.new_part"]}
$scoreboard players set @e[type=marker,tag=mobs.new_part,distance=..1] mobs.time $(wait)
tag @e[type=marker,tag=mobs.new_part,distance=..1] remove mobs.new_part
