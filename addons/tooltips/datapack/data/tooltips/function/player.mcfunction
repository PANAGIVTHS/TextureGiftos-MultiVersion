# Runs as a player. Weapons that lost their name lose the tooltip first, because they may have a new one
$CHECK
# Once per second: enchantments may have changed
scoreboard players add @s tooltips 1
execute if score @s tooltips matches 4.. run function tooltips:enchantments
# The real stats of a sword, with its runes, once it is held. Later the runes addon calls `stats` itself
execute if items entity @s weapon.mainhand *[custom_data~{tooltips:{stats_shown:0b}}] run function tooltips:first_stats
