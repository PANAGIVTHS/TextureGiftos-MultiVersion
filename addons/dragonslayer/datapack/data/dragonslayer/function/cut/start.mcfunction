# Runs as a player after a full hit: everything else in front of them is hit too
execute unless items entity @s weapon.mainhand *[custom_data~{dragonslayer:{}}] run return 0
scoreboard players set #percent runes $CUT_PERCENT
# A cone. Each of its two sides is the edge of a huge circle, which is as good as a straight line.
# The circles are a bit bigger than needed, so that touching the edge of a mob is enough.
execute rotated ~ 0 as @e[distance=..9,type=!#dragonslayer:not_hit,tag=!runes.me,tag=!runes.target] if function dragonslayer:cut/inside at @s run function dragonslayer:cut/hit
execute rotated ~ 0 positioned ^ ^$LOOK_UP ^$LOOK_AHEAD summon minecraft:item_display run function dragonslayer:cut/show
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 1 0.5
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.25 0.6
