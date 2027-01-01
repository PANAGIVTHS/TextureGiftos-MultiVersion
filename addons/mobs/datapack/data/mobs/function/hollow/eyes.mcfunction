# As a player, at a part of it: is that part in their view, and nothing solid in between?
execute facing entity @s eyes positioned as @s positioned ^ ^ ^-1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.05] run return 0
scoreboard players set #ray mobs.x 110
scoreboard players set #free mobs.x 0
execute facing entity @s eyes run function mobs:hollow/ray
execute if score #free mobs.x matches 0 run return 0
execute if score #eye mobs.x matches 0 run scoreboard players set #eye mobs.x 1
execute if entity @s[gamemode=!creative,gamemode=!spectator] facing entity @s eyes positioned as @s positioned ^ ^ ^-1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..0.28] run scoreboard players set #eye mobs.x 2
