# Macro: {x,z}
$execute positioned ~$(x) ~9 ~$(z) if block ~ ~ ~ #mobs:open run summon marker ~ ~ ~ {Tags:["mobs.shot","mobs.shot_slag","mobs.new_part"]}
execute as @e[type=marker,tag=mobs.new_part,distance=..14] run rotate @s 0 90
scoreboard players set @e[type=marker,tag=mobs.new_part,distance=..14] mobs.time 40
tag @e[type=marker,tag=mobs.new_part,distance=..14] remove mobs.new_part
$particle minecraft:dust{color:[1.0,0.35,0.05],scale:1.6} ~$(x) ~0.1 ~$(z) 0.7 0 0.7 0 24
