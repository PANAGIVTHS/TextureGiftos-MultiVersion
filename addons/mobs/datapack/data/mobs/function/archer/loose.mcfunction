# One arrow, in the direction this runs in. Macro: {power}
summon arrow ~ ~ ~ {Tags:["mobs.new_shot","mobs.arrow"],damage:1.6d,pickup:0b,Fire:200s,life:1000s}
data modify entity @e[type=arrow,tag=mobs.new_shot,limit=1] Owner set from entity @e[type=mannequin,tag=mobs.attacker,limit=1] UUID
$function mobs:rig/fling {power:$(power)}
