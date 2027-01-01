execute if score #beat4 mobs.time matches 0 run execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run particle minecraft:small_flame ^ ^0.6 ^-0.4 0.1 0.1 0.1 0.005 1
# Water hurts it
execute if score #beat20 mobs.time matches 0 run function mobs:imp/wet
