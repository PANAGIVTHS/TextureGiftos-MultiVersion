# As the body, at it: gone, without loot
scoreboard players operation #id mobs.id = @s mobs.id
execute if entity @s[tag=mobs.king] run bossbar set mobs:king players
execute if entity @s[tag=mobs.dusk] run bossbar set mobs:dusk players
execute on passengers run tag @s add mobs.leaving
function phantom:api/remove
kill @e[type=item_display,tag=mobs.leaving]
