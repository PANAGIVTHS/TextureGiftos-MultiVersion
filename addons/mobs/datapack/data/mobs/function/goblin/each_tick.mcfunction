# It gets out of the way of a sword or an arrow, and then not again for 2 to 3 seconds (mobs.rest)
execute if score @s mobs.rest matches 1.. run return run scoreboard players remove @s mobs.rest 1
scoreboard players set #aimed mobs.x 0
tag @s add mobs.dodger
# Nothing tells a datapack about a swing that missed. So: whoever could hit it right now
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..3.6] at @s run function mobs:goblin/aimed_at {off:0.3}
execute if score #aimed mobs.x matches 0 as @e[type=#minecraft:arrows,distance=..24,nbt={inGround:0b}] on origin if entity @s[type=player] at @s run function mobs:goblin/aimed_at {off:0.2}
tag @s remove mobs.dodger
execute if score #aimed mobs.x matches 1 run function mobs:goblin/dodge
