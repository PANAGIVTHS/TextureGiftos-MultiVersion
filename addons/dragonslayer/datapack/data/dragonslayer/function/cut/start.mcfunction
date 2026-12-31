# Runs as a player after a full hit: everything else in front of them is hit too
execute unless items entity @s weapon.mainhand *[custom_data~{dragonslayer:{}}] run return 0
scoreboard players set #percent runes $CUT_PERCENT
# The cut reaches exactly as far as the player can hit right now, times 100. That includes the
# sword's own reach, changed base stats and creative mode.
execute store result score #range dragonslayer run attribute @s minecraft:entity_interaction_range get 100
execute store result storage dragonslayer: cut.range double 0.01 run scoreboard players get #range dragonslayer
execute rotated ~ 0 as @e[distance=..16,type=!#dragonslayer:not_hit,tag=!runes.me,tag=!runes.target] run function dragonslayer:cut/inside with storage dragonslayer: cut
# The size and place of the picture, so that its outer edge is at the end of the reach
scoreboard players operation #part dragonslayer = #range dragonslayer
scoreboard players operation #part dragonslayer *= #scale dragonslayer
execute store result storage dragonslayer: cut.scale double 0.000001 run scoreboard players get #part dragonslayer
scoreboard players operation #part dragonslayer = #range dragonslayer
scoreboard players operation #part dragonslayer *= #ahead dragonslayer
execute store result storage dragonslayer: cut.ahead double 0.000001 run scoreboard players get #part dragonslayer
scoreboard players operation #part dragonslayer = #range dragonslayer
scoreboard players operation #part dragonslayer *= #up dragonslayer
scoreboard players add #part dragonslayer 500000
execute store result storage dragonslayer: cut.up double 0.000001 run scoreboard players get #part dragonslayer
function dragonslayer:cut/look with storage dragonslayer: cut
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 1 0.5
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.25 0.6
