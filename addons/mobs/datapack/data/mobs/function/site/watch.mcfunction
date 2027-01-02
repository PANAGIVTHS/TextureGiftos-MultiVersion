# Is any of them left?
scoreboard players operation #site mobs.x = @s mobs.site
scoreboard players set #alive mobs.x 0
execute as @e[type=mannequin,tag=mobs.at_site] if score @s mobs.site = #site mobs.x run scoreboard players add #alive mobs.x 1
execute if score #alive mobs.x matches 1.. run return run scoreboard players set @s mobs.wait 0
# The world around may still be loading
scoreboard players add @s mobs.wait 1
execute if score @s mobs.wait matches ..5 run return 0
execute store result storage mobs: site.id int 1 run scoreboard players get @s mobs.site
function mobs:site/over with storage mobs: site
