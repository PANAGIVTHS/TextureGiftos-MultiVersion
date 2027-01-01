attribute @s armor base set 0
playsound minecraft:block.iron_door.open hostile @a ~ ~ ~ 1.6 0.5
playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 0.8 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run particle minecraft:flame ^ ^1.7 ^1 0.3 0.3 0.3 0.05 30
