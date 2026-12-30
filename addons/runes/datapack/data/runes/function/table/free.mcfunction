# Wild runes taken out of the two slots belong to the player
execute as @a[distance=..12] if items entity @s container.* *[custom_data~{wild_slot:1b}] run function runes:table/own_wild
execute as @a[distance=..12] if items entity @s player.cursor *[custom_data~{wild_slot:1b}] run item modify entity @s player.cursor $FREE
execute as @e[type=minecraft:item,distance=..12] if items entity @s contents *[custom_data~{wild_slot:1b}] run item modify entity @s contents $FREE
