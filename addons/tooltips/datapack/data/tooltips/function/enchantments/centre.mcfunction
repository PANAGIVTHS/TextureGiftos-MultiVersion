# The space in front of a row that is #left pixels wide
scoreboard players set #space tooltips $WIDTH
scoreboard players operation #space tooltips -= #left tooltips
scoreboard players operation #space tooltips /= #2 tooltips
execute store result storage tooltips: left.index int 1 run scoreboard players get #space tooltips
function tooltips:enchantments/space with storage tooltips: left
