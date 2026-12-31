# Runs every tick as each mob with this effect. Once per second its damage is added to what waits.
$scoreboard players remove @s runes.$(name) 1
$scoreboard players operation #part runes = @s runes.$(name)
scoreboard players operation #part runes %= #20 runes
execute unless score #part runes matches 0 run return 0
$scoreboard players operation @s runes.$(name)_waiting += @s runes.$(name)_damage
scoreboard players set @s runes.waiting 1
