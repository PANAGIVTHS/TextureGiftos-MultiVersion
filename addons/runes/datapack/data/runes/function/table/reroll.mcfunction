clear @p[tag=runes.clicked] minecraft:amethyst_shard $COST
function runes:wild/roll
item replace block ~ ~ ~ container.8 with minecraft:paper
function runes:wild/into_table with storage runes: wild
item modify block ~ ~ ~ container.8 $FRESH
scoreboard players set #new runes 1
playsound minecraft:block.amethyst_block.resonate block @a ~ ~ ~ 1 1.2
particle minecraft:enchant ~ ~0.8 ~ 0.3 0.2 0.3 1 20
