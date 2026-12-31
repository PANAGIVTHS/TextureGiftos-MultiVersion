# Runs as a player after a hit: everything else in front of them is hit too
execute unless items entity @s weapon.mainhand *[custom_data~{dragonslayer:{}}] run return 0
# Minecraft protects a mob for 10 ticks after a hit. The cut keeps to that too, or clicking fast
# would hurt the other mobs more than the first one.
scoreboard players operation #part dragonslayer = #now runes
scoreboard players operation #part dragonslayer -= @s dragonslayer.cut_at
execute if score #part dragonslayer matches 0..9 run return 0
scoreboard players operation @s dragonslayer.cut_at = #now runes
scoreboard players set #percent runes $CUT_PERCENT
# The cut reaches as far as the player can hit right now, times 100. That includes the sword's own
# reach, changed base stats and creative mode.
execute store result score #range dragonslayer run attribute @s minecraft:entity_interaction_range get 100
# But always a bit past the mob that was hit. Otherwise nothing else is in reach when the first mob
# stands at the end of it.
scoreboard players operation #part dragonslayer = #away runes
scoreboard players add #part dragonslayer $CUT_PAST
scoreboard players operation #range dragonslayer > #part dragonslayer
execute store result storage dragonslayer: cut.range double 0.01 run scoreboard players get #range dragonslayer
execute rotated ~ 0 as @e[distance=..20,type=!#dragonslayer:not_hit,tag=!runes.me,tag=!runes.target] run function dragonslayer:cut/inside with storage dragonslayer: cut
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
