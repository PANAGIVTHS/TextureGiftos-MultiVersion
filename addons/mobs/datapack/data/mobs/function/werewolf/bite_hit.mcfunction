playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 1 0.7
function mobs:rig/strike {ahead:1.6,range:1.7,damage:$WEREWOLF_BITE}
execute if entity @e[tag=mobs.struck,distance=..8] run effect give @s regeneration 3 2 true
