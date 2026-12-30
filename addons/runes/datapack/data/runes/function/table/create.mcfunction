summon minecraft:marker ~ ~ ~ {Tags:["runes.table"]}
data modify block ~ ~ ~ CustomName set value $TITLE
execute as @e[type=minecraft:marker,tag=runes.table,distance=..0.5] at @s run function runes:table/tick
