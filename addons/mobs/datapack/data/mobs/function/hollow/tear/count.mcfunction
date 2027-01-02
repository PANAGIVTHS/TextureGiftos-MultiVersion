# As the mark at an opening. After half an hour it has forgotten it
scoreboard players operation #age mobs.when = #now mobs.when
scoreboard players operation #age mobs.when -= @s mobs.when
execute if score #age mobs.when matches 36000.. run return run kill @s
scoreboard players operation #used mobs.x = @s mobs.used
scoreboard players add @s mobs.used 1
scoreboard players operation @s mobs.when = #now mobs.when
