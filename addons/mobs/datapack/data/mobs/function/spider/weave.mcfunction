# A net on the ground. It lasts for half a minute
execute store result score #nets mobs.x if entity @e[type=marker,tag=mobs.zone_net,distance=..16]
execute if score #nets mobs.x matches 7.. run return 0
playsound minecraft:block.cobweb.place hostile @a ~ ~ ~ 1 0.9
execute store result score #turn mobs.x run random value 0..2
execute if score #turn mobs.x matches 0 on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~-40 0 positioned ^ ^ ^2 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:600}
execute if score #turn mobs.x matches 1 on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~0 0 positioned ^ ^ ^2 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:600}
execute if score #turn mobs.x matches 2 on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~40 0 positioned ^ ^ ^2 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:600}
