# All around him
swing @s mainhand
function mobs:rig/quake {range:3.2,damage:$HEADSMAN_WHIRL}
tag @s remove mobs.locked
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.5 0.5
particle minecraft:sweep_attack ~ ~1.1 ~ 1.6 0.2 1.6 0 7
