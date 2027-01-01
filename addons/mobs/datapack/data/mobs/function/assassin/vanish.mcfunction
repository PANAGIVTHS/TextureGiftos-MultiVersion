# Smoke, and it is gone: no body, no shadow, no name, no health bar and no damage numbers
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 0.7 1.5
playsound minecraft:block.fire.extinguish hostile @a ~ ~ ~ 0.6 1.4
particle minecraft:large_smoke ~ ~1 ~ 0.3 0.7 0.3 0.03 40
particle minecraft:dust{color:[0.45,0.2,0.75],scale:1.4} ~ ~1 ~ 0.3 0.7 0.3 0 25
# Its body leaves first, so that there is nothing left to hit in the smoke
function mobs:assassin/slip_away
tag @s add mobs.gone
effect give @s invisibility infinite 0 true
data remove entity @s equipment
function mobs:rig/no_labels
