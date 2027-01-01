# Into a wall: now he is open
tag @s remove mobs.charging
tag @s add mobs.crashed
attribute @s armor base set 0
function mobs:rig/push {power:-0.3,lift:0.2}
function mobs:rider/anim/stagger/play
tag @s add mobs.locked
playsound minecraft:entity.iron_golem.damage hostile @a ~ ~ ~ 1.5 0.6
playsound minecraft:item.mace.smash_ground hostile @a ~ ~ ~ 1.5 0.6
particle minecraft:crit ~ ~2 ~ 0.6 0.8 0.6 0.3 30
