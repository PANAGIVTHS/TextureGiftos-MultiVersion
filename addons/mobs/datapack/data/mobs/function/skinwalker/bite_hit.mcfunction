# With the mouth where its throat is. It gets some of that back
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 1 0.6
function mobs:rig/strike {ahead:1.5,range:1.7,damage:$SKINWALKER_BITE}
execute if entity @e[tag=mobs.struck,distance=..8] run function mobs:more/heal {by:10,to:100}
