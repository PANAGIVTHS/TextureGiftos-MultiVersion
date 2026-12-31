scoreboard players set @s runes.waiting 0
tag @a remove runes.owner
scoreboard players operation #part runes = @s runes.owner
execute as @a if score @s runes.id = #part runes run tag @s add runes.owner
$DELIVER
tag @a remove runes.owner
