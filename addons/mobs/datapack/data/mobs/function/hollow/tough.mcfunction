# Once, as the body: also for one that was here before it had this much health
tag @s add mobs.tough
attribute @s max_health base set $HOLLOW_HEALTH
data modify entity @s Health set value $HOLLOW_HEALTHf
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run function mobs:hollow/fearless
