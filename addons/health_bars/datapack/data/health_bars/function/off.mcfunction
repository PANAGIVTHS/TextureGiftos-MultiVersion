scoreboard players set #off health_bars 1
tag @e remove health_bars.shown
kill @e[type=minecraft:text_display,tag=health_bars.bar]
tellraw @s "Health bars are off."
