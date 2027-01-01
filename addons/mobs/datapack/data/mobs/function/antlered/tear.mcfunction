# It opens its own ribs
tag @s add mobs.broken
playsound minecraft:block.wood.break hostile @a ~ ~ ~ 2 0.5
playsound minecraft:entity.wither.hurt hostile @a ~ ~ ~ 1.2 0.6
particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~2.4 ~ 0.5 0.6 0.5 0.1 100
particle minecraft:lava ~ ~2.3 ~ 0.2 0.2 0.2 0 10
function phantom:api/set {name:"walk_speed",value:1.3}
title @a[distance=..40] actionbar {text:"It is no longer the forest that wants you dead",color:"dark_red"}
