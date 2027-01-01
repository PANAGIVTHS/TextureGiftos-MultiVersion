playsound minecraft:entity.snowball.throw hostile @a ~ ~ ~ 1 0.7
tag @s add mobs.locked
execute positioned ~ ~0.9 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] eyes positioned ^ ^ ^0.9 run summon item_display ~ ~ ~ {Tags:["mobs.missile","mobs.new_part"],teleport_duration:1,item:{id:"minecraft:cobblestone",count:1},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..3] mobs.x $GOBLIN_STONE
scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..3] mobs.time 22
execute positioned ~ ~0.9 ~ facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] eyes as @e[type=item_display,tag=mobs.new_part,distance=..3] run function mobs:rig/missile_start
