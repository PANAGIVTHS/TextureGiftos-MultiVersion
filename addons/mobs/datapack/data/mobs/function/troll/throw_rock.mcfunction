# The boulder flies as an invisible snowball, which carries the model
tag @s add mobs.locked
playsound minecraft:entity.snowball.throw hostile @a ~ ~ ~ 1.5 0.4
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^0.8 ^3.4 ^1.2 run function mobs:troll/rock_start
