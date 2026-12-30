# An effect starts again; the stronger one counts
scoreboard players operation #strength runes = #hit runes
$scoreboard players operation #strength runes *= #$(name)_share runes
scoreboard players operation #strength runes /= #100 runes
scoreboard players operation #strength runes *= #status_damage runes
scoreboard players operation #strength runes /= #100 runes
$scoreboard players operation #strength runes /= #$(name)_seconds runes
$execute unless score @s runes.$(name) matches 1.. run scoreboard players set @s runes.$(name)_damage 0
$scoreboard players operation @s runes.$(name)_damage > #strength runes
$scoreboard players operation @s runes.$(name) = #$(name)_ticks runes
scoreboard players operation @s runes.owner = #owner runes
