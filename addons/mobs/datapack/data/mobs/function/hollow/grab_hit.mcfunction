# Whoever is right in front of it is held
tag @s add mobs.locked
tag @a[tag=mobs.caught,distance=..8] remove mobs.caught
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.9 run tag @a[gamemode=!creative,gamemode=!spectator,distance=..2.4,limit=1,sort=nearest] add mobs.caught
execute unless entity @a[tag=mobs.caught,distance=..8] run return 0
tag @s add mobs.held
playsound minecraft:entity.warden.attack_impact hostile @a ~ ~ ~ 1.4 0.6
execute as @a[tag=mobs.caught,distance=..8] at @s run playsound minecraft:entity.ghast.scream hostile @s ~ ~ ~ 1 0.5
effect give @a[tag=mobs.caught,distance=..8] darkness 4 0 true
