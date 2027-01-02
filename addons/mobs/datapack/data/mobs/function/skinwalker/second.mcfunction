# Once a second, in somebody's skin: is it time to take it off?
execute if entity @s[tag=mobs.dismissed] run return run function mobs:skinwalker/dismissed
function mobs:skinwalker/whom
function mobs:skinwalker/original
function mobs:skinwalker/boxes {chest:0.8,legs:0.8}
# It has a job: it keeps its face on until that is done
execute if entity @s[tag=mobs.errand] run scoreboard players set @s mobs.wait 0
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..20] run scoreboard players add @s mobs.wait 1
execute if score @s mobs.wait matches $SKINWALKER_PATIENCE.. if entity @a[gamemode=!creative,gamemode=!spectator,distance=..12] run scoreboard players set @s mobs.rest 1
# Your back is turned, and it is close
scoreboard players set #eye mobs.x 0
execute if score @s mobs.wait matches 25.. if entity @a[gamemode=!creative,gamemode=!spectator,distance=..5] positioned ~ ~1.5 ~ as @a[distance=..32,gamemode=!spectator] run function mobs:skinwalker/eyes
execute if score @s mobs.wait matches 25.. if entity @a[gamemode=!creative,gamemode=!spectator,distance=..5] if score #eye mobs.x matches 0 run scoreboard players set @s mobs.rest 1
# It heals
effect give @s regeneration 3 0 true
# What gives it away
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.04} run playsound minecraft:block.bone_block.break hostile @a ~ ~1.5 ~ 0.5 0.6
execute as @n[type=wolf,distance=..10] at @s if predicate {condition:"random_chance",type:"random_chance",chance:0.2} run playsound minecraft:entity.wolf.growl neutral @a ~ ~ ~ 1 1
execute as @n[type=cat,distance=..10] at @s if predicate {condition:"random_chance",type:"random_chance",chance:0.2} run playsound minecraft:entity.cat.hiss neutral @a ~ ~ ~ 1 1
