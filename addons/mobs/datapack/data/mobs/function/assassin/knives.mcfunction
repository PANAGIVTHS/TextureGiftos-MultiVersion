# Three knives, at whoever has mobs.aim
swing @s mainhand
playsound minecraft:item.trident.throw hostile @a ~ ~ ~ 1 1.7
execute positioned ~ ~1.5 ~ facing entity @e[tag=mobs.aim,limit=1,sort=nearest] eyes rotated ~-9 ~ positioned ^ ^ ^0.8 run function mobs:assassin/knife
execute positioned ~ ~1.5 ~ facing entity @e[tag=mobs.aim,limit=1,sort=nearest] eyes rotated ~ ~ positioned ^ ^ ^0.8 run function mobs:assassin/knife
execute positioned ~ ~1.5 ~ facing entity @e[tag=mobs.aim,limit=1,sort=nearest] eyes rotated ~9 ~ positioned ^ ^ ^0.8 run function mobs:assassin/knife
tag @e[tag=mobs.aim] remove mobs.aim
