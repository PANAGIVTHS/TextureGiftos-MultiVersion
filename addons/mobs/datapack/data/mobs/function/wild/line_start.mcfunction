# As the lead part, ahead of it, in its direction. Macro: {kind,turn,life}
$summon marker ~ ~0.1 ~ {Tags:["mobs.spike_line","mobs.$(kind)","mobs.new_part"]}
$scoreboard players set @e[type=marker,tag=mobs.new_part,distance=..1] mobs.time $(life)
$rotate @n[type=marker,tag=mobs.new_part] ~$(turn) 0
execute as @n[type=marker,tag=mobs.new_part] at @s run function mobs:wild/line_ground
