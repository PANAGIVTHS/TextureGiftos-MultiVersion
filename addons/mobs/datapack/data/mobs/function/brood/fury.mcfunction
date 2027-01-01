# Below half of her health: the eggs she carried are lost, and she is faster
tag @s add mobs.broken
playsound minecraft:entity.spider.death hostile @a ~ ~ ~ 2 0.4
playsound minecraft:entity.wither.hurt hostile @a ~ ~ ~ 1 0.6
particle minecraft:item_slime ~ ~1.5 ~ 1 0.6 1 0.2 80
function phantom:api/set {name:"walk_speed",value:1.3}
execute positioned ~2.5 ~ ~ if block ~ ~0.5 ~ #mobs:open run function mobs:brood/egg
execute positioned ~-2.5 ~ ~ if block ~ ~0.5 ~ #mobs:open run function mobs:brood/egg
