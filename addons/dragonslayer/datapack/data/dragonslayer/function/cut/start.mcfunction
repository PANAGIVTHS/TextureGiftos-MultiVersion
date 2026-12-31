# Runs as a player after a full hit: everything else in front of them is hit too
execute unless items entity @s weapon.mainhand *[custom_data~{dragonslayer:{}}] run return 0
scoreboard players set #percent runes $CUT_PERCENT
execute rotated ~ 0 positioned ^ ^ ^$CUT_CENTER as @e[distance=..$CUT_RADIUS,type=!#dragonslayer:not_hit,tag=!runes.me,tag=!runes.target] at @s run function dragonslayer:cut/hit
$CUT_LOOK
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 1 0.5
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.25 0.6
