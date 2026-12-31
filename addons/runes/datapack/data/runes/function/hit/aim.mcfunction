# Go forward from the player's eyes until a point is inside a mob that flashes red
scoreboard players add #steps runes 1
execute positioned ~-0.05 ~-0.05 ~-0.05 as @e[dx=0,dy=0,dz=0,type=!minecraft:item,tag=!runes.me,nbt={HurtTime:10s}] positioned ~-0.9 ~-0.9 ~-0.9 if entity @s[dx=0,dy=0,dz=0] run function runes:hit/check
execute if score #found runes matches 0 if score #steps runes matches ..30 positioned ^ ^ ^0.2 run function runes:hit/aim
