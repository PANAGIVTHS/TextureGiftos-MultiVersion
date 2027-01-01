# Five arrows side by side, at whoever has mobs.aim
function mobs:archer/lower
playsound minecraft:entity.arrow.shoot hostile @a ~ ~ ~ 1.4 0.7
playsound minecraft:item.crossbow.shoot hostile @a ~ ~ ~ 1 0.8
tag @s add mobs.attacker
tag @e[tag=mobs.aim] remove mobs.aim
execute positioned ~ ~1.6 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..40] eyes rotated ~-16 ~-3 positioned ^ ^ ^1 run function mobs:archer/loose {power:1.9}
execute positioned ~ ~1.6 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..40] eyes rotated ~-8 ~-3 positioned ^ ^ ^1 run function mobs:archer/loose {power:1.9}
execute positioned ~ ~1.6 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..40] eyes rotated ~ ~-3 positioned ^ ^ ^1 run function mobs:archer/loose {power:1.9}
execute positioned ~ ~1.6 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..40] eyes rotated ~8 ~-3 positioned ^ ^ ^1 run function mobs:archer/loose {power:1.9}
execute positioned ~ ~1.6 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..40] eyes rotated ~16 ~-3 positioned ^ ^ ^1 run function mobs:archer/loose {power:1.9}
tag @s remove mobs.attacker
