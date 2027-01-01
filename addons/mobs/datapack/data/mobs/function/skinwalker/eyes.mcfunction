# As a player, at its head: is that in their view, and nothing solid in between?
execute facing entity @s eyes positioned as @s positioned ^ ^ ^-1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.05] run return 0
scoreboard players set #ray mobs.x 110
execute facing entity @s eyes run function mobs:skinwalker/ray
