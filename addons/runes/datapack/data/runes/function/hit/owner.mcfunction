execute unless score @s runes.id matches 1.. run scoreboard players add #next_id runes 1
execute unless score @s runes.id matches 1.. run scoreboard players operation @s runes.id = #next_id runes
scoreboard players operation #owner runes = @s runes.id
tag @s add runes.me
