# Half of his health is gone, and now he means it
tag @s add mobs.broken
playsound minecraft:block.bell.use hostile @a ~ ~ ~ 2 0.4
playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 1.2 0.5
effect give @s strength infinite 0
function phantom:api/set {name:"walk_speed",value:1.3}
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..16] darkness 4 0 true
particle minecraft:crimson_spore ~ ~1.4 ~ 0.6 0.8 0.6 0 80
