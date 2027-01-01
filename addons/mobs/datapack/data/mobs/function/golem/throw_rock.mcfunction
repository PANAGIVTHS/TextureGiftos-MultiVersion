playsound minecraft:entity.iron_golem.attack hostile @a ~ ~ ~ 1.6 0.6
tag @s add mobs.locked
kill @e[type=item_display,tag=mobs.held_rock,distance=..6]
tag @p[gamemode=!creative,gamemode=!spectator,distance=..40] add mobs.aim
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^3.2 ^1.6 run function mobs:golem/rock_start
tag @e[tag=mobs.aim] remove mobs.aim
