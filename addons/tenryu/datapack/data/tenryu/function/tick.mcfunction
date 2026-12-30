execute as @a run function tenryu:hand/tick
execute as @a[gamemode=!spectator] at @s run function tenryu:sword/tick
execute as @e[type=minecraft:item_display,tag=tenryu.slash] at @s run function tenryu:slash/tick
# A drawn sword seals itself when it is dropped; the sheath in the left hand is not a real item
execute as @e[type=minecraft:item] if items entity @s contents *[custom_data~{tenryu:"drawn"}] run item modify entity @s contents tenryu:sealed
execute as @e[type=minecraft:item] if items entity @s contents *[custom_data~{tenryu:"left_hand"}] run kill @s
