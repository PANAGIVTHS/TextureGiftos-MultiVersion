# Here, on the ground: something stays for a while. Macro: {kind,life}
$summon marker ~ ~ ~ {Tags:["mobs.zone","mobs.zone_$(kind)","mobs.new_part"]}
$scoreboard players set @e[type=marker,tag=mobs.new_part,distance=..1] mobs.time $(life)
tag @e[type=marker,tag=mobs.new_part,distance=..1] remove mobs.new_part
$function mobs:zones/look/$(kind)
