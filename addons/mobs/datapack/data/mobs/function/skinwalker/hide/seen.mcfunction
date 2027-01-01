# As such a place, at it
execute unless block ~ ~ ~ #phantom:see_through run return run kill @s
execute if block ~ ~-0.5 ~ #mobs:open run return run kill @s
scoreboard players set #eye mobs.x 0
scoreboard players set #ray mobs.x 110
execute positioned ~ ~1.5 ~ as @a[tag=mobs.seeker,limit=1] facing entity @s eyes run function mobs:skinwalker/ray
execute if score #eye mobs.x matches 1 run kill @s
