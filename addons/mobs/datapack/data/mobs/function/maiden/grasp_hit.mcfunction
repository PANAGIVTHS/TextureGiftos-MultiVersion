execute if entity @s[tag=mobs.image] run return 0
# She takes what life there is
function mobs:rig/strike {ahead:1.3,range:1.6,damage:$MAIDEN_GRASP}
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @s instant_health 1 0 true
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] wither 2 1
playsound minecraft:entity.phantom.bite hostile @a ~ ~ ~ 1 0.6
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:soul ~ ~1 ~ 0.3 0.4 0.3 0.04 14
