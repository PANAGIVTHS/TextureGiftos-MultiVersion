# As a player, at them, each tick while it is dark. Somebody who turns around fast: one stands where they will look in a moment
scoreboard players remove @s mobs.fakes 1
execute if score @s mobs.fooled matches 1.. run scoreboard players remove @s mobs.fooled 1
scoreboard players operation #by mobs.x = @s mobs.yaw
execute store result score @s mobs.yaw run data get entity @s Rotation[0]
scoreboard players operation #by mobs.x -= @s mobs.yaw
execute if score #by mobs.x matches 181.. run scoreboard players remove #by mobs.x 360
execute if score #by mobs.x matches ..-181 run scoreboard players add #by mobs.x 360
scoreboard players operation @s mobs.turned *= #3 mobs.x
scoreboard players operation @s mobs.turned /= #4 mobs.x
scoreboard players operation @s mobs.turned -= #by mobs.x
execute if score @s mobs.fooled matches 1.. run return 0
execute if score @s mobs.turned matches -29..29 run return 0
# Where a full turn would end, from where they look right now
scoreboard players set #ahead mobs.x 165
execute if score @s mobs.turned matches ..-1 run scoreboard players set #ahead mobs.x -165
scoreboard players operation #ahead mobs.x -= @s mobs.turned
execute if score @s mobs.turned matches 1.. if score #ahead mobs.x matches ..69 run scoreboard players set #ahead mobs.x 70
execute if score @s mobs.turned matches ..-1 if score #ahead mobs.x matches -69.. run scoreboard players set #ahead mobs.x -70
execute store result storage mobs: fake.ahead int 1 run scoreboard players get #ahead mobs.x
function mobs:hollow/fakes/close with storage mobs: fake
execute if entity @e[type=marker,tag=mobs.fake_spot] run scoreboard players set @s mobs.fooled 50
execute at @e[type=marker,tag=mobs.fake_spot] run function mobs:hollow/fakes/appear
execute as @e[type=item_display,tag=mobs.new_fake] at @s run function mobs:hollow/fakes/right_there
kill @e[type=marker,tag=mobs.fake_spot]
