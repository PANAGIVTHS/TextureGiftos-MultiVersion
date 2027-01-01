# As a player, at the body: close to it, or looking at it from far away
execute if score #free mobs.x matches 1 run return 0
execute if entity @s[distance=..12] run return run scoreboard players set #free mobs.x 1
execute facing entity @s eyes positioned as @s positioned ^ ^ ^-1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..0.8] run return 0
scoreboard players set #ray mobs.x 165
execute facing entity @s eyes run function mobs:hollow/kill/ray
