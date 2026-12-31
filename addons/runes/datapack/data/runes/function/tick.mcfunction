execute as @e[type=minecraft:marker,tag=runes.table] at @s if entity @a[distance=..12] run function runes:table/tick
# Whatever still belongs to a table here was taken together with its sword: the sword keeps it
execute as @a if items entity @s container.* *[custom_data~{socketed:1b}] run clear @s *[custom_data~{socketed:1b}]
execute as @a if items entity @s weapon.offhand *[custom_data~{socketed:1b}] run item replace entity @s weapon.offhand with minecraft:air
execute as @a if items entity @s player.cursor *[custom_data~{socketed:1b}] run item replace entity @s player.cursor with minecraft:air
execute as @e[type=minecraft:item] if items entity @s contents *[custom_data~{socketed:1b}] run kill @s
# Parts of the table's screen are not real items
execute as @a if items entity @s container.* *[custom_data~{table_part:1b}] run clear @s *[custom_data~{table_part:1b}]
execute as @a if items entity @s weapon.offhand *[custom_data~{table_part:1b}] run item replace entity @s weapon.offhand with minecraft:air
execute as @a if items entity @s player.cursor *[custom_data~{table_part:1b}] run item replace entity @s player.cursor with minecraft:air
execute as @e[type=minecraft:item] if items entity @s contents *[custom_data~{table_part:1b}] run kill @s
# The sealed and the drawn sword have different base stats
execute as @a if items entity @s weapon.mainhand *[custom_data~{tenryu:"drawn"}] unless items entity @s weapon.mainhand *[custom_data~{runes_for:"drawn"}] run function runes:refresh
execute as @a if items entity @s weapon.mainhand *[custom_data~{tenryu:"sealed"}] unless items entity @s weapon.mainhand *[custom_data~{runes_for:"sealed"}] run function runes:refresh
scoreboard players add #second runes 1
execute if score #second runes matches 20.. as @a if items entity @s weapon.mainhand * run function runes:refresh_old
execute if score #second runes matches 20.. run scoreboard players set #second runes 0
execute as @a if items entity @s container.* minecraft:paper[custom_data~{rune:{}}] run function runes:old/player
# A wild rune that was just crafted gets its stats
execute as @a if items entity @s container.* *[custom_data~{wild_rune:"new"}] run function runes:wild/crafted
execute store result score #now runes run time query gametime
$EFFECT_TICKS
execute as @e[scores={runes.waiting=1..}] run function runes:effect/wait
