execute as @a[distance=..12] if items entity @s player.cursor *[custom_data~{table_part:1b}] run tag @s add runes.clicked
execute as @a[distance=..12] if items entity @s container.* *[custom_data~{table_part:1b}] run tag @s add runes.clicked
execute as @a[tag=runes.clicked] if items entity @s player.cursor *[custom_data~{table_part:1b}] run item replace entity @s player.cursor with minecraft:air
clear @a[tag=runes.clicked] *[custom_data~{table_part:1b}]
scoreboard players set #shards runes 0
execute as @p[tag=runes.clicked] store result score #shards runes run clear @s minecraft:amethyst_shard 0
execute if score #old runes matches 1 if score #shards runes matches $COST.. run function runes:table/reroll
execute if score #shards runes matches ..$COST_MINUS_ONE at @p[tag=runes.clicked] run playsound minecraft:block.amethyst_block.hit player @p ~ ~ ~ 1 0.5
tag @a remove runes.clicked
