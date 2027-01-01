# As something that flies in an arc, at it
scoreboard players set #flies mobs.time 0
execute on vehicle run scoreboard players set #flies mobs.time 1
execute if score #flies mobs.time matches 1 if entity @s[tag=mobs.lob_flask] run particle minecraft:witch ~ ~ ~ 0.1 0.1 0.1 0 2
execute if score #flies mobs.time matches 1 if entity @s[tag=mobs.lob_skull] run particle minecraft:witch ~ ~ ~ 0.3 0.3 0.3 0 4
execute if score #flies mobs.time matches 1 if entity @s[tag=mobs.lob_helm] run particle minecraft:soul_fire_flame ~ ~ ~ 0.15 0.15 0.15 0.01 3
execute if score #flies mobs.time matches 1 run return run rotate @s ~23 ~
tag @s remove mobs.lobbed
execute if entity @s[tag=mobs.lob_bomb] run return run function mobs:kobold/bomb_lands
execute if entity @s[tag=mobs.lob_boulder] run return run function mobs:cyclops/boulder_lands
execute if entity @s[tag=mobs.lob_helm] run return run function mobs:armor/helm_lands
execute if entity @s[tag=mobs.lob_skull] run return run function mobs:colossus/skull_lands
execute if entity @s[tag=mobs.lob_flask] run return run function mobs:hag/flask_lands
kill @s
