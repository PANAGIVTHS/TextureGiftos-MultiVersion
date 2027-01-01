# As a mob, at it: like rig/push, but that many degrees away from where its model looks. Macro: {way,power,lift}
$execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~$(way) 0 run summon marker ^ ^ ^$(power) {Tags:["mobs.way"]}
execute store result score #x mobs.x run data get entity @e[type=marker,tag=mobs.way,limit=1] Pos[0] 1000
execute store result score #z mobs.x run data get entity @e[type=marker,tag=mobs.way,limit=1] Pos[2] 1000
execute store result score #x0 mobs.x run data get entity @s Pos[0] 1000
execute store result score #z0 mobs.x run data get entity @s Pos[2] 1000
$data modify storage mobs: motion set value [0d,$(lift)d,0d]
execute store result storage mobs: motion[0] double 0.001 run scoreboard players operation #x mobs.x -= #x0 mobs.x
execute store result storage mobs: motion[2] double 0.001 run scoreboard players operation #z mobs.x -= #z0 mobs.x
kill @e[type=marker,tag=mobs.way]
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run data modify entity @s Motion set from storage mobs: motion
