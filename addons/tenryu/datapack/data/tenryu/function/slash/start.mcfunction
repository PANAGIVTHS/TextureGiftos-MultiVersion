# The Hollow Crescent
execute unless score @s tenryu.energy matches $SLASH_COST.. run return 0
scoreboard players remove @s tenryu.energy $SLASH_COST
scoreboard players add #next tenryu.id 1
scoreboard players operation @s tenryu.id = #next tenryu.id
execute anchored eyes positioned ^ ^-0.4 ^1.2 rotated as @s summon minecraft:item_display run function tenryu:slash/spawn
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 1.2 0.6
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 0.6 1.5
